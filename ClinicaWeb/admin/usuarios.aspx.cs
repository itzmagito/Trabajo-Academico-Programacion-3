using ClinicaWeb.ServiciosWS;
using System;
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
        private UsuarioWSClient boUsuario;
        private BindingList<usuario> usuariosList;
        protected void Page_Load(object sender, EventArgs e)
        {
            boUsuario = new UsuarioWSClient();

            if (!IsPostBack)
            {
                usuariosList = new BindingList<usuario>(boUsuario.listarUsuario());
                Session["usuarios"] = usuariosList;
                gvUsuarios.DataSource = usuariosList;
                gvUsuarios.DataBind();
            }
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

            // Recuperar de sesión o volver a cargar
            usuario[] lista;
            if (Session["usuarios"] != null)
            {
                lista = Session["usuarios"] as usuario[];
            }
            else
            {
                boUsuario = new UsuarioWSClient();
                lista = boUsuario.listarUsuario();
                Session["usuarios"] = lista;
            }

            gvUsuarios.DataSource = lista;
            gvUsuarios.DataBind();
        }


        protected void gvUsuarios_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                e.Row.Cells[0].Text = ((Int32)DataBinder.Eval(e.Row.DataItem, "IdUsuario")).ToString();
                e.Row.Cells[1].Text = DataBinder.Eval(e.Row.DataItem, "Username").ToString();
                e.Row.Cells[2].Text = DataBinder.Eval(e.Row.DataItem, "Rol").ToString();
                e.Row.Cells[3].Text = DataBinder.Eval(e.Row.DataItem, "Activo").ToString();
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
            int idUsuario = Int32.Parse(((LinkButton)sender).CommandArgument);
            usuario usuarioSeleccionado = usuariosList.SingleOrDefault(x => x.idUsuario == idUsuario);
            Session["usuarioSeleccionado"] = usuarioSeleccionado;
            Response.Redirect("agregar-usuario.aspx?accion=modificar");
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            var boton = (LinkButton)sender;
            string arg = boton.CommandArgument;

            if (string.IsNullOrEmpty(arg))
            {
                Response.Write("<script>alert('El CommandArgument está vacío');</script>");
                return;
            }

            if (int.TryParse(arg, out int id))
            {
                boUsuario = new UsuarioWSClient();
                boUsuario.eliminarUsuarioPorId(id);

                // Recargar lista actualizada
                var lista = boUsuario.listarUsuario();
                Session["usuarios"] = lista;
                gvUsuarios.DataSource = lista;
                gvUsuarios.DataBind();
            }
            else
            {
                Response.Write("<script>alert('ID inválido: " + arg + "');</script>");
            }
        }
    }
}