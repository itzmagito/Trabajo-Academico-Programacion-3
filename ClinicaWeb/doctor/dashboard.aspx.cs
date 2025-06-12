using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.doctor
{
    public partial class dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {/*
            if (Session["Usuario"] == null || Session["rol"] == null || Session["rol"].ToString() != "MEDICO")
            {
                Response.Redirect("InicioSesion.aspx");
            }*/
            if (Session["Usuario"] == null)
            {
                Response.Redirect("~/InicioSesion.aspx");
                return;
            }

            string rol = Session["rol"]?.ToString();

            if (rol != "MEDICO")
            {
                switch (rol)
                {
                    case "PACIENTE":
                        Response.Redirect("~/patient/dashboard.aspx");
                        break;
                    case "ADMINISTRADOR":
                        Response.Redirect("~/admin/dashboard.aspx");
                        break;
                    default:
                        Response.Redirect("~/dashboard.aspx");
                        break;
                }
            }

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

        protected void IrDashboard(object sender, EventArgs e)
        {
            Response.Redirect("dashboard.aspx");
        }
        protected void IrAgenda(object sender, EventArgs e)
        {
            Response.Redirect("agenda.aspx");
        }
        protected void IrPacientes(object sender, EventArgs e)
        {
            Response.Redirect("pacientes.aspx");
        }
        protected void IrHorarios(object sender, EventArgs e)
        {
            Response.Redirect("horarios.aspx");
        }
        protected void IrReportes(object sender, EventArgs e)
        {
            Response.Redirect("reportes.aspx");
        }
        protected void IrNotificaciones(object sender, EventArgs e)
        {
            Response.Redirect("notificaciones.aspx");
        }
        protected void txtBuscar_TextChanged(object sender, EventArgs e)
        {
            // Aquí puedes implementar la lógica de búsqueda
            //string terminoBusqueda = txtBuscar.Text.Trim();
            // Por ahora solo redirigimos a la misma página
            Response.Redirect(Request.RawUrl);
        }
    }
}