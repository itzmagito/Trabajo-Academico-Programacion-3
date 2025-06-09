using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using ClinicaWeb.ServiciosWS;
using System.Web.UI.HtmlControls;

namespace ClinicaWeb
{
    public partial class InicioSesion : System.Web.UI.Page
    {
        private UsuarioWSClient usuarioWS = new UsuarioWSClient();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Verificar si hay una sesión activa
                if (Session["Usuario"] != null)
                {
                    //RedirigirSegunRol();
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string usuario = Request.Form["usuario"];
            string contraseña = Request.Form["contraseña"];

            string resultado = ValidarCredenciales(usuario, contraseña);
            if (resultado!=null) // Si la validación fue exitosa
            {
                // Guardar información del usuario en la sesión
                Session["Usuario"] = usuario;
                
                // Redirigir según el rol
                RedirigirSegunRol(resultado);
            }
            else
            {
                // Mostrar mensaje de error
                ScriptManager.RegisterStartupScript(this, GetType(), "ErrorLogin", 
                    "alert('Usuario o contraseña incorrectos');", true);
            }
        }

        private void RedirigirSegunRol(string rol)
        {
            
            switch (rol)
            {
                case "ADMINISTRADOR":
                    Response.Redirect("admin/dashboard.aspx");
                    break;
                case "MEDICO":
                    Response.Redirect("doctor/dashboard.aspx");
                    break;
                case "PACIENTE":
                    Response.Redirect("patient/dashboard.aspx");
                    break;
                default:
                    Response.Redirect("InicioSesion.aspx");
                    break;
            }
        }
        
        private string ValidarCredenciales(string usuario, string contraseña)
        {
            UsuarioWSClient boUsuario = new UsuarioWSClient();
            try
            {
                string rol=boUsuario.verificarUsuario(usuario, contraseña);
                if (rol != null)
                {
                    return rol;
                }
                else
                {
                    //System.Diagnostics.Debug.WriteLine("Usuario o contraseña incorrectos");
                    return null;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en validación: {ex.Message}");
                return null;
            }
        }
    }
}