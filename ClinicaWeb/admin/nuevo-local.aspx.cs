using Antlr.Runtime.Misc;
using ClinicaWeb.ServiciosWS;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.admin
{
    public partial class nuevo_local : System.Web.UI.Page
    {
        private DepartamentoWSClient boDepartamento;
        private CiudadWSClient boCiudad;
        private EspecialidadWSClient boEspecialidad;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarDepartamentos();
                CargarEspecialidades();
            }
        }

        private void CargarDepartamentos()
        {
            boDepartamento = new DepartamentoWSClient();
            var departamentos = boDepartamento.listarDepartamentos();

            ddlDepartamento.Items.Clear();
            ddlDepartamento.Items.Add(new ListItem("Seleccione un departamento", ""));

            foreach (var dep in departamentos)
            {
                ddlDepartamento.Items.Add(new ListItem(dep.nombre, dep.id.ToString()));
            }
        }

        private void CargarEspecialidades()
        {
            boEspecialidad = new EspecialidadWSClient();
            var especialidades = boEspecialidad.listarEspecialidad();

            lstEspecialidades.Items.Clear();
            foreach (var esp in especialidades)
            {
                if (esp.activo) // Solo especialidades activas
                    lstEspecialidades.Items.Add(new ListItem(esp.nombre, esp.idEspecialidad.ToString()));
            }
        }

        protected void ddlDepartamento_SelectedIndexChanged(object sender, EventArgs e)
        {
            string departamentoId = ddlDepartamento.SelectedValue;
            if (!string.IsNullOrEmpty(departamentoId))
            {
                CargarCiudades(Convert.ToInt32(departamentoId));
            }
            else
            {
                ddlCiudad.Items.Clear();
                ddlCiudad.Items.Add(new ListItem("Seleccione una ciudad", ""));
            }
        }

        private void CargarCiudades(int departamentoId)
        {
            boCiudad = new CiudadWSClient();
            var lista = boCiudad.listarCiudades();
            var ciudades = lista.Where(e => e.departamento.id == departamentoId).ToArray();

            ddlCiudad.Items.Clear();
            ddlCiudad.Items.Add(new ListItem("Seleccione una ciudad", ""));

            foreach (var ciudad in ciudades)
            {
                ddlCiudad.Items.Add(new ListItem(ciudad.nombre, ciudad.id.ToString()));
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

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            // Crear instancia del servicio
            LocalWSClient boLocal = new LocalWSClient();

            // Construir el objeto local
            local nuevoLocal = new local();
            nuevoLocal.direccion = txtDireccion.Text.Trim();
            nuevoLocal.ubigeo = txtUbigeo.Text.Trim();
            nuevoLocal.departamento = new departamento();
            nuevoLocal.departamento.id = int.Parse(ddlDepartamento.SelectedValue);
            nuevoLocal.ciudad = new ciudad();
            nuevoLocal.ciudad.id = int.Parse(ddlCiudad.SelectedValue);
            nuevoLocal.activo = ddlEstado.SelectedValue == "1" ? true : false;
            nuevoLocal.empresa = new empresa();
            nuevoLocal.empresa.idEmpresa = 1; // Asignar ID de empresa por defecto

            // Obtener especialidades seleccionadas
            var especialidadesSeleccionadas = new List<especialidad>();
            boEspecialidad = new EspecialidadWSClient();
            var todasEspecialidades = boEspecialidad.listarEspecialidad();

            foreach (ListItem item in lstEspecialidades.Items)
            {
                if (item.Selected)
                {
                    int idEsp = int.Parse(item.Value);
                    especialidad esp = todasEspecialidades.FirstOrDefault(a => a.idEspecialidad == idEsp);
                    esp.activo = true;
                    esp.medicos = null;
                    esp.locales = null;
                    esp.nombre = "fabcd";
                    if (esp != null)
                        especialidadesSeleccionadas.Add(esp);
                }
            }
            nuevoLocal.especialidades = especialidadesSeleccionadas.ToArray();

            foreach (var esp in nuevoLocal.especialidades)
            {
                System.Diagnostics.Debug.WriteLine($"ID: {esp.idEspecialidad} - Nombre: {esp.nombre}");
            }
            // System.Diagnostics.Debug.WriteLine(message: $"Total especialidades enviadas: {nuevoLocal.especialidades.LongCount}");

            // Insertar en la base de datos
            try
            {
                int resultado = boLocal.insertarLocal(nuevoLocal);
            }
            catch (Exception ex)
            {
                // Manejo de errores
                System.Diagnostics.Debug.WriteLine("Error al insertar local: " + ex.Message);
            }
            Response.Redirect("locales.aspx");
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("locales.aspx");
        }
    }
}