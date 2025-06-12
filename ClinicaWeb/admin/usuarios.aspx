<%@ Page Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeBehind="usuarios.aspx.cs" Inherits="ClinicaWeb.admin.usuarios" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Usuario - NeoSalud
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    
            <div class="dashboard-contenido">
               <div class="encabezado-dashboard" style="margin-top: 0.5rem;">
                    <div style="display: flex; justify-content: space-between; align-items: center;">
                        <h1 style="margin: 0;">Gestión de Usuarios</h1>
                        <asp:Button ID="btnNuevoUsuario" runat="server" Text="Nuevo Usuario" CssClass="btn btn-primary" OnClick="IrNuevoUsuario" />
                    </div>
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
                        </div>
                    </div>
                </div>
            <div class="buscador">
                <i class="fas fa-search"></i>
                <asp:TextBox ID="txtBuscar" runat="server" placeholder="Buscar usuario2..." CssClass="input-buscar" AutoPostBack="true" OnTextChanged="txtBuscar_TextChanged" />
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
    </asp:Content>