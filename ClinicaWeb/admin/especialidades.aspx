<%@ Page Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeBehind="especialidades.aspx.cs" Inherits="ClinicaWeb.admin.especialidades" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Especialidades - NeoSalud
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <main class="contenido-principal">
        <div class="pagina-gestion">
            <!-- Encabezado de la página -->
            <div class="encabezado-gestion">
                <h1>Gestión de Especialidades</h1>
                <div class="acciones-gestion">
                    <asp:LinkButton runat="server" CssClass="btn btn-principal" OnClick="IrNuevaEspecialidad">
                        <i class="fas fa-plus"></i> Nueva Especialidad
                    </asp:LinkButton>
                </div>
            </div>

            <!-- Barra de búsqueda -->
            <div class="barra-busqueda">
                <div class="buscador">
                    <i class="fas fa-search"></i>
                    <asp:TextBox ID="txtBuscar" runat="server" placeholder="Buscar especialidad..." CssClass="input-buscar" AutoPostBack="true" OnTextChanged="txtBuscar_TextChanged" />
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

            <!-- Lista de Especialidades -->
            <div class="grid-gestion">
                <asp:Repeater ID="rptEspecialidades" runat="server" OnItemCommand="rptEspecialidades_ItemCommand">
                    <ItemTemplate>
                        <div class="tarjeta-gestion">
                            <div class="tarjeta-header">
                                <div class='<%# (Convert.ToBoolean(Eval("activo")) ? "estado activo" : "estado inactivo") %>'>
                                    <%# (Convert.ToBoolean(Eval("activo")) ? "Activo" : "No Activo") %>
                                </div>
                                <div class="acciones-rapidas">
                                    <asp:LinkButton runat="server" 
                                        CssClass="btn-accion" 
                                        CommandName="Editar" 
                                        CommandArgument='<%# Eval("idEspecialidad") %>' 
                                        ToolTip="Editar">
                                        <i class="fas fa-edit"></i>
                                    </asp:LinkButton>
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
                                <div class="especialidad-acciones">
                                    <button class="btn-accion-principal">
                                        <i class="fas fa-user-md"></i> Ver Médicos
                                    </button>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </main>
</asp:Content>
