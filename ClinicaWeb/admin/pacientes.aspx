<%@ Page Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeBehind="pacientes.aspx.cs" Inherits="ClinicaWeb.admin.pacientes" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Pacientes - NeoSalud
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="pagina-gestion">
        <h1>Gestión de Pacientes</h1>

        <!-- Filtros -->
        <div class="d-flex gap-3 mb-3">
            <div class="form-grupo flex-fill">
                <label>Estado</label>
                <asp:DropDownList ID="ddlEstado" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlEstado_SelectedIndexChanged" CssClass="form-control">
                    <asp:ListItem Text="Activo" Value="activo" Selected="True" />
                    <asp:ListItem Text="Inactivo" Value="inactivo" />
                </asp:DropDownList>
            </div>
        </div>

        <!-- Buscador -->
        <div class="form-grupo mb-4" style="max-width: 400px;">
            <label for="txtBuscarId">Buscar por Código o Nombre</label>
            <div style="display:flex;gap:0.5rem;">
                <asp:TextBox ID="txtBuscarId" runat="server" CssClass="form-control" placeholder="Ingrese código o nombre..." />
                <asp:Button ID="btnBuscarId" runat="server" Text="Buscar" CssClass="btn btn-primary" OnClick="btnBuscarId_Click" />
                <asp:Button ID="btnLimpiarBusqueda" runat="server" Text="Limpiar" CssClass="btn btn-outline-secondary" OnClick="btnLimpiarBusqueda_Click" />
            </div>
        </div>

        <!-- Lista de Pacientes -->
        <asp:Repeater ID="rptPacientes" runat="server" OnItemCommand="rptPacientes_ItemCommand">
            <HeaderTemplate><div class="grid-gestion"></HeaderTemplate>
                <ItemTemplate>
                    <div class="tarjeta-gestion h-100 d-flex flex-column justify-content-between">
                        <div>
                            <div class="tarjeta-header">
                                <div class="estado <%# ((bool)Eval("activo")) ? "activo" : "inactivo" %>">
                                    <%# ((bool)Eval("activo")) ? "Activo" : "Inactivo" %>
                                </div>
                            </div>
                            <div class="tarjeta-contenido">
                                <h3><%# Eval("nombre") + " " + Eval("primerApellido") + " " + Eval("segundoApellido") %></h3>
                                <div class="detalle-item"><i class="fas fa-id-card"></i> <strong>Código:</strong> <%# Eval("docIdentidad") %></div>
                                <div class="detalle-item"><i class="fas fa-envelope"></i> <strong>Email:</strong><br /><span style="margin-left: 1rem;"><%# Eval("email") %></span></div>
                                <div class="detalle-item"><strong>Fec. Nacimiento:</strong> <%# Eval("fechaNacimiento", "{0:dd/MM/yyyy}") %></div>
                                <div class="detalle-item"><strong>Tipo de Sangre:</strong> <%# Eval("tipoSangre") != null ? Eval("tipoSangre.tipo") : "Sin especificar" %>
                                <div class="detalle-item"><strong>Peso:</strong> <%# Eval("peso") %> kg | <strong>Altura:</strong> <%# Eval("altura") %> m</div>
                            </div>
                        </div>
                        <div class="d-flex gap-2 mt-3 justify-content-center">
                            <asp:Button runat="server"
                                CssClass="btn btn-info text-white btn-sm px-3"
                                Text="Ver Historia Clínica"
                                CommandName="VerHistoria"
                                CommandArgument='<%# Eval("docIdentidad") %>' />
                            <asp:Button runat="server"
                                CssClass="btn btn-outline-secondary btn-sm px-3"
                                Text="Ver Perfil"
                                CommandName="VerPerfil"
                                CommandArgument='<%# Eval("docIdentidad") %>' />
                        </div>
                    </div>
                </ItemTemplate>
            <FooterTemplate></div></FooterTemplate>
        </asp:Repeater>

        <!-- Paginación -->
        <div class="paginacion" style="display: flex; justify-content: center; align-items: center; margin: 2rem 0;">
            <asp:Button runat="server" ID="btnPagPrev" CssClass="btn-pagina" Text="&#60;" OnClick="btnPagPrev_Click" />
            <asp:Repeater runat="server" ID="rptPaginas">
                <ItemTemplate>
                    <asp:Button runat="server" CssClass='<%# (Convert.ToInt32(Container.DataItem) == (ViewState["CurrentPage"] == null ? 1 : Convert.ToInt32(ViewState["CurrentPage"]))) ? "btn-pagina activo" : "btn-pagina" %>'
                        Text='<%# Container.DataItem.ToString() %>' CommandArgument='<%# Container.DataItem.ToString() %>' OnClick="btnPag_Click" />
                </ItemTemplate>
            </asp:Repeater>
            <asp:Button runat="server" ID="btnPagNext" CssClass="btn-pagina" Text="&#62;" OnClick="btnPagNext_Click" />
        </div>
    </div>
</asp:Content>
