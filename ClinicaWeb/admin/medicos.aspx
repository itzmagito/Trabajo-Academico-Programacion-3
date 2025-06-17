<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="medicos.aspx.cs" Inherits="ClinicaWeb.admin.medicos" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Médicos - NeoSalud</title>
    <link rel="stylesheet" href="../../styles.css">
    <link rel="stylesheet" href="../../styles/admin.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="../../styles/medicos.css">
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
                    <li>
                        <asp:LinkButton runat="server" ID="btnUsuarios" OnClick="btnUsuarios_Click"><i class="fas fa-users"></i> Usuarios</asp:LinkButton>
                    </li>
                    <li class="activo">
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
                    <input type="text" placeholder="Buscar médico...">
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
                <div class="encabezado-gestion" style="display: flex; align-items: center; justify-content: space-between;">
    <h1>Gestión de Médicos</h1>
    <asp:LinkButton ID="btnAgregarMedico" runat="server" CssClass="btn-agregar" OnClick="btnAgregarMedico_Click">
        <i class="fas fa-user-plus"></i> Agregar Médico
    </asp:LinkButton>
</div>


                <!-- Filtro solo de especialidad -->
    <div class="grid-filtros">
        <div class="form-grupo">
            <label>Especialidad</label>
            <asp:DropDownList ID="ddlEspecialidad" runat="server" AutoPostBack="true"
                OnSelectedIndexChanged="ddlEspecialidad_SelectedIndexChanged" CssClass="form-control" />
        </div>
        <div class="form-grupo">
            <label>Estado</label>
            <asp:DropDownList ID="ddlEstado" runat="server" AutoPostBack="true"
                OnSelectedIndexChanged="ddlEstado_SelectedIndexChanged" CssClass="form-control">
                <asp:ListItem Text="Activo" Value="activo" Selected="True" />
                <asp:ListItem Text="Inactivo" Value="inactivo" />
            </asp:DropDownList>
        </div>
    </div>
            <div class="form-grupo" style="margin-top:1rem; max-width: 400px;">
    <label for="txtBuscarId">Buscar por ID de Médico</label>
    <div style="display:flex;gap:0.5rem;">
        <asp:TextBox ID="txtBuscarId" runat="server" CssClass="form-control" placeholder="Ingrese el ID..." />
        <asp:Button ID="btnBuscarId" runat="server" Text="Buscar" CssClass="btn-accion-principal" OnClick="btnBuscarId_Click" />
        <asp:Button ID="btnLimpiarBusqueda" runat="server" Text="Limpiar" CssClass="btn-accion-secundario" OnClick="btnLimpiarBusqueda_Click" />
    </div>
</div>


                <!-- Lista de Médicos -->
                <asp:Repeater ID="rptMedicos" runat="server" OnItemCommand="rptMedicos_ItemCommand">
                    <HeaderTemplate>
                        <div class="grid-gestion">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="tarjeta-gestion">
                            <div class="tarjeta-header">
                                <div class="estado <%# ((bool)Eval("activo")) ? "activo" : "inactivo" %>">
                                    <%# ((bool)Eval("activo")) ? "Activo" : "Inactivo" %>
                                </div>
                            </div>
                            <div class="tarjeta-contenido">
                                <div class="medico-info-principal">
                                    <div class="info-basica">
                                        <h3>Dr. <%# Eval("nombre") %> <%# Eval("primerApellido") %> <%# Eval("segundoApellido") %></h3>
                                        <p class="especialidad"><%# Eval("especialidad.nombre") %></p>
                                    </div>
                                </div>
                                <div class="medico-detalles">
                                    <div class="detalle-item">
                                        <i class="fas fa-id-badge"></i>
                                        <span><b>Código:</b> <%# Eval("codigoMedico") %></span>
                                    </div>
                                    <div class="detalle-item">
                                        <i class="fas fa-envelope"></i>
                                        <span><b>Email:</b> <%# Eval("email") %></span>
                                    </div>
                                </div>
                                <div class="medico-acciones">
                                    <asp:Button runat="server" CssClass="btn-accion-principal" Text="Ver Agenda"
                                        CommandName="VerAgenda" CommandArgument='<%# Eval("codigoMedico") %>' />
                                    <asp:Button runat="server" CssClass="btn-accion-secundario" Text="Ver Perfil"
                                        CommandName="VerPerfil" CommandArgument='<%# Eval("codigoMedico") %>' />
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                    <FooterTemplate>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>

                <!-- Barra de paginación personalizada -->
                <div class="paginacion" style="display: flex; justify-content: center; align-items: center; margin: 2rem 0;">
                    <asp:Button runat="server" ID="btnPagPrev" CssClass="btn-pagina" Text="&#60;" OnClick="btnPagPrev_Click" />
                    <asp:Repeater runat="server" ID="rptPaginas">
                        <ItemTemplate>
                            <asp:Button runat="server"
                                CssClass='<%# (Convert.ToInt32(Container.DataItem) == (ViewState["CurrentPage"] == null ? 1 : Convert.ToInt32(ViewState["CurrentPage"]))) ? "btn-pagina activo" : "btn-pagina" %>'
                                Text='<%# Container.DataItem.ToString() %>'
                                CommandArgument='<%# Container.DataItem.ToString() %>'
                                OnClick="btnPag_Click" />
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:Button runat="server" ID="btnPagNext" CssClass="btn-pagina" Text="&#62;" OnClick="btnPagNext_Click" />
                </div>
            </div>
        </main>
    </div>
    </form>
</body>
</html>
