<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="nuevo-local.aspx.cs" Inherits="ClinicaWeb.admin.nuevo_local" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nuevo Local - NeoSalud</title>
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
                    <input type="text" placeholder="Buscar...">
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
                    <h1>Nuevo Local</h1>
                    <div class="acciones-gestion">
                        <asp:LinkButton ID="btnGuardar" runat="server" CssClass="btn btn-principal" OnClick="btnGuardar_Click">
                            <i class="fas fa-save"></i> Guardar
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnCancelar" runat="server" CssClass="btn btn-secundario" OnClick="btnCancelar_Click">
                            <i class="fas fa-times"></i> Cancelar
                        </asp:LinkButton>
                    </div>
                </div>

                <!-- Formulario -->
                <div class="formulario-gestion">
                    <div class="grid-formulario">
                        <div class="form-grupo">
                            <label for="txtDireccion">Dirección</label>
                            <asp:TextBox ID="txtDireccion" runat="server" CssClass="form-control" required></asp:TextBox>
                        </div>
                        <div class="form-grupo">
                            <label for="txtUbigeo">Ubigeo</label>
                            <asp:TextBox ID="txtUbigeo" runat="server" CssClass="form-control" required></asp:TextBox>
                        </div>
                        <div class="form-grupo">
                            <label for="ddlDepartamento">Departamento</label>
                            <asp:DropDownList ID="ddlDepartamento" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDepartamento_SelectedIndexChanged">
                                <asp:ListItem Text="Seleccione un departamento" Value="" />
                                <asp:ListItem Text="Amazonas" Value="Amazonas" />
                                <asp:ListItem Text="Áncash" Value="Ancash" />
                                <asp:ListItem Text="Apurímac" Value="Apurimac" />
                                <asp:ListItem Text="Arequipa" Value="Arequipa" />
                                <asp:ListItem Text="Ayacucho" Value="Ayacucho" />
                                <asp:ListItem Text="Cajamarca" Value="Cajamarca" />
                                <asp:ListItem Text="Callao" Value="Callao" />
                                <asp:ListItem Text="Cusco" Value="Cusco" />
                                <asp:ListItem Text="Huancavelica" Value="Huancavelica" />
                                <asp:ListItem Text="Huánuco" Value="Huanuco" />
                                <asp:ListItem Text="Ica" Value="Ica" />
                                <asp:ListItem Text="Junín" Value="Junin" />
                                <asp:ListItem Text="La Libertad" Value="La Libertad" />
                                <asp:ListItem Text="Lambayeque" Value="Lambayeque" />
                                <asp:ListItem Text="Lima" Value="Lima" />
                                <asp:ListItem Text="Loreto" Value="Loreto" />
                                <asp:ListItem Text="Madre de Dios" Value="Madre de Dios" />
                                <asp:ListItem Text="Moquegua" Value="Moquegua" />
                                <asp:ListItem Text="Pasco" Value="Pasco" />
                                <asp:ListItem Text="Piura" Value="Piura" />
                                <asp:ListItem Text="Puno" Value="Puno" />
                                <asp:ListItem Text="San Martín" Value="San Martin" />
                                <asp:ListItem Text="Tacna" Value="Tacna" />
                                <asp:ListItem Text="Tumbes" Value="Tumbes" />
                                <asp:ListItem Text="Ucayali" Value="Ucayali" />
                            </asp:DropDownList>
                        </div>
                        <div class="form-grupo">
                            <label for="ddlCiudad">Ciudad</label>
                            <asp:DropDownList ID="ddlCiudad" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Seleccione una ciudad" Value=""></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-grupo">
                            <label for="lstEspecialidades">Especialidades</label>
                            <asp:ListBox ID="lstEspecialidades" runat="server" CssClass="form-control" SelectionMode="Multiple" Rows="5">
                                <asp:ListItem Text="Medicina General" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Pediatría" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Ginecología" Value="3"></asp:ListItem>
                                <asp:ListItem Text="Cardiología" Value="4"></asp:ListItem>
                                <asp:ListItem Text="Dermatología" Value="5"></asp:ListItem>
                                
                            </asp:ListBox>
                            <small class="form-text text-muted">Mantenga presionado Ctrl para seleccionar múltiples especialidades</small>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
    </form>
</body>
</html> 