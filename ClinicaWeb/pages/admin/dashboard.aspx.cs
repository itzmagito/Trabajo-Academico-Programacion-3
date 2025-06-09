using System;

namespace ClinicaWeb
{
    public partial class Dashboard : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Aquí puedes cargar los datos iniciales del dashboard
                string usuario = Session["Usuario"]?.ToString();
                if (!string.IsNullOrEmpty(usuario))
                {
                    // Mostrar información del usuario
                    lblUsuario.Text = $"Bienvenido, {usuario}";
                }
            }
        }

        protected void btnCerrarSesion_Click(object sender, EventArgs e)
        {
            // Limpiar la sesión
            Session.Clear();
            Session.Abandon();
            
            // Redirigir al login
            Response.Redirect("~/InicioSesion.aspx");
        }
    }
} 