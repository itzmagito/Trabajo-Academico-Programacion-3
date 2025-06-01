<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="reportes.aspx.cs" Inherits="ClinicaWeb.doctor.reportes" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reportes - NeoSalud</title>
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
                    <li class="activo">
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrReportes"><i class="fas fa-chart-line"></i> Reportes</asp:LinkButton>
                    </li>
                    <li>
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
                    <span class="notificaciones">
                        <i class="fas fa-bell"></i>
                        <span class="badge">2</span>
                    </span>
                    <div class="medico-info">
                        <img src="https://via.placeholder.com/40" alt="Médico">
                        <button type="button" class="btn-nombre-doctor" onclick="toggleDropdownPerfilDoctor(this)"><%: Session["NombreDoctor"] ?? "Dr. García" %> <i class="fas fa-caret-down"></i></button>
                        <div class="dropdown-content-perfil-doctor">
                            <asp:LinkButton runat="server" CssClass="dropdown-link" OnClick="IrConfiguracionCuenta">Configuración de cuenta</asp:LinkButton>
                            <asp:LinkButton runat="server" CssClass="dropdown-link" OnClick="IrCerrarSesion">Cerrar sesión</asp:LinkButton>
                        </div>
                    </div>
                </div>
            </header>

            <div class="dashboard-contenido">
                <div class="encabezado-dashboard">
                    <h1>Reportes y Estadísticas</h1>
                    <div class="acciones-reportes">
                        <div class="filtro-periodo">
                            <select>
                                <option>Última Semana</option>
                                <option selected>Último Mes</option>
                                <option>Último Trimestre</option>
                                <option>Último Año</option>
                                <option>Personalizado</option>
                            </select>
                        </div>
                        <button class="btn-exportar">
                            <i class="fas fa-download"></i>
                            Exportar Reporte
                        </button>
                    </div>
                </div>

                <!-- Resumen de Métricas -->
                <div class="grid-metricas">
                    <div class="tarjeta-metrica">
                        <div class="icono-metrica">
                            <i class="fas fa-calendar-check"></i>
                        </div>
                        <div class="info-metrica">
                            <h3>Total Citas</h3>
                            <p class="valor">156</p>
                            <p class="tendencia positiva">
                                <i class="fas fa-arrow-up"></i>
                                12% vs mes anterior
                            </p>
                        </div>
                    </div>

                    <div class="tarjeta-metrica">
                        <div class="icono-metrica">
                            <i class="fas fa-user-check"></i>
                        </div>
                        <div class="info-metrica">
                            <h3>Pacientes Atendidos</h3>
                            <p class="valor">142</p>
                            <p class="tendencia positiva">
                                <i class="fas fa-arrow-up"></i>
                                8% vs mes anterior
                            </p>
                        </div>
                    </div>
                </div>

                <!-- Gráficos y Análisis -->
                <div class="grid-reportes">
                    <!-- Gráfico de Citas -->
                    <div class="tarjeta-reporte">
                        <div class="reporte-header">
                            <h3>Citas por Día</h3>
                            <div class="filtros-reporte">
                                <button class="btn-filtro activo">Diario</button>
                                <button class="btn-filtro">Semanal</button>
                                <button class="btn-filtro">Mensual</button>
                            </div>
                        </div>
                        <div class="grafico-container">
                            <!-- Aquí iría el gráfico -->
                            <div class="placeholder-grafico">
                                <i class="fas fa-chart-line"></i>
                                <p>Gráfico de Citas</p>
                            </div>
                        </div>
                    </div>

                    <!-- Gráfico de Pacientes -->
                    <div class="tarjeta-reporte">
                        <div class="reporte-header">
                            <h3>Distribución de Pacientes</h3>
                            <div class="filtros-reporte">
                                <button class="btn-filtro activo">Por Edad</button>
                                <button class="btn-filtro">Por Género</button>
                                <button class="btn-filtro">Por Diagnóstico</button>
                            </div>
                        </div>
                        <div class="grafico-container">
                            <!-- Aquí iría el gráfico -->
                            <div class="placeholder-grafico">
                                <i class="fas fa-chart-pie"></i>
                                <p>Gráfico de Distribución</p>
                            </div>
                        </div>
                    </div>

                    <!-- Tabla de Diagnósticos -->
                    <div class="tarjeta-reporte">
                        <div class="reporte-header">
                            <h3>Diagnósticos Frecuentes</h3>
                            <button class="btn-ver-todos">Ver Todos</button>
                        </div>
                        <div class="tabla-diagnosticos">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Diagnóstico</th>
                                        <th>Pacientes</th>
                                        <th>% del Total</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>Hipertensión Arterial</td>
                                        <td>45</td>
                                        <td>32%</td>
                                    </tr>
                                    <tr>
                                        <td>Diabetes Tipo 2</td>
                                        <td>28</td>
                                        <td>20%</td>
                                    </tr>
                                    <tr>
                                        <td>Artritis</td>
                                        <td>22</td>
                                        <td>15%</td>
                                    </tr>
                                    <tr>
                                        <td>Asma</td>
                                        <td>18</td>
                                        <td>13%</td>
                                    </tr>
                                    <tr>
                                        <td>Otros</td>
                                        <td>29</td>
                                        <td>20%</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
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