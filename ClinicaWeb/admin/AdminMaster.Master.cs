using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.admin
{
    public partial class AdminMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] == null || Session["rol"] == null || Session["rol"].ToString() != "ADMINISTRADOR")
            {
                if (Session["Usuario"] == null)
                {
                    Response.Redirect("~/InicioSesion.aspx");
                    return;
                }

                string rol = Session["rol"]?.ToString();

                if (rol != "ADMINISTRADOR")
                {
                    switch (rol)
                    {
                        case "PACIENTE":
                            Response.Redirect("~/patient/dashboard.aspx");
                            break;
                        case "MEDICO":
                            Response.Redirect("~/doctor/dashboard.aspx");
                            break;
                        default:
                            Response.Redirect("~/dashboard.aspx");
                            break;
                    }
                }
            }
        }
        protected void btnDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("dashboard.aspx");
        }

        protected void btnUsuarios_Click(object sender, EventArgs e)
        {
            Response.Redirect("usuarios.aspx");
        }
        protected void btnPersonas_Click(object sender, EventArgs e)
        {
            Response.Redirect("personas.aspx");
        }
        protected void btnAdministradores_Click(object sender, EventArgs e)
        {
            Response.Redirect("administradores.aspx");
        }
        protected void btnMedicos_Click(object sender, EventArgs e)
        {
            Response.Redirect("medicos.aspx");
        }

        protected void btnEspecialidades_Click(object sender, EventArgs e)
        {
            Response.Redirect("especialidades.aspx");
        }

        protected void btnLocales_Click(object sender, EventArgs e)
        {
            Response.Redirect("locales.aspx");
        }

        protected void btnReportes_Click(object sender, EventArgs e)
        {
            Response.Redirect("reportes.aspx");
        }
        protected void btnConfiguracion_Click(object sender, EventArgs e)
        {
            Response.Redirect("configuracion.aspx");
        }

        protected void IrConfigCuenta(object sender, EventArgs e)
        {
            Response.Redirect("dashboard.aspx");
        }

        protected void CerrarSesion(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../InicioSesion.aspx");
        }
    }
}