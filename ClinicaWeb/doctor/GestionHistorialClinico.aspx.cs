using System;
using System.Collections.Generic;
using System.Linq;
using ClinicaWeb.ServiciosWS; // Asegúrate que este sea el nombre correcto de tu referencia de servicio

namespace ClinicaWeb.doctor
{
    public partial class GestionHistorialClinico : System.Web.UI.Page
    {
        // Se usa el endpoint específico para evitar el error de ambigüedad.
        private PacienteWSClient wsPacientes = new PacienteWSClient();
        private const int PacientesPorPagina = 3;
        private static List<paciente> todosPacientes = new List<paciente>();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                todosPacientes.Clear();
                CargarPacientes();
            }
        }

        private int PaginaActual
        {
            get { return ViewState["PaginaActual"] != null ? (int)ViewState["PaginaActual"] : 1; }
            set { ViewState["PaginaActual"] = value; }
        }

        private void CargarPacientes(string buscarDNI = "")
        {
            try
            {
                if (todosPacientes.Count == 0)
                {
                    todosPacientes = wsPacientes.listarPaciente()?.ToList() ?? new List<paciente>();
                }

                IEnumerable<paciente> filtrados = todosPacientes;

                if (!string.IsNullOrEmpty(buscarDNI))
                {
                    // La búsqueda se hace por DNI
                    filtrados = filtrados.Where(p => p.docIdentidad != null && p.docIdentidad.Contains(buscarDNI));
                }

                int totalRegistros = filtrados.Count();
                rptPacientes.DataSource = filtrados.Skip((PaginaActual - 1) * PacientesPorPagina).Take(PacientesPorPagina).ToList();
                rptPacientes.DataBind();

                int totalPaginas = (int)Math.Ceiling((double)totalRegistros / PacientesPorPagina);
                if (PaginaActual > totalPaginas && totalPaginas > 0) PaginaActual = totalPaginas;

                var paginas = Enumerable.Range(1, Math.Max(1, totalPaginas))
                                      .Select(i => new { Numero = i, Actual = PaginaActual });
                rptPaginas.DataSource = paginas;
                rptPaginas.DataBind();

                lblMensaje.Text = "";
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error al cargar los pacientes: " + ex.Message;
            }
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            PaginaActual = 1;
            CargarPacientes(txtBuscarId.Text.Trim());
        }

        protected void rptPacientes_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            string codigoPaciente = e.CommandArgument.ToString();

            // REDIRECCIÓN CORREGIDA: Usando tus nombres de página originales.
            if (e.CommandName == "VerPerfil")
            {
                Response.Redirect($"PerfilPaciente.aspx?codigo={codigoPaciente}");
            }
            else if (e.CommandName == "VerHistorial")
            {
                Response.Redirect($"HistorialClinicoPaciente.aspx?codigo={codigoPaciente}");
            }
        }

        protected void rptPaginas_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Paginar")
            {
                PaginaActual = Convert.ToInt32(e.CommandArgument);
                CargarPacientes(txtBuscarId.Text.Trim());
            }
        }
    }
}