using System;
using System.Web.UI.WebControls; // Necesario para ListItem
using ClinicaWeb.ServiciosWS;

namespace ClinicaWeb.doctor
{
    public partial class InsertarCitaMedica : System.Web.UI.Page
    {
        // Asegúrate de que los nombres de los endpoints coincidan con tu Web.config
        private CitaMedicaWSClient wsCitas = new CitaMedicaWSClient();
        private PacienteWSClient wsPacientes = new PacienteWSClient();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Llenar DropDowns de Estado y Modalidad
                ddlEstado.Items.Add("PROGRAMADA");
                ddlEstado.Items.Add("CANCELADA");
                ddlEstado.Items.Add("REALIZADA");

                ddlModalidad.Items.Add("PRESENCIAL");
                ddlModalidad.Items.Add("VIRTUAL");

                // --- Cargar médicos usando tu método original para el nombre completo ---
                try
                {
                    // 1. Limpiar la lista antes de llenarla.
                    ddlMedico.Items.Clear();

                    // 2. Añadir el ítem por defecto PRIMERO. Su valor es "" para la validación.
                    ddlMedico.Items.Add(new ListItem("Seleccione un médico...", ""));

                    // 3. Llenar el resto con el bucle, como lo tenías antes.
                    var wsMedicos = new MedicoWSClient();
                    var listaMedicos = wsMedicos.listarMedico();
                    if (listaMedicos != null)
                    {
                        foreach (var m in listaMedicos)
                        {
                            string nombreCompleto = $"{m.nombre} {m.primerApellido} {m.segundoApellido}";
                            ddlMedico.Items.Add(new ListItem(nombreCompleto, m.codigoMedico));
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMensaje.Text = "Error al cargar la lista de médicos: " + ex.Message;
                    lblMensaje.Visible = true;
                }

                // Aquí deberías cargar la lista de consultorios también
            }
        }

        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            // --- VALIDACIÓN ---
            // Este código ahora funcionará correctamente.
            if (string.IsNullOrEmpty(ddlMedico.SelectedValue))
            {
                lblMensaje.Text = "Por favor, seleccione un médico de la lista.";
                lblMensaje.Visible = true;
                return;
            }

            if (string.IsNullOrWhiteSpace(txtFecha.Text) ||
                string.IsNullOrWhiteSpace(txtHora.Text) ||
                string.IsNullOrWhiteSpace(txtPrecio.Text) ||
                string.IsNullOrWhiteSpace(txtIdConsultorio.Text) ||
                string.IsNullOrWhiteSpace(txtIdHistorial.Text))
            {
                lblMensaje.Text = "Todos los campos son obligatorios.";
                lblMensaje.Visible = true;
                return;
            }

            // --- LÓGICA DE REGISTRO ---
            try
            {
                string codigoPaciente = Request.QueryString["codigo"];

                citaMedica cita = new citaMedica
                {
                    fecha = DateTime.Parse(txtFecha.Text),
                    fechaSpecified = true,
                    hora = DateTime.Parse(txtHora.Text),
                    horaSpecified = true,
                    precio = double.Parse(txtPrecio.Text),
                    estado = (estadoCita)Enum.Parse(typeof(estadoCita), ddlEstado.SelectedValue),
                    estadoSpecified = true,
                    modalidad = (modalidad)Enum.Parse(typeof(modalidad), ddlModalidad.SelectedValue),
                    modalidadSpecified = true,
                    paciente = new paciente { codigoPaciente = codigoPaciente },
                    medico = new medico { codigoMedico = ddlMedico.SelectedValue },
                    consultorio = new consultorio { idConsultorio = int.Parse(txtIdConsultorio.Text) },
                    historialClinico = new historialClinico { idHistorial = int.Parse(txtIdHistorial.Text) },
                    activo = true
                };

                int res = wsCitas.insertarCitaMedica(cita);

                if (res > 0)
                    Response.Redirect($"HistorialClinicoPaciente.aspx?codigo={codigoPaciente}&success=1");
                else
                    lblMensaje.Text = "No se pudo registrar la cita. Intente nuevamente.";
                lblMensaje.Visible = true;
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Ocurrió un error inesperado al registrar la cita.";
                lblMensaje.Visible = true;
                // Puedes registrar ex.ToString() en un log para ver el error completo.
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            string codigoPaciente = Request.QueryString["codigo"];
            Response.Redirect($"HistorialClinicoPaciente.aspx?codigo={codigoPaciente}");
        }
    }
}