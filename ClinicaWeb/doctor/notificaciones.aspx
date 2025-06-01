<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="notificaciones.aspx.cs" Inherits="ClinicaWeb.doctor.notificaciones" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notificaciones - NeoSalud</title>
    <link rel="stylesheet" href="../../styles.css">
    <link rel="stylesheet" href="../../styles/doctor.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <form id="form1" runat="server">
    <div class="contenedor-medico">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="logo-sidebar">
                <i class="fas fa-heartbeat"></i>
                <h2>NeoSalud</h2>
            </div>
            <nav class="menu-medico">
                <ul>
                    <li>
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrDashboard"><i class="fas fa-home"></i> Dashboard</asp:LinkButton>
                    </li>
                    <li>
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrAgenda"><i class="fas fa-calendar-alt"></i> Agenda</asp:LinkButton>
                    </li>
                    <li>
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrPacientes"><i class="fas fa-users"></i> Pacientes</asp:LinkButton>
                    </li>
                    <li>
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrHorarios"><i class="fas fa-clock"></i> Horarios</asp:LinkButton>
                    </li>
                    <li>
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrReportes"><i class="fas fa-chart-line"></i> Reportes</asp:LinkButton>
                    </li>
                    <li class="activo">
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrNotificaciones"><i class="fas fa-bell"></i> Notificaciones</asp:LinkButton>
                    </li>
                </ul>
            </nav>
        </aside>

        <!-- Contenido Principal -->
        <main class="contenido-principal">
            <header class="header-medico">
                <div class="buscador">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Buscar paciente...">
                </div>
                <div class="perfil-medico dropdown-perfil-doctor">
                    <img src="https://via.placeholder.com/40" alt="Médico">
                    <button type="button" class="btn-nombre-doctor" onclick="toggleDropdownPerfilDoctor(this)"><%: Session["NombreDoctor"] ?? "Dr. García" %> <i class="fas fa-caret-down"></i></button>
                    <div class="dropdown-content-perfil-doctor">
                        <asp:LinkButton runat="server" CssClass="dropdown-link" OnClick="IrConfiguracionCuenta">Configuración de cuenta</asp:LinkButton>
                        <asp:LinkButton runat="server" CssClass="dropdown-link" OnClick="IrCerrarSesion">Cerrar sesión</asp:LinkButton>
                    </div>
                </div>
            </header>

            <div class="dashboard-contenido">
                <div class="encabezado-dashboard">
                    <h1>Notificaciones</h1>
                    <div class="acciones-notificaciones">
                        <button class="btn-marcar-todas">
                            <i class="fas fa-check-double"></i>
                            Marcar Todas como Leídas
                        </button>
                        <button class="btn-limpiar">
                            <i class="fas fa-trash"></i>
                            Limpiar Notificaciones
                        </button>
                    </div>
                </div>

                <!-- Filtros de Notificaciones -->
                <div class="filtros-notificaciones">
                    <div class="buscador-notificaciones">
                        <input type="text" placeholder="Buscar en notificaciones...">
                        <i class="fas fa-search"></i>
                    </div>
                    <div class="categorias-notificaciones">
                        <button class="btn-categoria activo">Todas</button>
                        <button class="btn-categoria">Citas</button>
                        <button class="btn-categoria">Pacientes</button>
                        <button class="btn-categoria">Sistema</button>
                    </div>
                </div>

                <!-- Lista de Notificaciones -->
                <div class="lista-notificaciones">
                    <!-- Notificaciones No Leídas -->
                    <div class="notificacion no-leida">
                        <div class="icono-notificacion">
                            <i class="fas fa-calendar-plus"></i>
                        </div>
                        <div class="contenido-notificacion">
                            <div class="encabezado-notificacion">
                                <h3>Nueva Cita Programada</h3>
                                <span class="tiempo">Hace 5 minutos</span>
                            </div>
                            <p>María Rodríguez ha programado una cita para mañana a las 10:00 AM</p>
                            <div class="acciones-notificacion">
                                <button class="btn-accion">
                                    <i class="fas fa-eye"></i>
                                    Ver Detalles
                                </button>
                                <button class="btn-accion">
                                    <i class="fas fa-check"></i>
                                    Marcar como Leída
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="notificacion no-leida">
                        <div class="icono-notificacion">
                            <i class="fas fa-exclamation-circle"></i>
                        </div>
                        <div class="contenido-notificacion">
                            <div class="encabezado-notificacion">
                                <h3>Recordatorio de Cita</h3>
                                <span class="tiempo">Hace 15 minutos</span>
                            </div>
                            <p>Tienes una cita con Juan Pérez en 30 minutos</p>
                            <div class="acciones-notificacion">
                                <button class="btn-accion">
                                    <i class="fas fa-eye"></i>
                                    Ver Detalles
                                </button>
                                <button class="btn-accion">
                                    <i class="fas fa-check"></i>
                                    Marcar como Leída
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="notificacion leida">
                        <div class="icono-notificacion">
                            <i class="fas fa-calendar-times"></i>
                        </div>
                        <div class="contenido-notificacion">
                            <div class="encabezado-notificacion">
                                <h3>Cita Cancelada</h3>
                                <span class="tiempo">Hace 3 horas</span>
                            </div>
                            <p>Laura Sánchez ha cancelado su cita programada para mañana</p>
                            <div class="acciones-notificacion">
                                <button class="btn-accion">
                                    <i class="fas fa-eye"></i>
                                    Ver Detalles
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="notificacion leida">
                        <div class="icono-notificacion">
                            <i class="fas fa-cog"></i>
                        </div>
                        <div class="contenido-notificacion">
                            <div class="encabezado-notificacion">
                                <h3>Actualización del Sistema</h3>
                                <span class="tiempo">Hace 1 día</span>
                            </div>
                            <p>Se han implementado nuevas funcionalidades en el sistema</p>
                            <div class="acciones-notificacion">
                                <button class="btn-accion">
                                    <i class="fas fa-eye"></i>
                                    Ver Cambios
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Paginación -->
                <div class="paginacion">
                    <button class="btn-pagina">
                        <i class="fas fa-chevron-left"></i>
                    </button>
                    <button class="btn-pagina activo">1</button>
                    <button class="btn-pagina">2</button>
                    <button class="btn-pagina">3</button>
                    <button class="btn-pagina">
                        <i class="fas fa-chevron-right"></i>
                    </button>
                </div>
            </div>
        </main>
    </div>
    <script>
    function toggleDropdownPerfilDoctor(btn) {
        const container = btn.parentElement;
        container.classList.toggle('active');
    }
    document.addEventListener('click', function(event) {
        document.querySelectorAll('.dropdown-perfil-doctor.active').forEach(function(container) {
            if (!container.contains(event.target)) {
                container.classList.remove('active');
            }
        });
    });
    </script>
    </form>
</body>
</html> 