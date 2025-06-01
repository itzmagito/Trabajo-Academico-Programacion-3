<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="agenda.aspx.cs" Inherits="ClinicaWeb.doctor.agenda" %>


<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agenda - NeoSalud</title>
    <link rel="stylesheet" href="../../styles.css">
    <link rel="stylesheet" href="../../styles/doctor.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
    .dropdown-perfil-doctor {
        position: relative;
        display: flex;
        align-items: center;
    }
    .btn-nombre-doctor {
        background: none;
        border: none;
        color: var(--color-texto);
        font-size: 1rem;
        cursor: pointer;
        margin-left: 8px;
        display: flex;
        align-items: center;
        font-weight: 500;
        padding: 0;
    }
    .dropdown-content-perfil-doctor {
        display: none;
        position: absolute;
        top: 110%;
        right: 0;
        background: #fff;
        min-width: 180px;
        box-shadow: 0 8px 24px rgba(44,62,80,0.15);
        z-index: 2000;
        border-radius: 8px;
        overflow: hidden;
        border: 1px solid var(--color-borde);
        animation: fadeInPerfil 0.2s;
    }
    @keyframes fadeInPerfil {
        from { opacity: 0; transform: translateY(-10px); }
        to { opacity: 1; transform: translateY(0); }
    }
    .dropdown-content-perfil-doctor .dropdown-link {
        color: var(--color-texto);
        padding: 14px 20px;
        text-decoration: none;
        display: block;
        font-size: 1rem;
        transition: background 0.2s, color 0.2s;
        border-bottom: 1px solid var(--color-borde);
        cursor: pointer;
        outline: none;
    }
    .dropdown-content-perfil-doctor .dropdown-link:last-child {
        border-bottom: none;
    }
    .dropdown-content-perfil-doctor .dropdown-link:hover,
    .dropdown-content-perfil-doctor .dropdown-link:focus {
        background: var(--color-fondo-claro);
        color: var(--color-principal);
        outline: none;
    }
    .dropdown-content-perfil-doctor .dropdown-link:active {
        background: var(--color-principal);
        color: #fff;
    }
    .dropdown-perfil-doctor.active .dropdown-content-perfil-doctor {
        display: block;
    }
    @media (max-width: 600px) {
        .dropdown-content-perfil-doctor {
            min-width: 140px;
            right: 0;
            left: auto;
        }
        .dropdown-content-perfil-doctor .dropdown-link {
            font-size: 0.95rem;
            padding: 12px 14px;
        }
    }
    </style>
    <script>
    function toggleDropdownPerfilDoctor() {
        const dropdown = document.getElementById('dropdownPerfilDoctor');
        const container = dropdown.parentElement;
        container.classList.toggle('active');
    }
    document.addEventListener('click', function(event) {
        const dropdown = document.getElementById('dropdownPerfilDoctor');
        if (!dropdown) return;
        const container = dropdown.parentElement;
        if (!container.contains(event.target)) {
            container.classList.remove('active');
        }
    });
    </script>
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
                    <li class="activo">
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
                    <img src="https://via.placeholder.com/40" alt="Médico">
                    <button type="button" class="btn-nombre-doctor" onclick="toggleDropdownPerfilDoctor()"><%: Session["NombreDoctor"] ?? "Dr. García" %> <i class="fas fa-caret-down"></i></button>
                    <div id="dropdownPerfilDoctor" class="dropdown-content-perfil-doctor">
                        <a class="dropdown-link" href="configuracionCuenta.aspx">Configuración de cuenta</a>
                        <a class="dropdown-link" href="../../logout.aspx">Cerrar sesión</a>
                    </div>
                </div>
            </header>

            <div class="dashboard-contenido">
                <div class="encabezado-dashboard">
                    <h1>Mi Agenda</h1>
                    <div class="acciones-agenda">
                        <button class="btn-nueva-cita">
                            <i class="fas fa-plus"></i>
                            Nueva Cita
                        </button>
                        <button class="btn-exportar">
                            <i class="fas fa-download"></i>
                            Exportar Agenda
                        </button>
                    </div>
                </div>

                <!-- Filtros -->
                <div class="filtros-agenda">
                    <div class="busqueda-agenda">
                        <i class="fas fa-search"></i>
                        <input type="text" placeholder="Buscar por paciente o motivo...">
                    </div>
                    <div class="filtros-estado">
                        <button class="btn-filtro activo">Todas</button>
                        <button class="btn-filtro">Confirmadas</button>
                        <button class="btn-filtro">En Espera</button>
                        <button class="btn-filtro">Completadas</button>
                    </div>
                </div>

                <!-- Vista de Agenda -->
                <div class="vista-agenda">
                    <!-- Selector de Mes -->
                    <div class="mes-selector">
                        <button class="btn-mes"><i class="fas fa-chevron-left"></i></button>
                        <h2>Marzo 2024</h2>
                        <button class="btn-mes"><i class="fas fa-chevron-right"></i></button>
                    </div>

                    <!-- Calendario y Lista de Citas -->
                    <div class="grid-agenda">
                        <!-- Calendario -->
                        <div class="calendario">
                            <div class="dias-semana">
                                <span>Lun</span>
                                <span>Mar</span>
                                <span>Mié</span>
                                <span>Jue</span>
                                <span>Vie</span>
                                <span>Sáb</span>
                                <span>Dom</span>
                            </div>
                            <div class="dias-mes">
                                <!-- Días del mes -->
                                <div class="dia-mes inactivo">26</div>
                                <div class="dia-mes inactivo">27</div>
                                <div class="dia-mes inactivo">28</div>
                                <div class="dia-mes">1</div>
                                <div class="dia-mes">2</div>
                                <div class="dia-mes">3</div>
                                <div class="dia-mes">4</div>
                                <!-- ... más días ... -->
                                <div class="dia-mes activo">18</div>
                                <div class="dia-mes">19</div>
                                <div class="dia-mes">20</div>
                                <!-- ... resto de días ... -->
                            </div>
                        </div>

                        <!-- Lista de Citas del Día -->
                        <div class="lista-citas-dia">
                            <h3>Citas del 18 de Marzo</h3>
                            <div class="citas-horario">
                                <div class="cita-item">
                                    <div class="hora-cita">09:00</div>
                                    <div class="info-cita">
                                        <div class="paciente-cita">
                                            <img src="https://via.placeholder.com/40" alt="Paciente">
                                            <div>
                                                <h4>Juan Pérez</h4>
                                                <p>Consulta General</p>
                                            </div>
                                        </div>
                                        <div class="estado-cita">
                                            <span class="estado atendido">Atendido</span>
                                            <div class="acciones-cita">
                                                <button class="btn-ver-historial">Ver Historial</button>
                                                <button class="btn-notas">Agregar Notas</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="cita-item">
                                    <div class="hora-cita">10:30</div>
                                    <div class="info-cita">
                                        <div class="paciente-cita">
                                            <img src="https://via.placeholder.com/40" alt="Paciente">
                                            <div>
                                                <h4>María López</h4>
                                                <p>Control Post-operatorio</p>
                                            </div>
                                        </div>
                                        <div class="estado-cita">
                                            <span class="estado en-espera">En Espera</span>
                                            <div class="acciones-cita">
                                                <button class="btn-atender">Atender</button>
                                                <button class="btn-cancelar">Cancelar</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="cita-item">
                                    <div class="hora-cita">11:00</div>
                                    <div class="info-cita">
                                        <div class="paciente-cita">
                                            <img src="https://via.placeholder.com/40" alt="Paciente">
                                            <div>
                                                <h4>Carlos Ruiz</h4>
                                                <p>Revisión de Resultados</p>
                                            </div>
                                        </div>
                                        <div class="estado-cita">
                                            <span class="estado pendiente">Pendiente</span>
                                            <div class="acciones-cita">
                                                <button class="btn-confirmar">Confirmar</button>
                                                <button class="btn-cancelar">Cancelar</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
    </form>
</body>
</html> 