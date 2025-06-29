using ClinicaWeb.ServiciosWS;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.admin
{
    public partial class dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarHorarios();
            }
            rptHorarios.ItemCommand += rptHorarios_ItemCommand;
            rptDisponibilidades.ItemCommand += rptDisponibilidades_ItemCommand;
            rptDisponibilidades.ItemDataBound += rptDisponibilidades_ItemDataBound;
        }

        private void CargarHorarios()
        {
            MedicoWSClient boMedico = new MedicoWSClient();
            DisponibilidadWSClient boDisponibilidad = new DisponibilidadWSClient();
            EspecialidadWSClient boEspecialidad = new EspecialidadWSClient();
            medico[] doctores = boMedico.listarMedico();

            // Obtener todas las especialidades una sola vez
            especialidad[] especialidades = boEspecialidad.listarEspecialidad();

            List<DoctorDisponibilidad> lista = new List<DoctorDisponibilidad>();
            if (lista.Count() != 0)
            {
                foreach (medico doc in doctores)
                {
                    disponibilidad[] disponibilidades = boDisponibilidad.obtenerDisponibilidadXMedico(doc.docIdentidad);
                    if (disponibilidades == null)
                    {
                        continue;
                    }
                    int pendientes = 0;
                    if (disponibilidades != null)
                    {
                        foreach (disponibilidad disp in disponibilidades)
                        {
                            if (disp.activo == false) pendientes++;
                        }
                    }

                    // Buscar la especialidad correspondiente al código del doctor
                    string nombreEspecialidad = "";
                    if (especialidades != null)
                    {
                        especialidad esp = Array.Find(especialidades, e => e.idEspecialidad == doc.especialidad.idEspecialidad);
                        if (esp != null)
                            nombreEspecialidad = esp.nombre;
                    }
                    if (pendientes == 0) continue;
                    lista.Add(new DoctorDisponibilidad
                    {
                        CodigoMedico = doc.docIdentidad,
                        Nombre = doc.nombre,
                        Especialidad = nombreEspecialidad,
                        Pendientes = pendientes
                    });
                }
            }
            rptHorarios.DataSource = lista;
            rptHorarios.DataBind();
        }

        protected void rptHorarios_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "VerDisponibilidades")
            {
                string[] args = e.CommandArgument.ToString().Split('|');
                string codigoMedico = args[0];
                string nombreMedico = args[1];

                // Guardar en ViewState para uso posterior
                ViewState["CodigoMedicoSeleccionado"] = codigoMedico;

                // Cargar disponibilidades
                MedicoWSClient boMedico = new MedicoWSClient();
                DisponibilidadWSClient boDisponibilidad = new DisponibilidadWSClient();
                disponibilidad[] disponibilidades = boDisponibilidad.obtenerDisponibilidadXMedico(codigoMedico);

                rptDisponibilidades.DataSource = disponibilidades;
                rptDisponibilidades.DataBind();

                // Mostrar el nombre en el modal
                ScriptManager.RegisterStartupScript(this, this.GetType(), "abrirModal", $"document.getElementById('nombreMedicoModal').innerText = '{nombreMedico}'; var modal = new bootstrap.Modal(document.getElementById('modalDisponibilidades')); modal.show();", true);
            }
        }

        protected void rptDisponibilidades_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "CambiarEstado")
            {
                int idDisponibilidad = int.Parse(e.CommandArgument.ToString());
                string codigoMedico = ViewState["CodigoMedicoSeleccionado"].ToString();

                DisponibilidadWSClient boDisponibilidad = new DisponibilidadWSClient();
                // Obtener la disponibilidad actual
                disponibilidad disp = boDisponibilidad.obtenerDisponibilidadPorId(idDisponibilidad);
                if (disp != null)
                {
                    disp.activo = !disp.activo;
                    boDisponibilidad.modificarDisponibilidad(disp);
                }

                // Recargar disponibilidades
                disponibilidad[] disponibilidades = boDisponibilidad.obtenerDisponibilidadXMedico(codigoMedico);
                rptDisponibilidades.DataSource = disponibilidades;
                rptDisponibilidades.DataBind();

                // Reabrir el modal
                ScriptManager.RegisterStartupScript(this, this.GetType(), "abrirModal", $"var modal = new bootstrap.Modal(document.getElementById('modalDisponibilidades')); modal.show();", true);
            }
        }

        protected void rptDisponibilidades_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                var data = (disponibilidad)e.Item.DataItem; 
                var btn = (Button)e.Item.FindControl("btnCambiarEstado");
                if (btn != null)
                {
                    btn.CssClass += data.activo ? " btn-danger" : " btn-success";
                }
            }
        }
    }

    public class DoctorDisponibilidad
    {
        public string CodigoMedico { get; set; }
        public string Nombre { get; set; }
        public string Especialidad { get; set; }
        public int Pendientes { get; set; }
    }
}