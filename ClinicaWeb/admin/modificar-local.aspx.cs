using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using ClinicaWeb.ServiciosWS;
using System.Collections.Generic;

namespace ClinicaWeb.admin
{
    public partial class modificar_local : System.Web.UI.Page
    {
        private LocalWSClient boLocal = new LocalWSClient();
        private DepartamentoWSClient boDepartamento = new DepartamentoWSClient();
        private CiudadWSClient boCiudad = new CiudadWSClient();
        private EspecialidadWSClient boEspecialidad = new EspecialidadWSClient();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string idStr = Request.QueryString["id"];
                if (string.IsNullOrEmpty(idStr))
                {
                    Response.Redirect("locales.aspx");
                    return;
                }

                int idLocal = int.Parse(idStr);
                hfIdLocal.Value = idLocal.ToString();

                CargarDepartamentos();
                CargarEspecialidades();
                CargarDatosLocal(idLocal);
            }
        }

        private void CargarDepartamentos()
        {
            ddlDepartamento.Items.Clear();
            ddlDepartamento.Items.Add(new ListItem("Seleccione un departamento", ""));
            foreach (var d in boDepartamento.listarDepartamentos())
                ddlDepartamento.Items.Add(new ListItem(d.nombre, d.id.ToString()));
        }

        private void CargarEspecialidades()
        {
            chkEspecialidades.Items.Clear();
            foreach (var esp in boEspecialidad.listarEspecialidad())
            {
                if (esp.activo)
                {
                    chkEspecialidades.Items.Add(new ListItem(esp.nombre, esp.idEspecialidad.ToString()));
                }
            }
        }

        private void CargarCiudades(int idDepartamento)
        {
            var ciudades = boCiudad.listarCiudades().Where(c => c.departamento.id == idDepartamento);
            ddlCiudad.Items.Clear();
            ddlCiudad.Items.Add(new ListItem("Seleccione una ciudad", ""));
            foreach (var c in ciudades)
                ddlCiudad.Items.Add(new ListItem(c.nombre, c.id.ToString()));
        }

        protected void ddlDepartamento_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (int.TryParse(ddlDepartamento.SelectedValue, out int idDep))
                CargarCiudades(idDep);
        }

        private void CargarDatosLocal(int idLocal)
        {
            var local = boLocal.obtenerLocalPorId(idLocal);

            txtDireccion.Text = local.direccion;
            txtUbigeo.Text = local.ubigeo;

            ddlDepartamento.SelectedValue = local.departamento.id.ToString();
            CargarCiudades(local.departamento.id);
            ddlCiudad.SelectedValue = local.ciudad.id.ToString();

            ddlEstado.SelectedValue = local.activo ? "1" : "0";

            foreach (ListItem item in chkEspecialidades.Items)
            {
                if (local.especialidades != null && local.especialidades.Any(e => e.idEspecialidad.ToString() == item.Value))
                {
                    item.Selected = true; // Marca el checkbox si ya tiene la especialidad
                }
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            local localModificado = new local();
            localModificado.idLocal = int.Parse(hfIdLocal.Value);
            localModificado.direccion = txtDireccion.Text.Trim();
            localModificado.ubigeo = txtUbigeo.Text.Trim();

            localModificado.departamento = new departamento
            {
                id = int.Parse(ddlDepartamento.SelectedValue)
            };

            localModificado.ciudad = new ciudad
            {
                id = int.Parse(ddlCiudad.SelectedValue)
            };

            localModificado.activo = ddlEstado.SelectedValue == "1";

            localModificado.empresa = new empresa
            {
                idEmpresa = 1 // Fijo o ajustable según lógica
            };

            // Obtener especialidades seleccionadas
            var especialidadesSeleccionadas = new List<especialidad>();
            var todasEspecialidades = boEspecialidad.listarEspecialidad();

            foreach (ListItem item in chkEspecialidades.Items)
            {
                if (item.Selected)
                {
                    int idEsp = int.Parse(item.Value);
                    var esp = todasEspecialidades.FirstOrDefault(espItem => espItem.idEspecialidad == idEsp);
                    if (esp != null)
                    {
                        esp.locales = null;
                        esp.medicos = null;
                        especialidadesSeleccionadas.Add(esp);
                    }
                }
            }

            localModificado.especialidades = especialidadesSeleccionadas.ToArray();

            try
            {
                int resultado = boLocal.modificarLocal(localModificado);
                // Podrías validar el resultado si deseas mostrar un mensaje
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error al modificar local: " + ex.Message);
            }

            Response.Redirect("locales.aspx");
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("locales.aspx");
        }
    }
}
