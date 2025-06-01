<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="citas.aspx.cs" Inherits="ClinicaWeb.patient.citas" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mis Citas - NeoSalud</title>
    <link rel="stylesheet" href="../../styles.css">
    <link rel="stylesheet" href="../../styles/patient.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <form id="form1" runat="server">
    <div class="contenedor-paciente">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="logo-sidebar">
                <i class="fas fa-heartbeat"></i>
                <h2>NeoSalud</h2>
            </div>
            <nav class="menu-paciente">
                <ul>
                    <li>
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrInicio"><i class="fas fa-home"></i> Inicio</asp:LinkButton>
                    </li>
                    <li class="activo">
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrCitas"><i class="fas fa-calendar-check"></i> Mis Citas</asp:LinkButton>
                    </li>
                    <li>
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrHistorial"><i class="fas fa-file-medical"></i> Historial Médico</asp:LinkButton>
                    </li>
                    <li>
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrMedicos"><i class="fas fa-user-md"></i> Mis Médicos</asp:LinkButton>
                    </li>
                    <li>
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrNotificaciones"><i class="fas fa-bell"></i> Notificaciones</asp:LinkButton>
                    </li>
                </ul>
            </nav>
        </aside>

        <!-- Contenido Principal -->
        <main class="contenido-principal">
            <header class="header-paciente">
                <div class="perfil-paciente">
                    <span class="notificaciones">
                        <i class="fas fa-bell"></i>
                        <span class="badge">2</span>
                    </span>
                    <div class="paciente-info dropdown-perfil">
                        <img src="https://via.placeholder.com/40" alt="Paciente">
                        <button type="button" class="btn-nombre-paciente" onclick="toggleDropdownPerfil()"><%: Session["NombrePaciente"] %> <i class="fas fa-caret-down"></i></button>
                        <div id="dropdownPerfil" class="dropdown-content-perfil">
                            <a href="perfilPaciente.aspx">Perfil del Paciente</a>
                            <a href="logout.aspx">Cerrar Sesión</a>
                        </div>
                    </div>
                </div>
            </header>

            <div class="dashboard-contenido">
                <div class="encabezado-dashboard">
                    <h1>Mis Citas</h1>
                    <button class="btn-nueva-cita" onclick="window.location.href='agendarCita.html'">
                        <i class="fas fa-plus"></i>
                        Nueva Cita
                    </button>
                </div>

                <!-- Filtros -->
                <div class="filtros-citas">
                    <div class="busqueda-citas">
                        <i class="fas fa-search"></i>
                        <input type="text" placeholder="Buscar por médico o especialidad...">
                    </div>
                    <div class="filtros-estado">
                        <button class="btn-filtro activo">Todas</button>
                        <button class="btn-filtro">Próximas</button>
                        <button class="btn-filtro">Completadas</button>
                        <button class="btn-filtro">Canceladas</button>
                    </div>
                </div>

                <!-- Calendario de Citas -->
                <div class="calendario-citas">
                    <div class="mes-selector">
                        <button class="btn-mes"><i class="fas fa-chevron-left"></i></button>
                        <h2>Marzo 2024</h2>
                        <button class="btn-mes"><i class="fas fa-chevron-right"></i></button>
                    </div>
                    
                    <!-- Lista de Citas -->
                    <div class="lista-citas-detallada">
                        <!-- Cita Próxima -->
                        <div class="cita-detallada proxima">
                            <div class="fecha-cita-grande">
                                <span class="dia">20</span>
                                <span class="mes">Mar</span>
                                <span class="hora">10:30 AM</span>
                            </div>
                            <div class="info-cita-detallada">
                                <h3>Consulta con Dra. Ana García</h3>
                                <p class="especialidad">Cardiología</p>
                                <p class="local"><i class="fas fa-hospital"></i> Clínica Central - Consultorio 302</p>
                                <div class="estado-cita">
                                    <span class="estado confirmada">Programada</span>
                                    <div class="acciones-cita">
                                        <button class="btn-cancelar">Cancelar</button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Citas Pasadas -->
                        <div class="cita-detallada completada">
                            <div class="fecha-cita-grande">
                                <span class="dia">15</span>
                                <span class="mes">Mar</span>
                                <span class="hora">09:00 AM</span>
                            </div>
                            <div class="info-cita-detallada">
                                <h3>Control con Dr. Carlos Ruiz</h3>
                                <p class="especialidad">Traumatología</p>
                                <p class="local"><i class="fas fa-hospital"></i> Clínica Norte - Consultorio 105</p>
                                <div class="estado-cita">
                                    <span class="estado completada">Completada</span>
                                    <button class="btn-reprogramar">Ver Cita</button>
                                </div>
                            </div>
                        </div>

                        <div class="cita-detallada cancelada">
                            <div class="fecha-cita-grande">
                                <span class="dia">10</span>
                                <span class="mes">Mar</span>
                                <span class="hora">11:30 AM</span>
                            </div>
                            <div class="info-cita-detallada">
                                <h3>Consulta con Dra. María López</h3>
                                <p class="especialidad">Dermatología</p>
                                <p class="local"><i class="fas fa-hospital"></i> Clínica Sur - Consultorio 208</p>
                                <div class="estado-cita">
                                    <span class="estado cancelada">Cancelada</span>
                                    <button class="btn-reprogramar">Reagendar</button>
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

<style>
.dropdown-perfil {
    position: relative;
    display: flex;
    align-items: center;
}
.btn-nombre-paciente {
    background: none;
    border: none;
    color: #333;
    font-size: 1rem;
    cursor: pointer;
    margin-left: 8px;
    display: flex;
    align-items: center;
}
.dropdown-content-perfil {
    display: none;
    position: absolute;
    top: 100%;
    right: 0;
    background: #fff;
    min-width: 160px;
    box-shadow: 0 8px 16px rgba(0,0,0,0.2);
    z-index: 1000;
    border-radius: 6px;
    overflow: hidden;
}
.dropdown-content-perfil a {
    color: #333;
    padding: 12px 16px;
    text-decoration: none;
    display: block;
    transition: background 0.2s;
}
.dropdown-content-perfil a:hover {
    background: #f1f1f1;
}
.dropdown-perfil.active .dropdown-content-perfil {
    display: block;
}
</style>
<script>
function toggleDropdownPerfil() {
    const dropdown = document.getElementById('dropdownPerfil');
    const container = dropdown.parentElement;
    container.classList.toggle('active');
}
document.addEventListener('click', function(event) {
    const dropdown = document.getElementById('dropdownPerfil');
    if (!dropdown) return;
    const container = dropdown.parentElement;
    if (!container.contains(event.target)) {
        container.classList.remove('active');
    }
});
</script> 