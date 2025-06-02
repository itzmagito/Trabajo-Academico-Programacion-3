using System;
using System.Web.UI;

namespace ClinicaWeb.admin
{
    public partial class agregar_usuario : Page
    {
        protected void btnDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("dashboard.aspx");
        }

        protected void btnUsuarios_Click(object sender, EventArgs e)
        {
            Response.Redirect("usuarios.aspx");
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

        protected void IrConfiguracionCuenta(object sender, EventArgs e)
        {
            Response.Redirect("configuracion-cuenta.aspx"); // Cambia el nombre si tu página es diferente
        }

        protected void IrCerrarSesion(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("cerrarSesion.aspx");
        }

        protected void IrNuevoUsuario(object sender, EventArgs e)
        {
            Response.Redirect("agregar-usuario.aspx");
        }
    }
}