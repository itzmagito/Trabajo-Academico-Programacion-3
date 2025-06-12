<%@ Page Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeBehind="EditarMedico.aspx.cs" Inherits="ClinicaWeb.admin.EditarMedico" %>


<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Agregar Usuario - NeoSalud
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Perfil Medico - NeoSalud
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

            <!-- Contenido principal -->
            <main class="contenido-principal">
                <div class="pagina-gestion">
                    <div class="encabezado-gestion">
                        <h1>Editar Médico</h1>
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
                                <div class="detalle-item"><i class="fas fa-envelope"></i> <b>Email:</b>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input-editar" /></div>
                                <div class="detalle-item"><i class="fas fa-certificate"></i> <b>N° Colegiatura:</b> <asp:Label ID="lblNumColegiatura" runat="server" /></div>
                                <div class="detalle-item"><i class="fas fa-phone"></i> <b>Teléfono:</b>
                                    <asp:TextBox ID="txtTelefono" runat="server" CssClass="input-editar" /></div>
                                <div class="detalle-item"><i class="fas fa-map-marker-alt"></i> <b>Dirección:</b>
                                    <asp:TextBox ID="txtDireccion" runat="server" CssClass="input-editar" /></div>
                                <div class="detalle-item"><i class="fas fa-venus-mars"></i> <b>Género:</b>
                                    <asp:DropDownList ID="ddlGenero" runat="server" CssClass="input-editar">
                                        <asp:ListItem Text="Masculino" Value="M" />
                                        <asp:ListItem Text="Femenino" Value="F" />
                                    </asp:DropDownList>
                                </div>
                                <div class="detalle-item"><i class="fas fa-check-circle"></i> <b>Estado:</b>
                                    <asp:DropDownList ID="ddlEstado" runat="server" CssClass="input-editar">
                                        <asp:ListItem Text="Activo" Value="true" />
                                        <asp:ListItem Text="Inactivo" Value="false" />
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="medico-acciones" style="margin-top:2rem; display:flex; gap:1rem;">
                                <asp:Button ID="btnRegresar" runat="server" Text="Regresar" CssClass="btn-accion-secundario" OnClick="btnRegresar_Click" />
                                <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn-accion-principal" OnClick="btnGuardar_Click" />
                            </div>
                        </div>
                    </div>
                </div>
            </main>
</asp:Content>