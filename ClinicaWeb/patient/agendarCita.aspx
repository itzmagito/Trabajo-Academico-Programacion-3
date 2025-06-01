<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="agendarCita.aspx.cs" Inherits="ClinicaWeb.patient.agendarCita" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agendar Cita - NeoSalud</title>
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
                            <a href="perfilPaciente.aspx">Perfil del Paciente</a>
                            <a href="logout.aspx">Cerrar Sesión</a>
                        </div>
                    </div>
                </div>
            </header>

            <div class="dashboard-contenido">
                <div class="encabezado-dashboard">
                    <h1>Agendar Cita</h1>
                </div>

                <!-- Formulario para Agendar Cita -->
                <div class="form-agendar-cita">
                    <form class="form-cita">
                        <div class="campo-form">
                            <label for="medico">Seleccionar Médico</label>
                            <select id="medico" name="medico">
                                <option value="ana-garcia">Dra. Ana García - Cardiología</option>
                                <option value="carlos-ruiz">Dr. Carlos Ruiz - Traumatología</option>
                                <option value="maria-lopez">Dra. María López - Dermatología</option>
                            </select>
                        </div>

                        <div class="campo-form">
                            <label for="especialidad">Especialidad</label>
                            <select id="especialidad" name="especialidad">
                                <option value="cardiologia">Cardiología</option>
                                <option value="traumatologia">Traumatología</option>
                                <option value="dermatologia">Dermatología</option>
                            </select>
                        </div>

                        <div class="campo-form">
                            <label for="fecha">Fecha de la Cita</label>
                            <input type="date" id="fecha" name="fecha" required>
                        </div>

                        <div class="campo-form">
                            <label for="hora">Hora de la Cita</label>
                            <input type="time" id="hora" name="hora" required>
                        </div>

                        <div class="campo-form">
                            <label for="descripcion">Descripción</label>
                            <textarea id="descripcion" name="descripcion" rows="4" placeholder="Describe tu motivo de la consulta (opcional)"></textarea>
                        </div>

                        <div class="campo-form">
                            <button type="submit" class="btn-agendar">Agendar Cita</button>
                        </div>
                    </form>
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
    document.addEventListener('click', function (event) {
        const dropdown = document.getElementById('dropdownPerfil');
        if (!dropdown) return;
        const container = dropdown.parentElement;
        if (!container.contains(event.target)) {
            container.classList.remove('active');
        }
    });
</script>

