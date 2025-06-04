using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using ClinicaWeb.ServiciosWS;

namespace ClinicaWeb.admin
{
    public partial class especialidades : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                CargarEspecialidades();
        }

        private void CargarEspecialidades(string filtro = "")
        {
            EspecialidadWSClient client = new EspecialidadWSClient();
            var lista = client.listarEspecialidad();

            if (!string.IsNullOrWhiteSpace(filtro))
                lista = lista.Where(e => e.nombre.IndexOf(filtro, StringComparison.OrdinalIgnoreCase) >= 0).ToArray();

            rptEspecialidades.DataSource = lista;
            rptEspecialidades.DataBind();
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
        protected void IrNuevaEspecialidad(object sender, EventArgs e)
        {
            Response.Redirect("nueva-especialidad.aspx");
        }

        protected void rptEspecialidades_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Editar")
            {
                string id = e.CommandArgument.ToString();
                Response.Redirect("nueva-especialidad.aspx?id=" + id);
            }
        }

        protected void txtBuscar_TextChanged(object sender, EventArgs e)
        {
            CargarEspecialidades(txtBuscar.Text.Trim());
        }
    }
}