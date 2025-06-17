using System;
using System.Linq;
using System.Web.UI.WebControls;
using ClinicaWeb.ServiciosWS;

namespace ClinicaWeb.admin
{
    public partial class medicos : System.Web.UI.Page
    {
        private MedicoWSClient ws = new MedicoWSClient();
        private EspecialidadWSClient wsEsp = new EspecialidadWSClient();
        private const int PageSize = 3;

        protected int CurrentPage
        {
            get
            {
                if (ViewState["CurrentPage"] == null || (int?)ViewState["CurrentPage"] < 1)
                    ViewState["CurrentPage"] = 1;
                return (int)ViewState["CurrentPage"];
            }
            set
            {
                ViewState["CurrentPage"] = value < 1 ? 1 : value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CurrentPage = 1;
                CargarEspecialidades();
                FiltrarMedicos();
            }
        }

        // 1. Cargar  especialidades
        private void CargarEspecialidades()
        {
            ddlEspecialidad.Items.Clear();
            ddlEspecialidad.Items.Add(new ListItem("Todas las especialidades", "0"));
            var especialidades = wsEsp.listarEspecialidad();
            foreach (var esp in especialidades)
            {
                ddlEspecialidad.Items.Add(new ListItem(esp.nombre, esp.idEspecialidad.ToString()));
            }
        }
        private void FiltrarMedicos()
        {
            var medicos = ws.listarMedico();
            int idEsp = int.Parse(ddlEspecialidad.SelectedValue);
            string nombreEsp = ddlEspecialidad.SelectedItem.Text;
            string estado = ddlEstado.SelectedValue;

            // Filtra por especialidad
            if (idEsp != 0)
            {
                medicos = medicos
                    .Where(m => m.especialidad != null && m.especialidad.nombre == nombreEsp)
                    .ToArray();
            }

            // Filtra por estado
            if (!string.IsNullOrEmpty(estado))
            {
                bool activo = estado == "activo";
                medicos = medicos
                    .Where(m => m.activo == activo)
                    .ToArray();
            }

            int total = medicos.Length;
            int pageCount = (int)Math.Ceiling(total / (double)PageSize);
            if (CurrentPage > pageCount) CurrentPage = 1;

            var paged = medicos.Skip((CurrentPage - 1) * PageSize).Take(PageSize).ToArray();
            rptMedicos.DataSource = paged;
            rptMedicos.DataBind();

            var paginas = Enumerable.Range(1, pageCount == 0 ? 1 : pageCount).ToList();
            rptPaginas.DataSource = paginas;
            rptPaginas.DataBind();

            btnPagPrev.Enabled = CurrentPage > 1;
            btnPagNext.Enabled = CurrentPage < pageCount;
        }






        protected void ddlEspecialidad_SelectedIndexChanged(object sender, EventArgs e)
        {
            CurrentPage = 1;
            FiltrarMedicos();
        }


        protected void btnPagPrev_Click(object sender, EventArgs e)
        {
            if (CurrentPage > 1) CurrentPage--;
            FiltrarMedicos();
        }

        protected void btnPagNext_Click(object sender, EventArgs e)
        {
            var medicos = ws.listarMedico();
            int idEsp = int.Parse(ddlEspecialidad.SelectedValue);
            if (idEsp != 0)
            {

                medicos = medicos.Where(m =>

                    m.especialidad != null && m.especialidad.idEspecialidad == idEsp

                ).ToArray();
            }
            int total = medicos.Length;
            int pageCount = (int)Math.Ceiling(total / (double)PageSize);
            if (CurrentPage < pageCount) CurrentPage++;
            FiltrarMedicos();
        }

        protected void btnPag_Click(object sender, EventArgs e)
        {
            var btn = (Button)sender;
            int nuevaPagina = int.Parse(btn.CommandArgument);
            CurrentPage = nuevaPagina;
            FiltrarMedicos();
        }


        protected void rptMedicos_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string codigoMedico = e.CommandArgument.ToString();
            if (e.CommandName == "VerPerfil")
                Response.Redirect($"PerfilMedico.aspx?codigoMedico={codigoMedico}");
            else if (e.CommandName == "VerAgenda")
                Response.Redirect($"AgendaMedico.aspx?codigoMedico={codigoMedico}");


        }

        protected void ddlEstado_SelectedIndexChanged(object sender, EventArgs e)
        {
            CurrentPage = 1;
            FiltrarMedicos();
        }

        protected void btnBuscarId_Click(object sender, EventArgs e)
        {
            string id = txtBuscarId.Text.Trim();
            if (!string.IsNullOrEmpty(id))
            {
                var medico = ws.obtenerMedicoPorId(id);


                if (medico != null)
                {
                    var medicos = ws.listarMedico();
                    var real = medicos.FirstOrDefault(m => m.codigoMedico == medico.codigoMedico);
                    if (real != null)
                        medico.activo = real.activo;
                }


                string estadoSeleccionado = ddlEstado.SelectedValue; // act o ivnactivo

                bool mostrar = false;
                if (medico != null)
                {
                    if (estadoSeleccionado == "activo" && medico.activo)
                        mostrar = true;
                    else if (estadoSeleccionado == "inactivo" && !medico.activo)
                        mostrar = true;
                }

                if (mostrar)
                {
                    rptMedicos.DataSource = new[] { medico };
                    rptMedicos.DataBind();
                    rptPaginas.DataSource = new int[0];
                    rptPaginas.DataBind();
                    btnPagPrev.Enabled = false;
                    btnPagNext.Enabled = false;
                }
                else
                {
                    rptMedicos.DataSource = null;
                    rptMedicos.DataBind();
                    rptPaginas.DataSource = new int[0];
                    rptPaginas.DataBind();
                    btnPagPrev.Enabled = false;
                    btnPagNext.Enabled = false;
                }
            }
        }




        protected void btnLimpiarBusqueda_Click(object sender, EventArgs e)
        {
            txtBuscarId.Text = "";
            CurrentPage = 1;
            FiltrarMedicos();
        }

        protected void btnAgregarMedico_Click(object sender, EventArgs e)
        {
            Response.Redirect("agregar-medico.aspx");
        }



        protected void btnDashboard_Click(object sender, EventArgs e) => Response.Redirect("dashboard.aspx");
        protected void btnUsuarios_Click(object sender, EventArgs e) => Response.Redirect("usuarios.aspx");
        protected void btnMedicos_Click(object sender, EventArgs e) => Response.Redirect("medicos.aspx");
        protected void btnEspecialidades_Click(object sender, EventArgs e) => Response.Redirect("especialidades.aspx");
        protected void btnLocales_Click(object sender, EventArgs e) => Response.Redirect("locales.aspx");
        protected void btnReportes_Click(object sender, EventArgs e) => Response.Redirect("reportes.aspx");
        protected void btnConfiguracion_Click(object sender, EventArgs e) => Response.Redirect("configuracion.aspx");
    }
}
