using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace ClinicaWeb.doctor
{
    public partial class configuracionCuenta : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Simular carga de correo actual
               // txtCorreo.Text = Session["CorreoDoctor"] != null ? Session["CorreoDoctor"].ToString() : "doctor@email.com";
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            
            string correo = txtCorreo.Text.Trim();
            string passActual = txtPasswordActual.Text;
            string passNueva = txtPasswordNueva.Text;
            string passConfirmar = txtPasswordConfirmar.Text;

            if (string.IsNullOrEmpty(correo) || string.IsNullOrEmpty(passActual) || string.IsNullOrEmpty(passNueva) || string.IsNullOrEmpty(passConfirmar))
            {
                lblMensaje.Text = "Por favor, completa todos los campos.";
                lblMensaje.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (passNueva != passConfirmar)
            {
                lblMensaje.Text = "Las contraseñas nuevas no coinciden.";
                lblMensaje.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // Aquí iría la lógica real de actualización en base de datos
            // Simulación:
            Session["CorreoDoctor"] = correo;
            lblMensaje.Text = "¡Datos actualizados correctamente!";
            lblMensaje.ForeColor = System.Drawing.Color.Green;
            
        }
    }
}