<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="usuarios.aspx.cs" Inherits="ClinicaWeb.admin.usuarios" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Usuarios - NeoSalud</title>
    <link rel="stylesheet" href="../../styles.css">
    <link rel="stylesheet" href="../../styles/admin.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <form runat="server">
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
                        <span>Admin</span>
                    </div>
                </div>
            </header>

            <div class="dashboard-contenido">
               <div class="encabezado-dashboard">
                    <h1>Gestión de Usuarios</h1>
                    <asp:LinkButton runat="server" CssClass="btn btn-principal" OnClick="IrNuevoUsuario">
                        <i class="fas fa-plus"></i> Nuevo Usuario
                    </asp:LinkButton>
                </div>

                <!-- Filtros -->
                <div class="filtros-contenedor">
                    <div class="filtros-grupo">
                        <select class="filtro-select">
                            <option value="">Tipo de Usuario</option>
                            <option value="paciente">Paciente</option>
                            <option value="medico">Médico</option>
                            <option value="admin">Administrador</option>
                        </select>
                        <select class="filtro-select">
                            <option value="">Estado</option>
                            <option value="activo">Activo</option>
                            <option value="inactivo">Inactivo</option>
                            <option value="bloqueado">Bloqueado</option>
                        </select>
                    </div>
                </div>
                <!-- Tabla de Usuarios -->
                <div class="container row">
                    <asp:GridView ID="gvUsuarios" runat="server" CssClass="table table-hover table-responsive table-striped" AutoGenerateColumns="false" AllowPaging="true" PageSize="4" OnPageIndexChanging="gvUsuarios_PageIndexChanging">
                        <Columns>
                            <asp:BoundField HeaderText="IdUsuario" DataField="IdUsuario" />
                            <asp:BoundField HeaderText="Nombre del Usuario" DataField="Username" />
                            <asp:BoundField HeaderText="Rol" DataField="Rol" />
                            <asp:BoundField HeaderText="Estado" DataField="Activo" />
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <asp:LinkButton runat="server" Text="<i class='fa-solid fa-pen pe-4'></i>" OnClick="btnModificar_Click" CommandArgument='<%# Eval("IdUsuario") %>' />
                                    <asp:LinkButton runat="server" Text="<i class='fa-solid fa-trash'></i>" OnClick="btnEliminar_Click" CommandArgument='<%# Eval("IdUsuario") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                <!-- Tabla de Usuarios 
                <div class="tabla-contenedor">
                    <table class="tabla">
                        <thead>
                            <tr>
                                <th>IdUsuario</th>
                                <th>Nombre del Usuario</th>
                                <th>Tipo</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>
                                    <div class="usuario-info">
                                        <span>DataField="IdUsuario"</span>
                                    </div>
                                </td>
                                <td>DataField="Username"</td>
                                <td>DataField="Rol"</td>
                                <td><DataField="Activo">Activo</span></td>
                                <td>
                                    <div class="acciones-tabla">
                                        <asp:LinkButton runat="server" Text="<i class='fa-solid fa-pen pe-4'></i>" OnClick="btnModificar_Click" CommandArgument='<%# Eval("IdUsuario") %>' />
                                        <asp:LinkButton runat="server" Text="<i class='fa-solid fa-trash'></i>" OnClick="btnEliminar_Click" CommandArgument='<%# Eval("IdUsuario") %>' />
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <!-- Paginación 
                <div class="paginacion">
                    <button class="btn-secundario"><i class="fas fa-chevron-left"></i></button>
                    <button class="btn-secundario activo">1</button>
                    <button class="btn-secundario">2</button>
                    <button class="btn-secundario">3</button>
                    <button class="btn-secundario"><i class="fas fa-chevron-right"></i></button>
                </div>
                -->
            </div>
        </main>
    </div>
        </form>
</body>
</html> 