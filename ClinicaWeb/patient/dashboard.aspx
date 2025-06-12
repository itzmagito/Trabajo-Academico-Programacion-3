<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="ClinicaWeb.patient.dashboard" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel de Paciente - NeoSalud</title>
    
    <!-- Estilos principales -->
    <link rel="stylesheet" href="../../styles.css">
    <link rel="stylesheet" href="../../styles/patient.css">
    
    <!-- Font Awesome -->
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
                    <li class="activo">
                        <asp:LinkButton runat="server" CssClass="link-menu" OnClick="IrInicio"><i class="fas fa-home"></i> Inicio</asp:LinkButton>
                    </li>
                    <li>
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
                            <asp:LinkButton ID="btnPerfilPaciente" runat="server" CssClass="dropdown-link" OnClick="IrPerfilPaciente">
                                <i class="fas fa-user"></i> Perfil del Paciente
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnCerrarSesion" runat="server" CssClass="dropdown-link" OnClick="CerrarSesion">
                                <i class="fas fa-sign-out-alt"></i> Cerrar Sesión
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
            </header>

            <div class="dashboard-contenido">
                <div class="encabezado-dashboard">
                    <h1>Bienvenido, Juan</h1>
                    <button class="btn-nueva-cita" onclick="window.location.href='agendarCita.html'">
                        <i class="fas fa-plus"></i>
                        Nueva Cita
                    </button>
                </div>

                <!-- Próxima Cita -->
                <section class="seccion proxima-cita">
                    <h2>Tu Próxima Cita</h2>
                    <div class="cita-detalle">
                        <div class="info-cita-principal">
                            <div class="fecha-hora">
                                <i class="fas fa-calendar"></i>
                                <span>20 de Marzo, 2024</span>
                                <i class="fas fa-clock"></i>
                                <span>10:30 AM</span>
                            </div>
                            <h3>Consulta con Dra. Ana García</h3>
                            <p class="especialidad">Cardiología</p>
                            <p class="local"><i class="fas fa-hospital"></i> Clínica Central - Consultorio 302</p>
                        </div>
                        <div class="acciones-cita">
                            <button class="btn-cancelar">Cancelar Cita</button>
                            <button class="btn-reprogramar">Reprogramar</button>
                        </div>
                    </div>
                </section>

                <!-- Secciones de Gestión -->
                <div class="secciones-gestion">
                    <!-- Historial de Citas -->
                    <section class="seccion">
                        <h2>Historial de Citas</h2>
                        <div class="lista-citas">
                            <div class="cita-item">
                                <div class="fecha-cita">
                                    <span class="dia">15</span>
                                    <span class="mes">Mar</span>
                                </div>
                                <div class="info-cita">
                                    <h4>Dr. Carlos Ruiz</h4>
                                    <p>Control Post-operatorio</p>
                                    <span class="estado completada">Completada</span>
                                </div>
                            </div>
                            <div class="cita-item">
                                <div class="fecha-cita">
                                    <span class="dia">10</span>
                                    <span class="mes">Mar</span>
                                </div>
                                <div class="info-cita">
                                    <h4>Dra. María López</h4>
                                    <p>Consulta General</p>
                                    <span class="estado completada">Completada</span>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Médicos Frecuentes -->
                    <section class="seccion">
                        <h2>Mis Médicos</h2>
                        <div class="lista-medicos">
                            <div class="medico-item">
                                <img src="https://via.placeholder.com/60" alt="Médico">
                                <div class="info-medico">
                                    <h4>Dra. Ana García</h4>
                                    <p>Cardiología</p>
                                    <button class="btn-agendar" onclick="window.location.href='agendarCita.html'">Agendar Cita</button>
                                </div>
                            </div>
                            <div class="medico-item">
                                <img src="https://via.placeholder.com/60" alt="Médico">
                                <div class="info-medico">
                                    <h4>Dr. Carlos Ruiz</h4>
                                    <p>Traumatología</p>
                                    <button class="btn-agendar" onclick="window.location.href='agendarCita.html'">Agendar Cita</button>
                                </div>
                            </div>
                        </div>
                    </section>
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
.dropdown-content-perfil a:hover {
    background: #f1f1f1;
}
.dropdown-link {
    color: #333;
    padding: 12px 16px;
    text-decoration: none;
    display: block;
    transition: background 0.2s;
    cursor: pointer;
}
.dropdown-link:hover {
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