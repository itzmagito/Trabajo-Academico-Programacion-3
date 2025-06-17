using System;
using ClinicaWeb.ServiciosWS;

namespace ClinicaWeb.admin
{
    public partial class PerfilMedico : System.Web.UI.Page
    {
        private MedicoWSClient ws = new MedicoWSClient();
        private static string codigoMedicoActual = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string codigoMedico = Request.QueryString["codigoMedico"];
                if (!string.IsNullOrEmpty(codigoMedico))
                {
                    codigoMedicoActual = codigoMedico;
                    CargarDatosMedico(codigoMedico);
                }
                else
                {
                    Response.Redirect("medicos.aspx");
                }
            }
        }

        private void CargarDatosMedico(string codigo)
        {
            var medico = ws.obtenerMedicoPorId(codigo);
            if (medico != null)
            {
                lblCodigoMedico.Text = medico.codigoMedico;
                lblNombreCompleto.Text = $"{medico.nombre} {medico.primerApellido} {medico.segundoApellido}";
                lblNumColegiatura.Text = medico.numeroColegiatura;
                lblEmail.Text = medico.email;
                lblTelefono.Text = medico.telefono;
                lblDireccion.Text = medico.direccion;
                lblGenero.Text = medico.sexo == 'M' ? "Masculino" : "Femenino";
                lblEstado.Text = medico.activo ? "Activo" : "Inactivo";
                lblEspecialidad.Text = medico.especialidad != null ? medico.especialidad.nombre : "";
            }
            else
            {
                Response.Redirect("medicos.aspx");
            }
        }

        protected void btnRegresar_Click(object sender, EventArgs e)
        {
            Response.Redirect("medicos.aspx");
        }

        protected void btnEditar_Click(object sender, EventArgs e)
        {
            Response.Redirect($"EditarMedico.aspx?codigoMedico={codigoMedicoActual}");
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            ws.eliminarMedico(lblCodigoMedico.Text);
            Response.Redirect("medicos.aspx");
        }

        protected void btnDashboard_Click(object sender, EventArgs e) => Response.Redirect("dashboard.aspx");
        protected void btnUsuarios_Click(object sender, EventArgs e) => Response.Redirect("usuarios.aspx");
        protected void btnMedicos_Click(object sender, EventArgs e) => Response.Redirect("medicos.aspx");
        protected void btnEspecialidades_Click(object sender, EventArgs e) => Response.Redirect("especialidades.aspx");
        protected void btnLocales_Click(object sender, EventArgs e) => Response.Redirect("locales.aspx");
        protected void btnReportes_Click(object sender, EventArgs e) => Response.Redirect("reportes.aspx");
        protected void btnConfiguracion_Click(object sender, EventArgs e) => Response.Redirect("configuracion.aspx");
    }
}
