using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using SW = ClinicaWeb.ServiciosWS;

namespace ClinicaWeb.patient
{
    public partial class reservarCita : System.Web.UI.Page
    {
        private SW.MedicoWSClient medicoWS = new SW.MedicoWSClient();
        private SW.DisponibilidadWSClient disponibilidadWS = new SW.DisponibilidadWSClient();
        protected string filtrosQuery;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string codigoMedico = Request.QueryString["codigoMedico"];
                string fechaSeleccionada = Request.QueryString["fecha"];
                string idLocalString = Request.QueryString["idLocal"];

                if (string.IsNullOrEmpty(codigoMedico) || string.IsNullOrEmpty(fechaSeleccionada) || string.IsNullOrEmpty(idLocalString))
                {
                    Response.Redirect("agendarCita.aspx");
                    return;
                }

                lblCodigoMedico.Text = codigoMedico;

                var medico = medicoWS.obtenerMedicoPorId(codigoMedico);
                if (medico != null)
                {
                    lblNombreMedico.Text = $"{medico.nombre} {medico.primerApellido} {medico.segundoApellido}";
                    lblEspecialidad.Text = medico.especialidad?.nombre ?? "(Sin especialidad)";
                }

                if (DateTime.TryParse(fechaSeleccionada, out DateTime fecha))
                {
                    lblFecha.Text = fecha.ToString("dd/MM/yyyy");

                    string diaSemana = fecha.ToString("dddd").ToUpper();
                    switch (diaSemana)
                    {
                        case "TUESDAY": diaSemana = "MARTES"; break;
                        case "WEDNESDAY": diaSemana = "MIERCOLES"; break;
                        case "THURSDAY": diaSemana = "JUEVES"; break;
                        case "FRIDAY": diaSemana = "VIERNES"; break;
                        case "SATURDAY": diaSemana = "SABADO"; break;
                        case "SUNDAY": diaSemana = "DOMINGO"; break;
                        case "MONDAY": diaSemana = "LUNES"; break;
                    }

                    var disponibilidades = disponibilidadWS.obtenerDisponibilidadXMedico(codigoMedico) ?? new SW.disponibilidad[0];
                    var disponiblesDia = disponibilidades
                        .Where(d => d.dia.ToString() == diaSemana)
                        .ToList();

                    lblSinDisponibilidad.Visible = disponiblesDia.Count == 0;

                    var horaSeleccionada = ViewState["horaSeleccionada"]?.ToString();
                    var intervalos = new List<dynamic>();
                    foreach (var disp in disponiblesDia)
                    {
                        DateTime inicio = disp.horaInicio;
                        DateTime fin = disp.horaFin;

                        while (inicio < fin)
                        {
                            string horaTexto = inicio.ToString("HH:mm");
                            bool esSeleccionada = (horaTexto == horaSeleccionada);
                            intervalos.Add(new { Text = horaTexto, Seleccionado = esSeleccionada });
                            inicio = inicio.AddMinutes(30);
                        }
                    }

                    rptHoras.DataSource = intervalos;
                    rptHoras.DataBind();
                }

                int idLocal = int.Parse(idLocalString);

                var localWS = new SW.LocalWSClient();
                var local = localWS.obtenerLocalPorId(idLocal);
                lblLocal.Text = local != null ? local.direccion : "(Local no encontrado)";

                var consultorioWS = new SW.ConsultorioWSClient();
                var consultorios = consultorioWS.listarConsultoriosPorIdLocalYMedico(idLocal, codigoMedico)
                    .Where(c => c.activo)
                    .ToList();

                ddlConsultorio.DataSource = consultorios.Select(c => new
                {
                    idConsultorio = c.idConsultorio,
                    descripcion = $"{c.numConsultorio} - piso {c.piso}"
                }).ToList();
                ddlConsultorio.DataTextField = "descripcion";
                ddlConsultorio.DataValueField = "idConsultorio";
                ddlConsultorio.DataBind();

