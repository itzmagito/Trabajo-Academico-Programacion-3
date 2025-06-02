using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.admin
{
    public partial class nuevo_local : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            
        }

        protected void ddlDepartamento_SelectedIndexChanged(object sender, EventArgs e)
        {
            /*string departamentoId = ddlDepartamento.SelectedValue;
            if (!string.IsNullOrEmpty(departamentoId))
            {
                CargarCiudades(departamentoId);
            }
            else
            {
                ddlCiudad.Items.Clear();
                ddlCiudad.Items.Add(new ListItem("Seleccione una ciudad", ""));
            }*/
        }

        private void CargarCiudades(string departamentoId)
        {
            /*ddlCiudad.Items.Clear();
            ddlCiudad.Items.Add(new ListItem("Seleccione una ciudad", ""));

            // TODO: Cargar ciudades desde la base de datos según el departamento
            // Por ahora usamos datos de ejemplo
            Dictionary<string, string[]> ciudadesPorDepartamento = new Dictionary<string, string[]>
            {
                { "1", new string[] { "Lima", "Callao", "Huacho" } },
                { "2", new string[] { "Arequipa", "Camaná", "Mollendo" } },
                { "3", new string[] { "Trujillo", "Chiclayo", "Piura" } }
            };

            if (ciudadesPorDepartamento.ContainsKey(departamentoId))
            {
                foreach (string ciudad in ciudadesPorDepartamento[departamentoId])
                {
                    ddlCiudad.Items.Add(new ListItem(ciudad, ciudad.ToLower()));
                }
            }*/
        }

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

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
           
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("locales.aspx");
        }
    }
}