using System;
using ClinicaWeb.ServiciosWS;

namespace ClinicaWeb.admin
{
    public partial class agregar_medico : System.Web.UI.Page
    {
        private ClinicaWeb.ServiciosWS.MedicoWSClient wsMedico = new ClinicaWeb.ServiciosWS.MedicoWSClient();
        private ClinicaWeb.ServiciosWS.EspecialidadWSClient wsEspecialidad = new ClinicaWeb.ServiciosWS.EspecialidadWSClient();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Llena años desde 2025 hasta 1900
                ddlAnio.Items.Clear();
                ddlAnio.Items.Add(new System.Web.UI.WebControls.ListItem("Año", ""));
                for (int anio = DateTime.Now.Year; anio >= 1900; anio--)
                {
                    ddlAnio.Items.Add(anio.ToString());
                }

                ddlDia.Items.Clear();
                ddlDia.Items.Add(new System.Web.UI.WebControls.ListItem("Día", ""));

                // Llena especialidades
                ddlEspecialidad.Items.Clear();
                ddlEspecialidad.Items.Add(new System.Web.UI.WebControls.ListItem("Seleccione", ""));
                var especialidades = wsEspecialidad.listarEspecialidad();
                foreach (var esp in especialidades)
                {
                    ddlEspecialidad.Items.Add(new System.Web.UI.WebControls.ListItem(esp.nombre, esp.idEspecialidad.ToString()));
                }
            }
        }

        protected void ddlAnio_SelectedIndexChanged(object sender, EventArgs e)
        {
            ActualizarDias();
        }

        protected void ddlMes_SelectedIndexChanged(object sender, EventArgs e)
        {
            ActualizarDias();
        }

        private void ActualizarDias()
        {
            ddlDia.Items.Clear();
            ddlDia.Items.Add(new System.Web.UI.WebControls.ListItem("Día", ""));

            int anio, mes;
            if (int.TryParse(ddlAnio.SelectedValue, out anio) && int.TryParse(ddlMes.SelectedValue, out mes))
            {
                int dias = DateTime.DaysInMonth(anio, mes);
                for (int dia = 1; dia <= dias; dia++)
                {
                    ddlDia.Items.Add(dia.ToString());
                }
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlAnio.SelectedValue) ||
                string.IsNullOrEmpty(ddlMes.SelectedValue) ||
                string.IsNullOrEmpty(ddlDia.SelectedValue))
            {
                Response.Write("<script>alert('Por favor, selecciona una fecha de nacimiento válida.');</script>");
                return;
            }

            int anio = int.Parse(ddlAnio.SelectedValue);
            int mes = int.Parse(ddlMes.SelectedValue);
            int dia = int.Parse(ddlDia.SelectedValue);

            DateTime fechaNacimiento;
            try
            {
                fechaNacimiento = new DateTime(anio, mes, dia);
            }
            catch
            {
                Response.Write("<script>alert('Fecha de nacimiento inválida.');</script>");
                return;
            }

            var nuevoMedico = new ClinicaWeb.ServiciosWS.medico();

            // DATOS PERSONALES
            nuevoMedico.codigoMedico = txtCodigoMedico.Text;
            nuevoMedico.docIdentidad = txtCodigoMedico.Text;
            nuevoMedico.nombre = txtNombre.Text;
            nuevoMedico.primerApellido = txtPrimerApellido.Text;
            nuevoMedico.segundoApellido = txtSegundoApellido.Text;
            nuevoMedico.telefono = txtTelefono.Text;
            nuevoMedico.direccion = txtDireccion.Text;
            nuevoMedico.email = txtEmail.Text;

            // ASIGNACIÓN DE FECHA
            nuevoMedico.fechaNacimiento = fechaNacimiento;

            nuevoMedico.sexo = ddlSexo.SelectedValue[0];
            nuevoMedico.foto = new byte[0]; // vacío por defecto

            // Usuario solo con username (puedes completar según tu modelo)
            // Antes de llamar a wsMedico.insertarMedico(nuevoMedico):

            nuevoMedico.usuario = new ClinicaWeb.ServiciosWS.usuario();
            nuevoMedico.usuario.username = txtCodigoMedico.Text; // o cualquier string válido
            nuevoMedico.usuario.password = "123456"; // Pon cualquier valor temporal
            nuevoMedico.usuario.activo = true;       // Por si acaso, ponlo en true
            nuevoMedico.usuario.rol = new ClinicaWeb.ServiciosWS.rol(); // Si es necesario
            nuevoMedico.usuario.rol = ClinicaWeb.ServiciosWS.rol.MEDICO; ; // Si tu sistema lo requiere




            // ESPECIALIDAD
            nuevoMedico.especialidad = new ClinicaWeb.ServiciosWS.especialidad();
            if (!string.IsNullOrEmpty(ddlEspecialidad.SelectedValue))
            {
                nuevoMedico.especialidad.idEspecialidad = int.Parse(ddlEspecialidad.SelectedValue);
            }

            // NÚMERO DE COLEGIATURA
            nuevoMedico.numeroColegiatura = txtNumeroColegiatura.Text;

            // LLAMADA AL SERVICIO
            try
            {
                wsMedico.insertarMedico(nuevoMedico);
                Response.Redirect("medicos.aspx");
            }
            catch (Exception ex)
            {
                Response.Write($"<script>alert('Error al guardar el médico: {ex.Message}');</script>");
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("medicos.aspx");
        }
    }
}
