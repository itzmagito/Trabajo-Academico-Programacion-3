using ClinicaWeb.ServiciosWS;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebGrease.Activities;

namespace ClinicaWeb.admin
{
    public partial class RegistroPersona : System.Web.UI.Page
    {
        private PersonaWSClient boPersona;
        private PacienteWSClient boPaciente;
        private MedicoWSClient boMedico;
        private AdministradorWSClient boAdministrador;
        private EspecialidadWSClient boEspecialidad;
        private medico medico;
        private administrador admin;
        private paciente paciente;
        private CiudadWSClient boCiudad;
        private DepartamentoWSClient boDepartamento;
        private object lblError;

        //private TipoDeSangre
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarDepartamentos();
                CargarEspecialidades();
                MostrarPanelSegunRol();
            }
        }

        

        protected void ddlDepartamento_SelectedIndexChanged(object sender, EventArgs e)
        {
            
            if (ddlDepartamento.SelectedValue != "")
            {
                CargarCiudades(Convert.ToInt32(ddlDepartamento.SelectedValue));
            }
            else
            {
                ddlCiudad.Items.Clear();
                ddlCiudad.Items.Insert(0, new ListItem("Seleccione ciudad", ""));
            }
            
        }

        private void MostrarPanelSegunRol()
        {

            string rol = Session["rolSeleccionado"].ToString();
            

            switch (rol)
            {
                case "PACIENTE":
                    pnlPaciente.Visible = true;
                    break;
                case "MEDICO":
                    pnlMedico.Visible = true;
                    break;
                case "ADMINISTRADOR":
                    pnlAdministrador.Visible = true;
                    break;
            }
        }

        private byte[] ConvertirImagenABytes()
        {
            /*
            if (fileFoto.HasFile)
            {
                try
                {
                    using (Stream fs = fileFoto.PostedFile.InputStream)
                    {
                        using (BinaryReader br = new BinaryReader(fs))
                        {
                            return br.ReadBytes((Int32)fs.Length);
                        }
                    }
                }
                catch (Exception ex)
                {
                    MostrarMensaje("Error al procesar la imagen: " + ex.Message, false);
                }
            }
            */
            return null;
            
        }
        private void CargarEspecialidades()
        {
            boEspecialidad = new EspecialidadWSClient();
            var especialidades = boEspecialidad.listarEspecialidad();

            ddlEspecialidad.Items.Clear();
            ddlEspecialidad.Items.Add(new ListItem("Seleccione especialidad", ""));

            foreach (var esp in especialidades)
            {
                ddlEspecialidad.Items.Add(new ListItem(esp.nombre, esp.idEspecialidad.ToString()));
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

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            boPersona= new PersonaWSClient();
            
            
            try
            {
                if (!ValidarFormulario())
                {
                    return;
                }

                string rol = Session["rolSeleccionado"].ToString();
                byte[] foto = ConvertirImagenABytes();
                    
                            // Insertar Persona
                           // int idPersona = InsertarPersona(conn, transaction, foto);

                            // Insertar según el rol
                            switch (rol)
                            {
                                case "PACIENTE":
                                    boPaciente =new PacienteWSClient();
                                    InsertarPaciente();
                                    //boPaciente.insertarPaciente();
                                    break;
                                case "MEDICO":
                                    boMedico=new MedicoWSClient();
                                    InsertarMedico();
                                    
                                    break;
                                case "ADMINISTRADOR":
                                    boAdministrador=new AdministradorWSClient();
                                    //boAdministrador.insertarAdministrador();
                                    InsertarAdministrador();
                                    break;
                            }
                Response.Redirect("~/admin/usuarios.aspx");





            }
            catch (Exception ex)
            {
                MostrarMensaje("Error al guardar: " + ex.Message, false);
            }
            
        }

        private bool ValidarFormulario()
        {
            
            if (string.IsNullOrEmpty(txtDocIdentidad.Text))
            {
                MostrarMensaje("El documento de identidad es requerido", false);
                return false;
            }

            if (string.IsNullOrEmpty(txtNombre.Text))
            {
                MostrarMensaje("El nombre es requerido", false);
                return false;
            }

            if (string.IsNullOrEmpty(txtPrimerApellido.Text))
            {
                MostrarMensaje("El primer apellido es requerido", false);
                return false;
            }

            if (string.IsNullOrEmpty(txtEmail.Text))
            {
                MostrarMensaje("El email es requerido", false);
                return false;
            }

            if (string.IsNullOrEmpty(txtFechaNacimiento.Text))
            {
                MostrarMensaje("La fecha de nacimiento es requerida", false);
                return false;
            }

            if (ddlSexo.SelectedValue == "")
            {
                MostrarMensaje("El sexo es requerido", false);
                return false;
            }

            if (ddlDepartamento.SelectedValue == "")
            {
                MostrarMensaje("El departamento es requerido", false);
                return false;
            }

            if (ddlCiudad.SelectedValue == "")
            {
                MostrarMensaje("La ciudad es requerida", false);
                return false;
            }

            string rol = Session["rolSeleccionado"].ToString();
            switch (rol)
            {
                case "PACIENTE":
                    /*if (ddlTipoSangre.SelectedValue == "")
                    {
                        MostrarMensaje("El tipo de sangre es requerido", false);
                        return false;
                    }*/
                    if (string.IsNullOrEmpty(txtPeso.Text))
                    {
                        MostrarMensaje("El peso es requerido", false);
                        return false;
                    }
                    if (string.IsNullOrEmpty(txtAltura.Text))
                    {
                        MostrarMensaje("La altura es requerida", false);
                        return false;
                    }
                    break;
                case "MEDICO":
                    if (string.IsNullOrEmpty(txtNumeroColegiatura.Text))
                    {
                        MostrarMensaje("El número de colegiatura es requerido", false);
                        return false;
                    }
                    if (ddlEspecialidad.SelectedValue == "")
                    {
                        MostrarMensaje("La especialidad es requerida", false);
                        return false;
                    }
                    break;
            }

            return true;
            
        }

        private int InsertarPersona(SqlConnection conn, SqlTransaction transaction, byte[] foto)
        {
            /*
            using (SqlCommand cmd = new SqlCommand(@"
                INSERT INTO Persona (DocIdentidad, Nombre, PrimerApellido, SegundoApellido, 
                                   Telefono, Direccion, Email, FechaNacimiento, Sexo, 
                                   Foto, IdCiudad, Activo)
                VALUES (@DocIdentidad, @Nombre, @PrimerApellido, @SegundoApellido,
                        @Telefono, @Direccion, @Email, @FechaNacimiento, @Sexo,
                        @Foto, @IdCiudad, 1);
                SELECT SCOPE_IDENTITY();", conn, transaction))
            {
                cmd.Parameters.AddWithValue("@DocIdentidad", txtDocIdentidad.Text);
                cmd.Parameters.AddWithValue("@Nombre", txtNombre.Text);
                cmd.Parameters.AddWithValue("@PrimerApellido", txtPrimerApellido.Text);
                cmd.Parameters.AddWithValue("@SegundoApellido", txtSegundoApellido.Text ?? (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@Telefono", txtTelefono.Text);
                cmd.Parameters.AddWithValue("@Direccion", txtDireccion.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@FechaNacimiento", Convert.ToDateTime(txtFechaNacimiento.Text));
                cmd.Parameters.AddWithValue("@Sexo", ddlSexo.SelectedValue);
                cmd.Parameters.AddWithValue("@Foto", foto ?? (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@IdCiudad", Convert.ToInt32(ddlCiudad.SelectedValue));

                return Convert.ToInt32(cmd.ExecuteScalar());
            }*/
            return 0;
        }

        private void InsertarPaciente()
        {
            paciente = new paciente();
            paciente.docIdentidad = txtDocIdentidad.Text;
            paciente.nombre= txtNombre.Text;
            paciente.primerApellido=txtPrimerApellido.Text;
            paciente.segundoApellido= txtSegundoApellido.Text;
            paciente.telefono= txtTelefono.Text;
            paciente.direccion= txtDireccion.Text;
            paciente.email= txtEmail.Text;
            paciente.fechaNacimiento = new DateTime(1990, 5, 20);
            paciente.fechaNacimientoSpecified = true;
            /*string fechaTexto = txtFechaNacimiento.Text;

            DateTime fechaNacimiento;
            if (DateTime.TryParse(fechaTexto, out fechaNacimiento))
            {
                paciente.fechaNacimiento = fechaNacimiento;
            }
            else
            {
                Response.Write("La fecha ingresada no es válida.");
            }*/
            paciente.sexo= ddlSexo.SelectedValue[0];
            paciente.activo = true;
            byte[] fotoBytes = new byte[0];
            paciente.foto = fotoBytes;

            if (fileFoto.HasFile)
            {
                using (var binaryReader = new BinaryReader(fileFoto.PostedFile.InputStream))
                {
                    fotoBytes = binaryReader.ReadBytes(fileFoto.PostedFile.ContentLength);
                }
            }
            else
            {
                // No se subió archivo
            }
            
            paciente.departamento = new departamento();
            paciente.departamento.id = int.Parse(ddlDepartamento.Text);
            paciente.ciudad = new ciudad();
            paciente.ciudad.id = int.Parse(ddlCiudad.Text);

            paciente.usuario = new usuario();
            paciente.usuario.idUsuario = Convert.ToInt32(Session["idUsario"]);
            paciente.peso =Convert.ToDouble( txtPeso.Text);
            paciente.altura = Convert.ToDouble(txtAltura.Text);
            paciente.tipoSangreID = 1;

            boPaciente = new PacienteWSClient();
            boPaciente.insertarPaciente(paciente);

        }

        private void InsertarMedico()
        {
            medico = new medico();
            medico.docIdentidad = txtDocIdentidad.Text;
            medico.nombre = txtNombre.Text;
            medico.primerApellido = txtPrimerApellido.Text;
            medico.segundoApellido = txtSegundoApellido.Text;
            medico.telefono = txtTelefono.Text;
            medico.direccion = txtDireccion.Text;
            medico.email = txtEmail.Text;
            medico.fechaNacimiento = new DateTime(1990, 5, 20);
            medico.fechaNacimientoSpecified = true;
            medico.sexo = ddlSexo.SelectedValue[0];
            medico.activo = true;
            byte[] fotoBytes = new byte[0];
            medico.foto = fotoBytes;

            if (fileFoto.HasFile)
            {
                using (var binaryReader = new BinaryReader(fileFoto.PostedFile.InputStream))
                {
                    fotoBytes = binaryReader.ReadBytes(fileFoto.PostedFile.ContentLength);
                }
            }

            medico.departamento = new departamento();
            medico.departamento.id = int.Parse(ddlDepartamento.Text);
            medico.ciudad = new ciudad();
            medico.ciudad.id = int.Parse(ddlCiudad.Text);

            medico.usuario = new usuario();
            medico.usuario.idUsuario = Convert.ToInt32(Session["idUsario"]);
            medico.numeroColegiatura = txtNumeroColegiatura.Text;
            medico.especialidad = new especialidad();
            medico.especialidad.idEspecialidad = int.Parse(ddlEspecialidad.SelectedValue);

            boMedico = new MedicoWSClient();
            boMedico.insertarMedico(medico);
        }

        private void InsertarAdministrador()
        {
            admin = new administrador();
            admin.docIdentidad = txtDocIdentidad.Text;
            admin.nombre = txtNombre.Text;
            admin.primerApellido = txtPrimerApellido.Text;
            admin.segundoApellido = txtSegundoApellido.Text;
            admin.telefono = txtTelefono.Text;
            admin.direccion = txtDireccion.Text;
            admin.email = txtEmail.Text;
            admin.fechaNacimiento = new DateTime(1990, 5, 20);
            admin.fechaNacimientoSpecified = true;
            admin.sexo = ddlSexo.SelectedValue[0];
            admin.activo = true;
            byte[] fotoBytes = new byte[0]; 
            admin.foto= fotoBytes;
            if (fileFoto.HasFile)
            {
                using (var binaryReader = new BinaryReader(fileFoto.PostedFile.InputStream))
                {
                    fotoBytes = binaryReader.ReadBytes(fileFoto.PostedFile.ContentLength);
                }
            }
            else
            {
                // No se subió archivo
            }

            admin.departamento = new departamento();
            admin.departamento.id = int.Parse(ddlDepartamento.Text);
            admin.ciudad = new ciudad();
            admin.ciudad.id = int.Parse(ddlCiudad.Text);

            admin.usuario = new usuario();
            admin.usuario.idUsuario = Convert.ToInt32(Session["idUsario"]);
            boAdministrador.insertarAdministrador(admin);
        }

        private void LimpiarFormulario()
        { 
            /*
            txtDocIdentidad.Text = "";
            txtNombre.Text = "";
            txtPrimerApellido.Text = "";
            txtSegundoApellido.Text = "";
            txtTelefono.Text = "";
            txtDireccion.Text = "";
            txtEmail.Text = "";
            txtFechaNacimiento.Text = "";
            ddlSexo.SelectedIndex = 0;
            ddlDepartamento.SelectedIndex = 0;
            ddlCiudad.Items.Clear();
            ddlCiudad.Items.Insert(0, new ListItem("Seleccione ciudad", ""));
            fileFoto.Dispose();

            if (pnlPaciente.Visible)
            {
                ddlTipoSangre.SelectedIndex = 0;
                txtPeso.Text = "";
                txtAltura.Text = "";
            }
            else if (pnlMedico.Visible)
            {
                txtNumeroColegiatura.Text = "";
            }*/
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/admin/usuarios.aspx");
        }

        private void MostrarMensaje(string mensaje, bool esExito)
        {
            /*
            lblMensaje.Text = mensaje;
            lblMensaje.CssClass = "mensaje-resultado " + (esExito ? "success" : "error");*/
        }
    }
}