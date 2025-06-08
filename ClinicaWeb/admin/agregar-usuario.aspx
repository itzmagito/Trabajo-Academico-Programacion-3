<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="agregar-usuario.aspx.cs" Inherits="ClinicaWeb.admin.agregar_usuario" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agregar Usuario - NeoSalud</title>
    <link rel="stylesheet" href="../../styles.css">
    <link rel="stylesheet" href="../../styles/admin.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <form id="form1" runat="server">
        <div class="contenedor-admin">
            <!-- Sidebar -->
            <aside class="sidebar">
                <div class="logo-sidebar">
                    <i class="fas fa-heartbeat"></i>
                    <h2>NeoSalud</h2>
                </div>
                <nav class="menu-admin">
                    <ul>
                        <li>
                            <asp:LinkButton runat="server" ID="btnDashboard" OnClick="btnDashboard_Click"><i class="fas fa-home"></i> Dashboard</asp:LinkButton>
                        </li>
                        <li class="activo">
                            <asp:LinkButton runat="server" ID="btnUsuarios" OnClick="btnUsuarios_Click"><i class="fas fa-users"></i> Usuarios</asp:LinkButton>
                        </li>
                        <li>
                            <asp:LinkButton runat="server" ID="btnMedicos" OnClick="btnMedicos_Click"><i class="fas fa-user-md"></i> Médicos</asp:LinkButton>
                        </li>
                        <li>
                            <asp:LinkButton runat="server" ID="btnEspecialidades" OnClick="btnEspecialidades_Click"><i class="fas fa-stethoscope"></i> Especialidades</asp:LinkButton>
                        </li>
                        <li>
                            <asp:LinkButton runat="server" ID="btnLocales" OnClick="btnLocales_Click"><i class="fas fa-hospital"></i> Locales</asp:LinkButton>
                        </li>
                        <li>
                            <asp:LinkButton runat="server" ID="btnReportes" OnClick="btnReportes_Click"><i class="fas fa-chart-bar"></i> Reportes</asp:LinkButton>
                        </li>
                        <li>
                            <asp:LinkButton runat="server" ID="btnConfiguracion" OnClick="btnConfiguracion_Click"><i class="fas fa-cog"></i> Configuración</asp:LinkButton>
                        </li>
                    </ul>
                </nav>
            </aside>

            <!-- Contenido Principal -->
            <main class="contenido-principal">
                <header class="header-admin">
                    <div class="buscador">
                        <i class="fas fa-search"></i>
                        <input type="text" placeholder="Buscar usuario...">
                    </div>
                    <div class="perfil-admin">
                        <span class="notificaciones">
                            <i class="fas fa-bell"></i>
                            <span class="badge">3</span>
                        </span>
                        <div class="admin-info">
                            <img src="https://via.placeholder.com/40" alt="Admin">
                            <span><%: Session["NombreAdmin"] ?? "Admin" %></span>
                        </div>
                    </div>
                </header>

                <div class="encabezado-dashboard">
                    <h1>Agregar Nuevo Usuario</h1>
                    <asp:LinkButton runat="server" CssClass="btn btn-secundario" OnClick="btnUsuarios_Click">
            <i class="fas fa-arrow-left"></i> Volver a Usuarios
                    </asp:LinkButton>
                </div>

                <!-- Formulario de Agregar Usuario -->
                <div class="tarjeta-gestion" style="max-width: 800px; margin: 0 auto;">
                    <!-- Aquí puedes mantener tu formulario HTML o migrarlo a controles ASP.NET si lo deseas -->
                    <form class="formulario-usuario">
                        <!-- ... (resto del formulario igual que antes) ... -->
                    </form>
                </div>
            </main>
        </div>
    </form>
</body>
</html>
