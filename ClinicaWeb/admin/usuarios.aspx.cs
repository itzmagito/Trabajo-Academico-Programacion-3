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
    public partial class usuarios : System.Web.UI.Page
    {
        private UsuarioWSClient boUsuario = new UsuarioWSClient();
        private BindingList<usuario> usuariosList;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                CargarUsuarios();
        }

        private void CargarUsuarios(string filtro = "", string estado = "", string rol = "")
        {
            boUsuario = new UsuarioWSClient();
            var lista = boUsuario.listarUsuario();

            if (!string.IsNullOrWhiteSpace(filtro))
                lista = lista.Where(e => e.username.IndexOf(filtro, StringComparison.OrdinalIgnoreCase) >= 0).ToArray();

            if (!string.IsNullOrWhiteSpace(estado))
            {
                bool activo = estado == "activo";
                lista = lista.Where(e => Convert.ToBoolean(e.activo) == activo).ToArray();
            }
            if (!string.IsNullOrWhiteSpace(rol))
                lista = lista.Where(e => e.rol.ToString().Equals(rol, StringComparison.OrdinalIgnoreCase)).ToArray();

            Session["usuarios"] = lista;
            gvUsuarios.DataSource = lista;
            gvUsuarios.DataBind();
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

        protected void IrDashboard(object sender, EventArgs e)
        {
            Response.Redirect("dashboard.aspx");
        }
        protected void IrAgenda(object sender, EventArgs e)
        {
            Response.Redirect("agenda.aspx");
        }
        protected void IrPacientes(object sender, EventArgs e)
        {
            Response.Redirect("pacientes.aspx");
        }
        protected void IrHorarios(object sender, EventArgs e)
        {
            Response.Redirect("horarios.aspx");
        }
        protected void IrReportes(object sender, EventArgs e)
        {
            Response.Redirect("reportes.aspx");
        }
        protected void IrNotificaciones(object sender, EventArgs e)
        {
            Response.Redirect("notificaciones.aspx");
        }
        protected void IrNuevoUsuario(object sender, EventArgs e)
        {
            Response.Redirect("agregar-usuario.aspx");
        }

        protected void gvUsuarios_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvUsuarios.PageIndex = e.NewPageIndex;

            // Recuperar la lista de usuarios desde la sesión
            var lista = Session["usuarios"];  // O tipo adecuado según tu lista

            gvUsuarios.DataSource = lista;  // Actualizar el GridView
            gvUsuarios.DataBind();  // Renderizar la tabla
        }

        protected void gvUsuarios_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                //e.Row.Cells[0].Text = ((Int32)DataBinder.Eval(e.Row.DataItem, "idUsuario")).ToString();
                //e.Row.Cells[1].Text = DataBinder.Eval(e.Row.DataItem, "Username").ToString();
                //e.Row.Cells[2].Text = DataBinder.Eval(e.Row.DataItem, "Rol").ToString();
                bool estado = Convert.ToBoolean(DataBinder.Eval(e.Row.DataItem, "Activo"));
                e.Row.Cells[3].Text = estado ? "Activo" : "Inactivo";
            }
            /*
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                e.Row.Cells[0].Text = ((Int32)DataBinder.Eval(e.Row.DataItem, "IdUsuario")).ToString();
                e.Row.Cells[1].Text = DataBinder.Eval(e.Row.DataItem, "Nombre") + " " + DataBinder.Eval(e.Row.DataItem, "PrimerApellido")
                    + " " + DataBinder.Eval(e.Row.DataItem, "SegundoApellido");
                e.Row.Cells[2].Text = DataBinder.Eval(e.Row.DataItem, "Rol").ToString();
                e.Row.Cells[3].Text = DataBinder.Eval(e.Row.DataItem, "Estado").ToString();
            }
            */
        }

        protected void btnModificar_Click(object sender, EventArgs e)
        {
            boUsuario = new UsuarioWSClient();
            var lista = boUsuario.listarUsuario();
            int idUsuario = Int32.Parse(((LinkButton)sender).CommandArgument);
            usuario usuarioSeleccionado = lista.SingleOrDefault(x => x.idUsuario == idUsuario);
            Session["usuarioSeleccionado"] = usuarioSeleccionado;
            Response.Redirect("agregar-usuario.aspx?accion=modificar");
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            var boton = (LinkButton)sender;
            int idUsuario = Int32.Parse(boton.CommandArgument);  // Obtener el ID del usuario a eliminar

            // Llamada para eliminar al usuario
            boUsuario.eliminarUsuarioPorId(idUsuario);

            // Recargar la lista de usuarios actualizada
            var lista = boUsuario.listarUsuario(); // Obtener todos los usuarios nuevamente (incluyendo cambios)

            // Actualizar la sesión con la lista más reciente
            Session["usuarios"] = lista;

            // Actualizar el GridView con la lista actualizada
            gvUsuarios.DataSource = lista;
            gvUsuarios.DataBind();

            // Redirigir para evitar problemas de doble eliminación
            Response.Redirect("usuarios.aspx");
        }
        protected void txtBuscar_TextChanged(object sender, EventArgs e)
        {
            string filtro = txtBuscar.Text.Trim();
            string estado = ddlEstado.SelectedValue; 
            string rol = ddlRol.SelectedValue;
            CargarUsuarios(filtro, estado, rol);
        }

        protected void ddlEstado_SelectedIndexChanged(object sender, EventArgs e)
        {
            string filtro = txtBuscar.Text.Trim();
            string estado = ddlEstado.SelectedValue;
            string rol = ddlRol.SelectedValue;
            CargarUsuarios(filtro, estado, rol);
        }
        protected void ddlRol_SelectedIndexChanged(object sender, EventArgs e)
        {
            string filtro = txtBuscar.Text.Trim();
            string estado = ddlEstado.SelectedValue;
            string rol = ddlRol.SelectedValue;
            CargarUsuarios(filtro, estado, rol);
        }
    }
}