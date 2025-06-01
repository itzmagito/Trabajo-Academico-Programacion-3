<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="perfilPaciente.aspx.cs" Inherits="ClinicaWeb.patient.perfilPaciente" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Perfil del Paciente - NeoSalud</title>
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
                    <h1>Perfil del Paciente</h1>
                </div>

                <div class="contenido-perfil">
                    <div class="perfil-grid">
                        <!-- Sección de Foto de Perfil -->
                        <div class="foto-perfil-container">
                            <div class="foto-perfil">
                                <img src="/img/R.jpeg" alt="Foto de Perfil" id="foto-perfil-preview">
                                <div class="overlay-foto">
                                    <label for="cambiar-foto" class="btn-cambiar-foto">
                                        <i class="fas fa-camera"></i>
                                        Cambiar Foto
                                    </label>
                                    <input type="file" id="cambiar-foto" accept="image/*" style="display: none;" onchange="previewImage(this)">
                                </div>
                            </div>
                        </div>

                        <!-- Formulario para editar perfil -->
                        <form class="form-perfil">
                            <div class="campo-form">
                                <label for="nombre">Nombre Completo</label>
                                <input type="text" id="nombre" name="nombre" value="Juan Pérez" required>
                            </div>

                            <div class="campo-form">
                                <label for="email">Correo Electrónico</label>
                                <input type="email" id="email" name="email" value="juanperez@email.com" required>
                            </div>

                            <div class="campo-form">
                                <label for="telefono">Teléfono</label>
                                <input type="tel" id="telefono" name="telefono" value="+34 123 456 789" required>
                            </div>

                            <div class="campo-form">
                                <label for="direccion">Dirección</label>
                                <input type="text" id="direccion" name="direccion" value="Calle Falsa 123, Ciudad, País" required>
                            </div>

                            <div class="campo-form">
                                <label for="fecha-nacimiento">Fecha de Nacimiento</label>
                                <input type="date" id="fecha-nacimiento" name="fecha-nacimiento" value="1990-05-01" required>
                            </div>

                            <button type="submit" class="btn-guardar">Guardar Cambios</button>
                        </form>
                    </div>
                </div>
            </div>
        </main>
    </div>
    <script>
        function previewImage(input) {
            if (input.files && input.files[0]) {
                const reader = new FileReader();
                reader.onload = function (e) {
                    document.getElementById('foto-perfil-preview').src = e.target.result;
                }
                reader.readAsDataURL(input.files[0]);
            }
        }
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
