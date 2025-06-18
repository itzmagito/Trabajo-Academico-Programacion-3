using ClinicaWeb.ServiciosWS;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.patient
{
    public partial class PacienteMaster : System.Web.UI.MasterPage
    {
        private PersonaWSClient boPersona;
        private UsuarioWSClient boUsuario;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Usuario"] == null || Session["rol"]?.ToString() != "PACIENTE")
                {
                    string rol = Session["rol"]?.ToString();
                    switch (rol)
                    {
                        case "MEDICO":
                            Response.Redirect("~/doctor/dashboard.aspx");
                            break;
                        case "ADMINISTRADOR":
                            Response.Redirect("~/admin/dashboard.aspx");
                            break;
                        default:
                            Response.Redirect("~/InicioSesion.aspx");
                            break;
                    }
                }
                if (Session["NombrePaciente"] == null)
                {
                    boUsuario = new UsuarioWSClient();
                    boPersona = new PersonaWSClient();
                    int id = boUsuario.obtenerUsuarioPorUsername(Session["Usuario"]?.ToString());
                    string nombre = boPersona.obtenerNombreXIdUser(id);

                    Session["NombrePaciente"] = nombre ?? "Paciente";
                }
            }
        }

        protected void IrInicio(object sender, EventArgs e) => Response.Redirect("dashboard.aspx");
        protected void IrCitas(object sender, EventArgs e) => Response.Redirect("citas.aspx");
        protected void IrHistorial(object sender, EventArgs e) => Response.Redirect("historial.aspx");
        protected void IrMedicos(object sender, EventArgs e) => Response.Redirect("medicos.aspx");
        protected void IrNotificaciones(object sender, EventArgs e)
        {
            Response.Redirect("notificaciones.aspx");
        }

        protected void IrPerfilPaciente(object sender, EventArgs e)
        {
            Response.Redirect("perfilPaciente.aspx");
        }

        protected void CerrarSesion(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../InicioSesion.aspx");
        }
    }
}