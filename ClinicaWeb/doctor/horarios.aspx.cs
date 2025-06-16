using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.doctor
{
    public partial class horarios : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void IrConfiguracionCuenta(object sender, EventArgs e)
        {
            Response.Redirect("configuracionCuenta.aspx");
        }

        protected void IrCerrarSesion(object sender, EventArgs e)
        {
            //Response.Redirect("../../logout.aspx");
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
        protected void txtBuscar_TextChanged(object sender, EventArgs e)
        {
            // Aquí puedes implementar la lógica de búsqueda
            //string terminoBusqueda = txtBuscar.Text.Trim();
            // Por ahora solo redirigimos a la misma página
            Response.Redirect(Request.RawUrl);
        }

        protected void btnToggleLunes_Click(object sender, EventArgs e)
        {
            bool activo = ViewState["LunesActivo"] as bool? ?? true;
            activo = !activo;
            ViewState["LunesActivo"] = activo;

            lblEstadoLunes.Text = activo ? "Activo" : "Inactivo";
            lblEstadoLunes.CssClass = "estado-turno " + (activo ? "activo" : "inactivo");
            btnToggleLunes.CssClass = "btn-toggle";
            btnToggleLunes.Text = activo ? "<i class='fas fa-toggle-on'></i>" : "<i class='fas fa-toggle-off'></i>";

            // Bloquear/desbloquear campos y tarjeta
            txtInicioLunes.Enabled = activo;
            txtFinLunes.Enabled = activo;
            horasTurnoLunes.Attributes["class"] = activo ? "horas-turno" : "horas-turno deshabilitado";
            //cardLunes.Attributes["class"] = activo ? "dia-horario" : "dia-horario bloqueado";
        }

        protected void btnToggleMartes_Click(object sender, EventArgs e)
        {
            // Ejemplo simple: alternar estado usando ViewState
            bool activo = ViewState["MartesActivo"] as bool? ?? true;
            activo = !activo;
            ViewState["MartesActivo"] = activo;

            lblEstadoMartes.Text = activo ? "Activo" : "Inactivo";
            lblEstadoMartes.CssClass = "estado-turno " + (activo ? "activo" : "inactivo");
            btnToggleMartes.CssClass = "btn-toggle";
            btnToggleMartes.Text = activo ? "<i class='fas fa-toggle-on'></i>" : "<i class='fas fa-toggle-off'></i>";
            // Bloquear/desbloquear campos y tarjeta
            txtInicioMartes.Enabled = activo;
            txtFinMartes.Enabled = activo;
            horasTurnoMartes.Attributes["class"] = activo ? "horas-turno" : "horas-turno deshabilitado";
            cardMartes.Attributes["class"] = activo ? "dia-horario" : "dia-horario bloqueado";
        }
        protected void btnToggleMiercoles_Click(object sender, EventArgs e)
        {
            // Ejemplo simple: alternar estado usando ViewState
            bool activo = ViewState["MiercolesActivo"] as bool? ?? true;
            activo = !activo;
            ViewState["MiercolesActivo"] = activo;

            lblEstadoMiercoles.Text = activo ? "Activo" : "Inactivo";
            lblEstadoMiercoles.CssClass = "estado-turno " + (activo ? "activo" : "inactivo");
            btnToggleMiercoles.CssClass = "btn-toggle";
            btnToggleMiercoles.Text = activo ? "<i class='fas fa-toggle-on'></i>" : "<i class='fas fa-toggle-off'></i>";
            // Bloquear/desbloquear campos y tarjeta
            txtInicioMiercoles.Enabled = activo;
            txtFinMiercoles.Enabled = activo;
            horasTurnoMiercoles.Attributes["class"] = activo ? "horas-turno" : "horas-turno deshabilitado";
            cardMiercoles.Attributes["class"] = activo ? "dia-horario" : "dia-horario bloqueado";
        }
        protected void btnToggleJueves_Click(object sender, EventArgs e)
        {
            // Ejemplo simple: alternar estado usando ViewState
            bool activo = ViewState["JuevesActivo"] as bool? ?? true;
            activo = !activo;
            ViewState["JuevesActivo"] = activo;

            lblEstadoJueves.Text = activo ? "Activo" : "Inactivo";
            lblEstadoJueves.CssClass = "estado-turno " + (activo ? "activo" : "inactivo");
            btnToggleJueves.CssClass = "btn-toggle";
            btnToggleJueves.Text = activo ? "<i class='fas fa-toggle-on'></i>" : "<i class='fas fa-toggle-off'></i>";
            // Bloquear/desbloquear campos y tarjeta
            txtInicioJueves.Enabled = activo;
            txtFinJueves.Enabled = activo;
            horasTurnoJueves.Attributes["class"] = activo ? "horas-turno" : "horas-turno deshabilitado";
            cardJueves.Attributes["class"] = activo ? "dia-horario" : "dia-horario bloqueado";
        }
        protected void btnToggleViernes_Click(object sender, EventArgs e)
        {
            // Ejemplo simple: alternar estado usando ViewState
            bool activo = ViewState["ViernesActivo"] as bool? ?? true;
            activo = !activo;
            ViewState["ViernesActivo"] = activo;

            lblEstadoViernes.Text = activo ? "Activo" : "Inactivo";
            lblEstadoViernes.CssClass = "estado-turno " + (activo ? "activo" : "inactivo");
            btnToggleViernes.CssClass = "btn-toggle";
            btnToggleViernes.Text = activo ? "<i class='fas fa-toggle-on'></i>" : "<i class='fas fa-toggle-off'></i>";
            // Bloquear/desbloquear campos y tarjeta
            txtInicioViernes.Enabled = activo;
            txtFinViernes.Enabled = activo;
            horasTurnoViernes.Attributes["class"] = activo ? "horas-turno" : "horas-turno deshabilitado";
            cardViernes.Attributes["class"] = activo ? "dia-horario" : "dia-horario bloqueado";
        }

        protected void btnPublicar_Click(object sender, EventArgs e)
        {
            /*
            // Ejemplo: recolectar los datos de los días y llamar al servicio
            var disponibilidad = new Disponibilidad;
            {
                LunesActivo = ViewState["LunesActivo"] as bool? ?? true,
                // Repite para los demás días...
            };

            var servicio = new DisponibilidadService();
            servicio.InsertarDisponibilidad(disponibilidad);

            // Opcional: mostrar mensaje de éxito
            // lblMensaje.Text = "Disponibilidad publicada correctamente.";*/
        }
    }
}