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
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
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
                    <asp:TextBox ID="txtBuscar" runat="server" placeholder="Buscar usuario..." CssClass="input-buscar" AutoPostBack="true" OnTextChanged="txtBuscar_TextChanged" />
                    <!--<input type="text" placeholder="Buscar usuario...">-->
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
               <div class="encabezado-dashboard" style="margin-top: 0.5rem;">
                    <h1 style="margin: 0;">Gestión de Usuarios</h1>
                    <div class="container-fluid px-4 mt-3 mb-2">
                        <div class="row align-items-end">
                            <!-- Filtro Estado -->
                            <div class="col-md-3">
                                <label class="form-label">Estado</label>
                                <asp:DropDownList ID="ddlEstado" runat="server" CssClass="form-select form-select-sm"
                                    AutoPostBack="true" OnSelectedIndexChanged="ddlEstado_SelectedIndexChanged">
                                    <asp:ListItem Value="">Selecciona un Estado</asp:ListItem>
                                    <asp:ListItem Value="activo">Activo</asp:ListItem>
                                    <asp:ListItem Value="inactivo">Inactivo</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <!-- Filtro Rol -->
                            <div class="col-md-3">
                                <label class="form-label">Rol</label>
                                <asp:DropDownList ID="ddlRol" runat="server" CssClass="form-select form-select-sm"
                                    AutoPostBack="true" OnSelectedIndexChanged="ddlRol_SelectedIndexChanged">
                                    <asp:ListItem Value="">Selecciona un Rol</asp:ListItem>
                                    <asp:ListItem Value="ADMINISTRADOR">Administrador</asp:ListItem>
                                    <asp:ListItem Value="MEDICO">Médico</asp:ListItem>
                                    <asp:ListItem Value="PACIENTE">Paciente</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <!-- Botón Nuevo Usuario alineado derecha -->
                            <div class="col-md-6 text-end">
                                <asp:LinkButton runat="server" CssClass="btn btn-success btn-sm mt-4" OnClick="IrNuevoUsuario">
                                    <i class="fas fa-plus"></i> Nuevo Usuario
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
                <!-- Tabla de Usuarios -->
                <div class="container mt-2">
                    <div class="row justify-content-center">
                        <div class="col-12">
                            <asp:GridView ID="gvUsuarios" runat="server" PagerStyle-CssClass="pagination-container" PagerSettings-Mode="Numeric" CssClass="table table-hover table-striped" AutoGenerateColumns="false" AllowPaging="true" PageSize="4" OnPageIndexChanging="gvUsuarios_PageIndexChanging" EnableViewState="true" OnRowDataBound="gvUsuarios_RowDataBound">
                                <Columns>
                                    <asp:BoundField HeaderText="IdUsuario" DataField="IdUsuario" />
                                    <asp:BoundField HeaderText="Nombre del Usuario" DataField="Username" />
                                    <asp:BoundField HeaderText="Rol" DataField="Rol" />
                                    <asp:BoundField HeaderText="Estado" DataField="Activo" />
                                    <asp:TemplateField HeaderText="Acciones">
                                        <ItemTemplate>
                                            <asp:LinkButton runat="server" 
                                                OnClick="btnModificar_Click" 
                                                CommandArgument='<%# Eval("idUsuario") %>'
                                                CssClass="btn btn-sm btn-warning">
                                                <i class="fa-solid fa-pen"></i>
                                            </asp:LinkButton>
                                            <asp:LinkButton runat="server"
                                                ID="btnEliminar"
                                                OnClick="btnEliminar_Click"
                                                CommandArgument='<%# Eval("idUsuario") %>'
                                                OnClientClick='<%# "return confirm(\"¿Estás seguro que deseas eliminar al usuario " + Eval("username") + "?\");" %>'
                                                CausesValidation="false"
                                                UseSubmitBehavior="false"
                                                CssClass="btn btn-sm btn-danger">
                                                <i class="fa-solid fa-trash"></i>
                                            </asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                         </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
        </form>
</body>
</html> 