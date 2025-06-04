<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="locales.aspx.cs" Inherits="ClinicaWeb.admin.locales" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Locales - NeoSalud</title>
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
<li >
    <asp:LinkButton runat="server" ID="btnUsuarios" OnClick="btnUsuarios_Click"><i class="fas fa-users"></i> Usuarios</asp:LinkButton>
</li>
<li>
    <asp:LinkButton runat="server" ID="btnMedicos" OnClick="btnMedicos_Click"><i class="fas fa-user-md"></i> Médicos</asp:LinkButton>
</li>
<li>
    <asp:LinkButton runat="server" ID="btnEspecialidades" OnClick="btnEspecialidades_Click"><i class="fas fa-stethoscope"></i> Especialidades</asp:LinkButton>
</li>
<li class="activo">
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
                    <asp:TextBox ID="txtBuscar" runat="server" placeholder="Buscar local..." CssClass="input-buscar" AutoPostBack="true" OnTextChanged="txtBuscar_TextChanged" />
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

            <div class="pagina-gestion">
                <!-- Encabezado de la página -->
                <div class="encabezado-gestion">
                    <h1>Gestión de Locales</h1>
                    <div class="acciones-gestion">
                        <asp:LinkButton ID="btnNuevoLocal" runat="server" CssClass="btn btn-principal" OnClick="IrNuevoLocal">
                            <i class="fas fa-plus"></i> Nuevo Local
                        </asp:LinkButton>
                    </div>
                </div>

                <!-- Filtros -->
                <div class="filtros-gestion">
                    <div class="busqueda-avanzada">
                        <div class="grid-filtros">
                            <div class="form-grupo">
                                <label>Estado</label>
                                <asp:DropDownList ID="ddlEstado" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlEstado_SelectedIndexChanged">
                                    <asp:ListItem Value="">Todos los estados</asp:ListItem>
                                    <asp:ListItem Value="activo">Activo</asp:ListItem>
                                    <asp:ListItem Value="inactivo">Inactivo</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Lista de Locales -->
                <div class="grid-gestion">
                    <!-- Tarjeta de Local -->
                    <asp:Repeater ID="rptLocales" runat="server">
                        <ItemTemplate>
                            <div class="tarjeta-gestion">
                                <div class="tarjeta-header">
                                    <div class='estado <%# ((bool)Eval("activo")) ? "activo" : "inactivo" %>'>
                                        <%# ((bool)Eval("activo")) ? "Activo" : "Inactivo" %>
                                    </div>
                                    <div class="acciones-rapidas">
                                        <button class="btn-accion" title="Editar">
                                            <i class="fas fa-edit"></i>
                                        </button>
                                    </div>
                                </div>
                                <div class="tarjeta-contenido">
                                    <div class="local-info-principal">
                                        <div class="info-basica">
                                            <p class="direccion">
                                                <i class="fas fa-map-marker-alt"></i>
                                                <%# Eval("direccion") %>
                                            </p>
                                            <p class="direccion">
                                                <i class="fas fa-map"></i>
                                                <%# Eval("ubigeo") %>
                                            </p>
                                        </div>
                                    </div>

                                    <div class="local-acciones">
                                        <button class="btn-accion-principal">
                                            <i class="fas fa-calendar-alt"></i>
                                            Ver Agenda
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                </div>
            </div>
        </main>
    </div>
        </form>
</body>
</html>