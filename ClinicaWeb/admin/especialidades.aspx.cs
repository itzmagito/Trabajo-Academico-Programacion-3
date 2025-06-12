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

        private void CargarEspecialidades(string filtro = "", string estado = "")
        {
            EspecialidadWSClient client = new EspecialidadWSClient();
            var lista = client.listarEspecialidad();

            if (!string.IsNullOrWhiteSpace(filtro))
                lista = lista.Where(e => e.nombre.IndexOf(filtro, StringComparison.OrdinalIgnoreCase) >= 0).ToArray();

            if (!string.IsNullOrWhiteSpace(estado))
            {
                bool activo = estado == "activo";
                lista = lista.Where(e => Convert.ToBoolean(e.activo) == activo).ToArray();
            }

            rptEspecialidades.DataSource = lista;
            rptEspecialidades.DataBind();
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
            string filtro = txtBuscar.Text.Trim();
            string estado = ddlEstado.SelectedValue;
            CargarEspecialidades(filtro, estado);
        }

        protected void ddlEstado_SelectedIndexChanged(object sender, EventArgs e)
        {
            string filtro = txtBuscar.Text.Trim();
            string estado = ddlEstado.SelectedValue;
            CargarEspecialidades(filtro, estado);
        }
    }
}