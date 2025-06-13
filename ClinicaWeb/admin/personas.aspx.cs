using ClinicaWeb.ServiciosWS;
using System;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.admin
{   

    public partial class personas : System.Web.UI.Page
    {
        private PersonaWSClient boPersona = new PersonaWSClient();
        private BindingList<persona> personasList;
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                CargarPersonas();
            }
        }

        private void CargarPersonas(string filtro = "", string estado = "")
        {
            boPersona = new PersonaWSClient();
            var lista = boPersona.listarPersona();

            if (!string.IsNullOrWhiteSpace(filtro))
                lista = lista.Where(e => e.nombre.IndexOf(filtro, StringComparison.OrdinalIgnoreCase) >= 0).ToArray();

            if (!string.IsNullOrWhiteSpace(estado))
            {
                bool activo = estado == "activo";
                lista = lista.Where(e => Convert.ToBoolean(e.activo) == activo).ToArray();
            }
            
            Session["personas"] = lista;
            gvPersonas.DataSource = lista;
            gvPersonas.DataBind();
        }

        protected void IrNuevaPersona(object sender, EventArgs e)
        {
            Response.Redirect("agregar-persona.aspx");
        }

        protected void gvPersonas_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvPersonas.PageIndex = e.NewPageIndex;

            // Recuperar la lista de usuarios desde la sesión
            var lista = Session["personas"];  // O tipo adecuado según tu lista

            gvPersonas.DataSource = lista;  // Actualizar el GridView
            gvPersonas.DataBind();  // Renderizar la tabla
        }

        protected void gvPersonas_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                e.Row.Cells[1].Text = DataBinder.Eval(e.Row.DataItem, "Nombre") + " " + DataBinder.Eval(e.Row.DataItem, "PrimerApellido") + " " + DataBinder.Eval(e.Row.DataItem, "SegundoApellido");
                bool estado = Convert.ToBoolean(DataBinder.Eval(e.Row.DataItem, "Activo"));
                e.Row.Cells[2].Text = estado ? "Activo" : "Inactivo";

                // Si está inactivo, desactiva el botón eliminar
                if (!estado)
                {
                    LinkButton btnEliminar = (LinkButton)e.Row.FindControl("btnEliminar");
                    if (btnEliminar != null)
                    {
                        btnEliminar.Enabled = false;
                        btnEliminar.CssClass = "btn btn-sm btn-secondary disabled";
                        btnEliminar.OnClientClick = "";  // Quita el confirm
                    }
                }
            }
        }

        protected void btnModificar_Click(object sender, EventArgs e)
        {
            boPersona = new PersonaWSClient();
            var lista = boPersona.listarPersona();
            string docIdentidad = (((LinkButton)sender).CommandArgument);
            persona personaSeleccionada = lista.SingleOrDefault(x => x.docIdentidad == docIdentidad);
            Session["personaSeleccionada"] = personaSeleccionada;
            Response.Redirect("agregar-persona.aspx?accion=modificar");
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            var boton = (LinkButton)sender;
            string docIdentidad = (((LinkButton)sender).CommandArgument);

            boPersona = new PersonaWSClient();
            var lista = boPersona.listarPersona();
            var persona = lista.FirstOrDefault(u => u.docIdentidad == docIdentidad);

            if (persona != null && !persona.activo)
            {
                string script = "alert('Esta persona ya se encuentra inactiva.');";
                ScriptManager.RegisterStartupScript(this, GetType(), "PersonaInactiva", script, true);
                return;
            }

            // Eliminar (inactivar) usuario
            boPersona.eliminarPersona(docIdentidad);

            // Refrescar lista
            var listaActualizada = boPersona.listarPersona();
            Session["personas"] = listaActualizada;
            gvPersonas.DataSource = listaActualizada;
            gvPersonas.DataBind();

            // Evitar reenvío accidental
            Response.Redirect("personas.aspx");
        }

        protected void txtBuscar_TextChanged(object sender, EventArgs e)
        {
            string filtro = txtBuscar.Text.Trim();
            string estado = ddlEstado.SelectedValue;
            CargarPersonas(filtro, estado);
        }

        protected void ddlEstado_SelectedIndexChanged(object sender, EventArgs e)
        {
            string filtro = txtBuscar.Text.Trim();
            string estado = ddlEstado.SelectedValue;
            CargarPersonas(filtro, estado);
        }
    }
}