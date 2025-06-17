using ClinicaWeb.ServiciosWS;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.admin
{
    public partial class AdminMaster : System.Web.UI.MasterPage
    {
        private PersonaWSClient boPersona;
        private UsuarioWSClient boUsuario;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] == null || Session["rol"] == null || Session["rol"].ToString() != "ADMINISTRADOR")
            {
                if (Session["Usuario"] == null)
                {
                    Response.Redirect("~/InicioSesion.aspx");
                    return;
                }

                string rol = Session["rol"]?.ToString();

                if (rol != "ADMINISTRADOR")
                {
                    switch (rol)
                    {
                        case "PACIENTE":
                            Response.Redirect("~/patient/dashboard.aspx");
                            break;
                        case "MEDICO":
                            Response.Redirect("~/doctor/dashboard.aspx");
                            break;
                        default:
                            Response.Redirect("~/dashboard.aspx");
                            break;
                    }
                }
            }

            // Verificar si es la primera carga de la página
            if (!IsPostBack)
            {
                // Configurar el nombre del administrador en la sesión si no existe
                if (Session["NombreAdmin"] == null)
                {
                    boUsuario = new UsuarioWSClient();
                    boPersona = new PersonaWSClient();
                    int id = boUsuario.obtenerUsuarioPorUsername(Session["Usuario"]?.ToString());
                    string nombre = boPersona.obtenerNombreXIdUser(id);
                    
                    Session["NombreAdmin"] = nombre ?? "Administrador";
                }

                // Configurar la página activa en el menú
                ConfigurarMenuActivo();
            }
        }

        /// <summary>
        /// Configura qué elemento del menú debe estar activo basado en la página actual
        /// </summary>
        private void ConfigurarMenuActivo()
        {
            try
            {
                // Obtener el nombre del archivo actual
                string currentPage = System.IO.Path.GetFileName(Request.Url.AbsolutePath);
                
                // Limpiar todas las clases activas primero
                LimpiarMenuActivo();

                // Configurar la página activa basada en el archivo actual
                switch (currentPage.ToLower())
                {
                    case "dashboard.aspx":
                        if (menuDashboard != null)
                            menuDashboard.Attributes["class"] = "menu-item active";
                        break;
                    case "usuarios.aspx":
                        if (menuUsuarios != null)
                            menuUsuarios.Attributes["class"] = "menu-item active";
                        break;
                    case "personas.aspx":
                        if (menuPersonas != null)
                            menuPersonas.Attributes["class"] = "menu-item active";
                        break;
                    case "administradores.aspx":
                        if (menuAdministradores != null)
                            menuAdministradores.Attributes["class"] = "menu-item active";
                        break;
                    case "medicos.aspx":
                        if (menuMedicos != null)
                            menuMedicos.Attributes["class"] = "menu-item active";
                        break;
                    case "especialidades.aspx":
                        if (menuEspecialidades != null)
                            menuEspecialidades.Attributes["class"] = "menu-item active";
                        break;
                    case "locales.aspx":
                        if (menuLocales != null)
                            menuLocales.Attributes["class"] = "menu-item active";
                        break;
                    case "reportes.aspx":
                        if (menuReportes != null)
                            menuReportes.Attributes["class"] = "menu-item active";
                        break;
                    case "configuracion.aspx":
                        if (menuConfiguracion != null)
                            menuConfiguracion.Attributes["class"] = "menu-item active";
                        break;
                    case "registropersona.aspx":
                        if (menuUsuarios != null)
                            menuUsuarios.Attributes["class"] = "menu-item active";
                        break;
                    case "agregar-usuario.aspx":
                        if (menuUsuarios != null)
                            menuUsuarios.Attributes["class"] = "menu-item active";
                        break;
                    case "agregar-medico.aspx":
                        if (menuMedicos != null)
                            menuMedicos.Attributes["class"] = "menu-item active";
                        break;
                    case "nueva-especialidad.aspx":
                        if (menuEspecialidades != null)
                            menuEspecialidades.Attributes["class"] = "menu-item active";
                        break;
                    case "nuevo-local.aspx":
                        if (menuLocales != null)
                            menuLocales.Attributes["class"] = "menu-item active";
                        break;
                    case "modificar-local.aspx":
                        if (menuLocales != null)
                            menuLocales.Attributes["class"] = "menu-item active";
                        break;
                    case "perfilmedico.aspx":
                        if (menuMedicos != null)
                            menuMedicos.Attributes["class"] = "menu-item active";
                        break;
                    case "admin-perfil.aspx":
                        if (menuConfiguracion != null)
                            menuConfiguracion.Attributes["class"] = "menu-item active";
                        break;
                    default:
                        // Si no coincide ninguna, marcar dashboard como activo
                        if (menuDashboard != null)
                            menuDashboard.Attributes["class"] = "menu-item active";
                        break;
                }

                // Registrar la actividad
                RegistrarActividad($"Accedió a la página: {currentPage}");
            }
            catch (Exception ex)
            {
                // Log del error pero no fallar la aplicación
                System.Diagnostics.Debug.WriteLine($"Error al configurar menú activo: {ex.Message}");
                System.Diagnostics.Debug.WriteLine($"StackTrace: {ex.StackTrace}");
                
                // Fallback: marcar dashboard como activo
                LimpiarMenuActivo();
                if (menuDashboard != null)
                    menuDashboard.Attributes["class"] = "menu-item active";
            }
        }

        /// <summary>
        /// Limpia todas las clases activas del menú
        /// </summary>
        private void LimpiarMenuActivo()
        {
            try
            {
                // Verificar que los controles existan antes de intentar acceder a ellos
                if (menuDashboard != null)
                    menuDashboard.Attributes["class"] = "menu-item";
                
                if (menuUsuarios != null)
                    menuUsuarios.Attributes["class"] = "menu-item";
                
                if (menuPersonas != null)
                    menuPersonas.Attributes["class"] = "menu-item";
                
                if (menuAdministradores != null)
                    menuAdministradores.Attributes["class"] = "menu-item";
                
                if (menuMedicos != null)
                    menuMedicos.Attributes["class"] = "menu-item";
                
                if (menuEspecialidades != null)
                    menuEspecialidades.Attributes["class"] = "menu-item";
                
                if (menuLocales != null)
                    menuLocales.Attributes["class"] = "menu-item";
                
                if (menuReportes != null)
                    menuReportes.Attributes["class"] = "menu-item";
                
                if (menuConfiguracion != null)
                    menuConfiguracion.Attributes["class"] = "menu-item";
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error al limpiar menú activo: {ex.Message}");
                System.Diagnostics.Debug.WriteLine($"StackTrace: {ex.StackTrace}");
            }
        }

        #region Navegación del Menú Principal

        protected void btnDashboard_Click(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Navegó al Dashboard");
                Response.Redirect("dashboard.aspx");
            }
            catch (Exception ex)
            {
                // Log del error
                System.Diagnostics.Debug.WriteLine($"Error en btnDashboard_Click: {ex.Message}");
                Response.Redirect("dashboard.aspx");
            }
        }

        protected void btnUsuarios_Click(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Navegó a Gestión de Usuarios");
                Response.Redirect("usuarios.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en btnUsuarios_Click: {ex.Message}");
                Response.Redirect("usuarios.aspx");
            }
        }

        protected void btnPersonas_Click(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Navegó a Gestión de Personas");
                Response.Redirect("personas.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en btnPersonas_Click: {ex.Message}");
                Response.Redirect("personas.aspx");
            }
        }

        protected void btnAdministradores_Click(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Navegó a Gestión de Administradores");
                Response.Redirect("administradores.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en btnAdministradores_Click: {ex.Message}");
                Response.Redirect("administradores.aspx");
            }
        }

        protected void btnMedicos_Click(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Navegó a Gestión de Médicos");
                Response.Redirect("medicos.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en btnMedicos_Click: {ex.Message}");
                Response.Redirect("medicos.aspx");
            }
        }

        protected void btnEspecialidades_Click(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Navegó a Gestión de Especialidades");
                Response.Redirect("especialidades.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en btnEspecialidades_Click: {ex.Message}");
                Response.Redirect("especialidades.aspx");
            }
        }

        protected void btnLocales_Click(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Navegó a Gestión de Locales");
                Response.Redirect("locales.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en btnLocales_Click: {ex.Message}");
                Response.Redirect("locales.aspx");
            }
        }

        protected void btnReportes_Click(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Navegó a Reportes");
                Response.Redirect("reportes.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en btnReportes_Click: {ex.Message}");
                Response.Redirect("reportes.aspx");
            }
        }

        protected void btnConfiguracion_Click(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Navegó a Configuración");
                Response.Redirect("configuracion.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en btnConfiguracion_Click: {ex.Message}");
                Response.Redirect("configuracion.aspx");
            }
        }

        #endregion

        #region Funciones del Perfil de Administrador

        protected void IrConfigCuenta(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Accedió a Configuración de Cuenta");
                // Redirigir a la página de configuración de cuenta del administrador
                Response.Redirect("admin-perfil.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en IrConfigCuenta: {ex.Message}");
                // Fallback a dashboard si hay error
                Response.Redirect("dashboard.aspx");
            }
        }

        protected void CerrarSesion(object sender, EventArgs e)
        {
            try
            {
                RegistrarActividad("Cerro sesión");
                // Limpiar todas las variables de sesión
                Session.Clear();
                Session.Abandon();
                
                // Invalidar la cookie de autenticación si existe
                if (Request.Cookies["ASP.NET_SessionId"] != null)
                {
                    HttpCookie cookie = new HttpCookie("ASP.NET_SessionId");
                    cookie.Expires = DateTime.Now.AddDays(-1);
                    Response.Cookies.Add(cookie);
                }

                // Redirigir a la página de inicio de sesión
                Response.Redirect("../InicioSesion.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en CerrarSesion: {ex.Message}");
                // Forzar la redirección incluso si hay error
                Response.Redirect("../InicioSesion.aspx");
            }
        }

        #endregion

        #region Funciones de Utilidad

        /// <summary>
        /// Obtiene el nombre del administrador actual
        /// </summary>
        public string GetNombreAdmin()
        {
            return Session["NombreAdmin"]?.ToString() ?? "Administrador";
        }

        /// <summary>
        /// Obtiene el ID del usuario administrador actual
        /// </summary>
        public string GetUsuarioId()
        {
            return Session["Usuario"]?.ToString() ?? "";
        }

        /// <summary>
        /// Verifica si el usuario actual es administrador
        /// </summary>
        public bool EsAdministrador()
        {
            return Session["rol"]?.ToString() == "ADMINISTRADOR";
        }

        /// <summary>
        /// Obtiene el rol del usuario actual
        /// </summary>
        public string GetRolUsuario()
        {
            return Session["rol"]?.ToString() ?? "";
        }

        /// <summary>
        /// Verifica si la sesión está activa
        /// </summary>
        public bool SesionActiva()
        {
            return Session["Usuario"] != null && Session["rol"] != null;
        }

        /// <summary>
        /// Registra una actividad del administrador (para auditoría)
        /// </summary>
        public void RegistrarActividad(string actividad)
        {
            try
            {
                string usuario = GetUsuarioId();
                string timestamp = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");
                
                // Aquí podrías implementar el logging a una base de datos
                System.Diagnostics.Debug.WriteLine($"Actividad Admin - Usuario: {usuario}, Actividad: {actividad}, Timestamp: {timestamp}");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error al registrar actividad: {ex.Message}");
            }
        }

        /// <summary>
        /// Muestra un mensaje de alerta usando SweetAlert2
        /// </summary>
        public void MostrarAlerta(string titulo, string mensaje, string tipo = "info")
        {
            string script = $@"
                Swal.fire({{
                    title: '{titulo}',
                    text: '{mensaje}',
                    icon: '{tipo}',
                    confirmButtonText: 'Aceptar'
                }});
            ";
            
            ScriptManager.RegisterStartupScript(this, GetType(), "Alerta", script, true);
        }

        /// <summary>
        /// Muestra un mensaje de confirmación
        /// </summary>
        public void MostrarConfirmacion(string titulo, string mensaje, string funcionConfirmacion)
        {
            string script = $@"
                Swal.fire({{
                    title: '{titulo}',
                    text: '{mensaje}',
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Sí, continuar',
                    cancelButtonText: 'Cancelar'
                }}).then((result) => {{
                    if (result.isConfirmed) {{
                        {funcionConfirmacion}
                    }}
                }});
            ";
            
            ScriptManager.RegisterStartupScript(this, GetType(), "Confirmacion", script, true);
        }

        #endregion

        #region Funciones de Navegación Adicional

        /// <summary>
        /// Redirige a la página de registro de persona
        /// </summary>
        public void IrRegistroPersona()
        {
            try
            {
                RegistrarActividad("Navegó a Registro de Persona");
                Response.Redirect("RegistroPersona.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en IrRegistroPersona: {ex.Message}");
                Response.Redirect("RegistroPersona.aspx");
            }
        }

        /// <summary>
        /// Redirige a la página de agregar usuario
        /// </summary>
        public void IrAgregarUsuario()
        {
            try
            {
                RegistrarActividad("Navegó a Agregar Usuario");
                Response.Redirect("agregar-usuario.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en IrAgregarUsuario: {ex.Message}");
                Response.Redirect("agregar-usuario.aspx");
            }
        }

        /// <summary>
        /// Redirige a la página de agregar médico
        /// </summary>
        public void IrAgregarMedico()
        {
            try
            {
                RegistrarActividad("Navegó a Agregar Médico");
                Response.Redirect("agregar-medico.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en IrAgregarMedico: {ex.Message}");
                Response.Redirect("agregar-medico.aspx");
            }
        }

        /// <summary>
        /// Redirige a la página de nueva especialidad
        /// </summary>
        public void IrNuevaEspecialidad()
        {
            try
            {
                RegistrarActividad("Navegó a Nueva Especialidad");
                Response.Redirect("nueva-especialidad.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en IrNuevaEspecialidad: {ex.Message}");
                Response.Redirect("nueva-especialidad.aspx");
            }
        }

        /// <summary>
        /// Redirige a la página de nuevo local
        /// </summary>
        public void IrNuevoLocal()
        {
            try
            {
                RegistrarActividad("Navegó a Nuevo Local");
                Response.Redirect("nuevo-local.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error en IrNuevoLocal: {ex.Message}");
                Response.Redirect("nuevo-local.aspx");
            }
        }

        #endregion
    }
}