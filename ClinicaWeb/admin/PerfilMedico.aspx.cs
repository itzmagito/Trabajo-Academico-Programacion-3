using System;
using System.Linq;
using ClinicaWeb.ServiciosWS;

namespace ClinicaWeb.admin
{
    public partial class EditarMedico : System.Web.UI.Page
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

                txtEmail.Text = medico.email;
                txtTelefono.Text = medico.telefono;
                txtDireccion.Text = medico.direccion;
                ddlGenero.SelectedValue = medico.sexo.ToString();
                ddlEstado.SelectedValue = medico.activo ? "true" : "false";
            }
            else
            {
                Response.Redirect("medicos.aspx");
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            var medico = ws.obtenerMedicoPorId(codigoMedicoActual);
            if (medico == null)
            {
                Response.Redirect("medicos.aspx");
                return;
            }

            medico.email = txtEmail.Text.Trim();
            medico.telefono = txtTelefono.Text.Trim();
            medico.direccion = txtDireccion.Text.Trim();
            medico.sexo = ddlGenero.SelectedValue[0];
            medico.activo = ddlEstado.SelectedValue == "true";

            try
            {
                ws.modificarMedico(medico);
            }
            catch (Exception ex)
            {
                Response.Redirect("medicos.aspx");
            }

            Response.Redirect("medicos.aspx");
        }

        protected void btnRegresar_Click(object sender, EventArgs e)
        {
            Response.Redirect($"PerfilMedico.aspx?codigoMedico={codigoMedicoActual}");
        }


    }
}
