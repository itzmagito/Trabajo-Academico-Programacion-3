using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.patient
{
    public partial class dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            /*
            if (Session["Usuario"] == null || Session["rol"] == null || Session["rol"].ToString() != "PACIENTE")
            {
  
            }*/
            if (Session["Usuario"] == null)
            {
                // No ha iniciado sesión
                Response.Redirect("../InicioSesion.aspx");
                return;
            }

            string rol = Session["rol"]?.ToString();

            if (rol != "PACIENTE")
            {
                // Si no es paciente, mándalo a su dashboard correspondiente
                switch (rol)
                {
                    case "MEDICO":
                        Response.Redirect("~/doctor/dashboard.aspx");
                        break;
                    case "ADMINISTRADOR":
                        Response.Redirect("~/admin/dashboard.aspx");
                        break;
                    default:
                        Response.Redirect("~/dashboard.aspx"); // Por si acaso
                        break;
                }
            }
        }

        protected void IrInicio(object sender, EventArgs e)
        {
            Response.Redirect("dashboard.aspx");
        }
        protected void IrCitas(object sender, EventArgs e)
        {
            Response.Redirect("citas.aspx");
        }
        protected void IrHistorial(object sender, EventArgs e)
        {
            Response.Redirect("historial.aspx");
        }
        protected void IrMedicos(object sender, EventArgs e)
        {
            Response.Redirect("medicos.aspx");
        }
        protected void IrNotificaciones(object sender, EventArgs e)
        {
            Response.Redirect("notificaciones.aspx");
        }
        protected void IrConfiguracionCuenta(object sender, EventArgs e)
        {
            Response.Redirect("configuracionCuenta.aspx");
        }
        protected void IrCerrarSesion(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("InicioSesion.aspx");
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