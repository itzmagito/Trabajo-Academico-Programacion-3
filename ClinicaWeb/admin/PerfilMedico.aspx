<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PerfilMedico.aspx.cs" Inherits="ClinicaWeb.admin.PerfilMedico" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Perfil Médico - NeoSalud</title>
    <link rel="stylesheet" href="../../styles.css" />
    <link rel="stylesheet" href="../../styles/admin.css" />
    <link rel="stylesheet" href="../../styles/medicos.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="contenedor-admin">
            <aside class="sidebar">
                <div class="logo-sidebar">
                    <i class="fas fa-heartbeat"></i>
                    <h2>NeoSalud</h2>
                </div>
                <nav class="menu-admin">
                    <ul>
                        <li><asp:LinkButton runat="server" ID="btnDashboard" OnClick="btnDashboard_Click"><i class="fas fa-home"></i> Dashboard</asp:LinkButton></li>
                        <li><asp:LinkButton runat="server" ID="btnUsuarios" OnClick="btnUsuarios_Click"><i class="fas fa-users"></i> Usuarios</asp:LinkButton></li>
                        <li><asp:LinkButton runat="server" ID="btnMedicos" CssClass="activo" OnClick="btnMedicos_Click"><i class="fas fa-user-md"></i> Médicos</asp:LinkButton></li>
                        <li><asp:LinkButton runat="server" ID="btnEspecialidades" OnClick="btnEspecialidades_Click"><i class="fas fa-stethoscope"></i> Especialidades</asp:LinkButton></li>
                        <li><asp:LinkButton runat="server" ID="btnLocales" OnClick="btnLocales_Click"><i class="fas fa-hospital"></i> Locales</asp:LinkButton></li>
                        <li><asp:LinkButton runat="server" ID="btnReportes" OnClick="btnReportes_Click"><i class="fas fa-chart-bar"></i> Reportes</asp:LinkButton></li>
                        <li><asp:LinkButton runat="server" ID="btnConfiguracion" OnClick="btnConfiguracion_Click"><i class="fas fa-cog"></i> Configuración</asp:LinkButton></li>
                    </ul>
                </nav>
            </aside>
            <main class="contenido-principal">
                <div class="pagina-gestion">
                    <div class="encabezado-gestion">
                        <h1>Perfil del Médico</h1>
                    </div>
                    <div class="tarjeta-gestion" style="max-width: 600px; margin: 0 auto;">
                        <div class="tarjeta-contenido">
                            <div class="info-basica">
                                <h2 style="margin-bottom:0.2em;">
                                    <asp:Label ID="lblNombreCompleto" runat="server" CssClass="perfil-label" />
                                </h2>
                            </div>
                            <div class="medico-detalles">
                                <div class="detalle-item"><i class="fas fa-id-badge"></i> <b>Código:</b> <asp:Label ID="lblCodigoMedico" runat="server" /></div>
                                <div class="detalle-item"><i class="fas fa-envelope"></i> <b>Email:</b> <asp:Label ID="lblEmail" runat="server" /></div>
                                <div class="detalle-item"><i class="fas fa-certificate"></i> <b>N° Colegiatura:</b> <asp:Label ID="lblNumColegiatura" runat="server" /></div>
                                <div class="detalle-item"><i class="fas fa-phone"></i> <b>Teléfono:</b> <asp:Label ID="lblTelefono" runat="server" /></div>
                                <div class="detalle-item"><i class="fas fa-map-marker-alt"></i> <b>Dirección:</b> <asp:Label ID="lblDireccion" runat="server" /></div>
                                <div class="detalle-item"><i class="fas fa-venus-mars"></i> <b>Género:</b> <asp:Label ID="lblGenero" runat="server" /></div>
                                <div class="detalle-item"><i class="fas fa-check-circle"></i> <b>Estado:</b> <asp:Label ID="lblEstado" runat="server" /></div>
                                <div class="detalle-item"><i class="fas fa-stethoscope"></i> <b>Especialidad:</b> <asp:Label ID="lblEspecialidad" runat="server" /></div>
                            </div>
                            <div class="medico-acciones" style="margin-top:2rem; display:flex; gap:1rem;">
                                <asp:Button ID="btnRegresar" runat="server" Text="Regresar" CssClass="btn-accion-secundario" OnClick="btnRegresar_Click" />
                                <asp:Button ID="btnEditar" runat="server" Text="Editar" CssClass="btn-accion-principal" OnClick="btnEditar_Click" />
                                <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" CssClass="btn-accion-eliminar" OnClick="btnEliminar_Click" />
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </form>
</body>
</html>