                ddlModalidad.SelectedValue = "PRESENCIAL";
                ActualizarPrecio();
            }
        }



        protected void ddlModalidad_SelectedIndexChanged(object sender, EventArgs e)
        {
            ActualizarPrecio();
        }

        private void ActualizarPrecio()
        {
            string modalidad = ddlModalidad.SelectedValue;
            lblPrecio.Text = modalidad == "PRESENCIAL" ? "S/. 100.00" : "S/. 80.00";
        }

        protected void SeleccionarHora_Command(object sender, CommandEventArgs e)
        {
            string horaSeleccionada = e.CommandArgument.ToString();
            ViewState["horaSeleccionada"] = horaSeleccionada;

            // Cambiar visualmente el botón
            Response.Write("<script>alert('Hora seleccionada: " + horaSeleccionada + "');</script>");
        }


        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("agendarCita.aspx?" + filtrosQuery);
        }

        protected void btnReservar_Click(object sender, EventArgs e)
        {
            var citaWS = new SW.CitaMedicaWSClient();
            // var historialWS = new SW.HistorialClinicoWSClient(); // Comentado
            var usuarioWS = new SW.UsuarioWSClient();
            var pacienteWS = new SW.PacienteWSClient();

            string codigoMedico = lblCodigoMedico.Text;
            string fechaTexto = lblFecha.Text;
            string horaTexto = hfHoraSeleccionada.Value;
            string modalidadTexto = ddlModalidad.SelectedValue;
            double precio = modalidadTexto == "PRESENCIAL" ? 100.0 : 80.0;

            // Obtener username desde la sesión
            string username = Session["Usuario"]?.ToString();
            if (string.IsNullOrEmpty(username))
            {
                Response.Redirect("../InicioSesion.aspx");
                return;
            }

            // Obtener ID de usuario usando el método correcto
            int idUsuario = usuarioWS.obtenerUsuarioPorUsername(username);
            if (idUsuario <= 0)
            {
                Response.Write("<script>alert('Error: no se encontró el ID del usuario.');</script>");
                return;
            }

            // Obtener paciente a partir del ID del usuario
            SW.paciente paciente = pacienteWS.obtenerPacienteXUser(idUsuario);
            if (paciente == null)
            {
                Response.Write("<script>alert('Error: no se encontró el paciente.');</script>");
                return;
            }

            string codigoPaciente = paciente.codigoPaciente;
            int idConsultorio = int.Parse(ddlConsultorio.SelectedValue);

            // ======= HISTORIAL CLÍNICO OMITIDO TEMPORALMENTE =======
            /*
            SW.historialClinico historial = historialWS.obtenerHistorialConCitas(codigoPaciente);
            bool seDebeCrearHistorial = historial == null;

            if (seDebeCrearHistorial)
            {
                historial = new SW.historialClinico
                {
                    fechaCreacion = DateTime.Today,
                    fechaCreacionSpecified = true,
                    obsGenerales = "Historial creado automáticamente",
                    paciente = new SW.paciente { codigoPaciente = codigoPaciente }
                };

                historialWS.insertarHistorialClinico(historial);
            }
            */
            // =======================================================

            // Paso 2: Crear cita médica
            DateTime fechaDate = DateTime.Parse(fechaTexto);
            DateTime horaDate = DateTime.Parse(horaTexto);

            var cita = new SW.citaMedica
            {
                fecha = fechaDate,
                fechaSpecified = true,
                hora = horaDate,
                horaSpecified = true,
                precio = precio,
                estado = (SW.estadoCita)Enum.Parse(typeof(SW.estadoCita), "PROGRAMADA"),
                estadoSpecified = true,
                modalidad = (SW.modalidad)Enum.Parse(typeof(SW.modalidad), modalidadTexto),
                modalidadSpecified = true,
                paciente = new SW.paciente { codigoPaciente = codigoPaciente },
                medico = new SW.medico { codigoMedico = codigoMedico },
                consultorio = new SW.consultorio { idConsultorio = idConsultorio },
                historialClinico = null, // No se está asignando historial clínico
                activo = true
            };

            citaWS.insertarCitaMedica(cita);

            // Confirmación
            Response.Write("<script>alert('¡Cita registrada correctamente!'); window.location='citas.aspx';</script>");
        }



    }
}