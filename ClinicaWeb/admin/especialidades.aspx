<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="especialidades.aspx.cs" Inherits="ClinicaWeb.admin.especialidades" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Especialidades - NeoSalud</title>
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
<li>
    <asp:LinkButton runat="server" ID="btnUsuarios" OnClick="btnUsuarios_Click"><i class="fas fa-users"></i> Usuarios</asp:LinkButton>
</li>
<li>
    <asp:LinkButton runat="server" ID="btnMedicos" OnClick="btnMedicos_Click"><i class="fas fa-user-md"></i> Médicos</asp:LinkButton>
</li>
<li class="activo"> 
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
                    <asp:TextBox ID="txtBuscar" runat="server" placeholder="Buscar especialidad..." CssClass="input-buscar" AutoPostBack="true" OnTextChanged="txtBuscar_TextChanged" />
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
                    <h1>Gestión de Especialidades</h1>
                    <div class="acciones-gestion">
                        <asp:LinkButton runat="server" CssClass="btn btn-principal" OnClick="IrNuevaEspecialidad">
                            <i class="fas fa-plus"></i> Nueva Especialidad
                        </asp:LinkButton>
                        <button class="btn-filtro">
                            <i class="fas fa-filter"></i>
                        </button>
                    </div>
                </div>

                <!-- Filtros -->
                <div class="filtros-gestion">
                    <div class="busqueda-avanzada">
                        <div class="grid-filtros">
                            <div class="form-grupo">
                                <label>Estado</label>
                                <select>
                                    <option value="">Todos los estados</option>
                                    <option value="activo">Activo</option>
                                    <option value="inactivo">Inactivo</option>
                                </select>
                            </div>
                            <div class="form-grupo">
                                <label>Ordenar por</label>
                                <select>
                                    <option value="nombre">Nombre</option>
                                    <option value="medicos">Cantidad de Médicos</option>
                                    <option value="citas">Citas Programadas</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Lista de Especialidades -->
                <asp:Repeater ID="rptEspecialidades" runat="server" OnItemCommand="rptEspecialidades_ItemCommand">
                    <HeaderTemplate>
                        <div class="grid-gestion">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="tarjeta-gestion">
                            <div class="tarjeta-header">
                                 <div class='<%# (Convert.ToBoolean(Eval("activo")) ? "estado activo" : "estado inactivo") %>'>
                                    <%# (Convert.ToBoolean(Eval("activo")) ? "Activo" : "No Activo") %>
                                </div>
                                <div class="acciones-rapidas">
                                    <asp:LinkButton 
                                        runat="server" 
                                        CssClass="btn-accion" 
                                        CommandName="Editar" 
                                        CommandArgument='<%# Eval("idEspecialidad") %>' 
                                        ToolTip="Editar">
                                        <i class="fas fa-edit"></i>
                                    </asp:LinkButton>
                                    <button class="btn-accion" title="Más opciones"><i class="fas fa-ellipsis-v"></i></button>
                                </div>
                            </div>
                            <div class="tarjeta-contenido">
                                <div class="especialidad-info-principal">
                                    <div class="icono-especialidad">
                                        <i class="fas fa-heartbeat"></i>
                                    </div>
                                    <div class="info-basica">
                                        <h3><%# Eval("nombre") %></h3>
                                    </div>
                                </div>
                                <div class="especialidad-detalles">
                                    <div class="detalle-item">
                                        <i class="fas fa-user-md"></i>
                                        <span>- médicos</span>
                                    </div>
                                    <div class="detalle-item">
                                        <i class="fas fa-calendar-check"></i>
                                        <span>- citas hoy</span>
                                    </div>
                                </div>
                                <div class="especialidad-acciones">
                                    <button class="btn-accion-principal"><i class="fas fa-user-md"></i> Ver Médicos</button>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </main>
    </div>
        </form>
</body>
</html> 
