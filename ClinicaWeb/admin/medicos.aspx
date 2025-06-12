<%@ Page Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeBehind="medicos.aspx.cs" Inherits="ClinicaWeb.admin.medicos" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Medicos - NeoSalud
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
            <div class="pagina-gestion">
                <!-- Encabezado de la página -->
                <div class="encabezado-gestion">
                    <h1>Gestión de Médicos</h1>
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
</asp:Content>
