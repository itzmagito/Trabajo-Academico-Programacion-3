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
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</head>
<script>
function togglePassword() {
    var passwordInput = document.getElementById('<%= txtPassword.ClientID %>');
    var icon = document.getElementById('toggleIcon');
    if (passwordInput.type === 'password') {
        passwordInput.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    } else {
        passwordInput.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    }
}
</script>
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
 <!--  ------------------------------------------------------------------------------------------------------------------- -->
                <div class="container mt-4">
                    <div class="card shadow">
                        <div class="card-header text-white" style="background-color: #2c3e50;">
                            <h4><asp:Label ID="lblTitulo" runat="server" Text="Label"></asp:Label></h4>
                        </div>
                        <div class="card-body">
                            <div class="mb-3 row">
                                <label for="txtIDUsuario" class="col-sm-2 col-form-label">Id Usuario:</label>
                                <div class="col-sm-4">
                                    <asp:TextBox ID="txtIDUsuario" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                                </div>
                            </div>
                            <div class="mb-3 row">
                                <label for="txtUsername" class="col-sm-2 col-form-label">Username:</label>
                                <div class="col-sm-6">
                                    <asp:TextBox ID="txtUsername" CssClass="form-control" runat="server"></asp:TextBox>
                                </div>
                            </div>
                            <div class="mb-3 row">
                                <label for="txtPassword" class="col-sm-2 col-form-label">Contraseña:</label>
                                <div class="col-sm-6">
                                    <div class="input-group">
                                        <asp:TextBox ID="txtPassword" CssClass="form-control" TextMode="Password" runat="server"></asp:TextBox>
                                        <button class="btn btn-outline-secondary" type="button" onclick="togglePassword()" tabindex="-1">
                                            <i class="fa fa-eye" id="toggleIcon"></i>
                                        </button>
                                    </div>
                                </div>
                            </div>
                            <div class="mb-3 row">
                                <label for="ddlRol" class="col-sm-2 col-form-label">Rol:</label>
                                <div class="col-sm-6">
                                    <asp:DropDownList ID="ddlRol" CssClass="form-select" runat="server">
                                        <asp:ListItem Text="Seleccione un rol" Value="" />
                                        <asp:ListItem Text="Medico" Value="MEDICO" />
                                        <asp:ListItem Text="Administrador" Value="ADMINISTRADOR" />
                                        <asp:ListItem Text="Paciente" Value="PACIENTE" />
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <asp:Panel ID="panelEstado" runat="server" Visible="false">
                                <div class="mb-3 row">
                                    <label for="ddlEstado" class="col-sm-2 col-form-label">Estado:</label>
                                    <div class="col-sm-6">
                                        <asp:DropDownList ID="ddlEstado" CssClass="form-select" runat="server">
                                            <asp:ListItem Text="Activo" Value="Activo" />
                                            <asp:ListItem Text="Inactivo" Value="Inactivo" />
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </asp:Panel>
                        </div>
                        <div class="card-footer text-end">
                            <asp:LinkButton ID="btnGuardar" CssClass="btn btn-success" runat="server" OnClick="btnGuardar_Click">
                                <i class="fa-solid fa-floppy-disk me-1"></i> Guardar
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnRegresar" CssClass="btn btn-secondary ms-2" runat="server" OnClick="btnRegresar_Click">
                                <i class="fa-solid fa-arrow-left me-1"></i> Regresar
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="errorModal" tabindex="-1" aria-labelledby="errorModalLabel" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content">
                            <div class="modal-header bg-danger text-white">
                                <h5 class="modal-title" id="errorModalLabel">
                                    <i class="fa-solid fa-triangle-exclamation me-2"></i>Mensaje de Error
                                </h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>
                            <div class="modal-body">
                                <asp:Label ID="lblMensajeError" runat="server" Text="Label" CssClass="form-text text-danger"></asp:Label>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
                            </div>
                        </div>
                    </div>
                </div>
             </main>
        </div>
    </form>
</body>
</html>
