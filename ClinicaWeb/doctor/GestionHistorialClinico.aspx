<%@ Page Language="C#" MasterPageFile="~/doctor/DoctorMaster.Master" AutoEventWireup="true" CodeBehind="GestionHistorialClinico.aspx.cs" Inherits="ClinicaWeb.doctor.GestionHistorialClinico" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Gestión de Historial Clínico - NeoSalud
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <%-- Estilos para esta página --%>
    <style>
        .badge-activo {
            background-color: #198754;
            color: white;
            padding: 0.4em 0.7em;
            border-radius: 0.35rem;
        }
        .badge-inactivo {
            background-color: #6c757d;
            color: white;
            padding: 0.4em 0.7em;
            border-radius: 0.35rem;
        }
        .paginacion {
            display: flex;
            justify-content: center;
            gap: 5px;
            margin-top: 1.5rem;
        }
        .paginacion .activo-pagina {
            font-weight: bold;
            background-color: #0d6efd;
            color: white;
            padding: 0.375rem 0.75rem;
            border-radius: 0.25rem;
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid mt-4">
        <div class="card shadow-sm">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h4 class="mb-0">Historial Clínico de Pacientes</h4>
                <div class="d-flex align-items-center" style="min-width: 300px;">
                    <asp:TextBox ID="txtBuscarId" runat="server" CssClass="form-control me-2" placeholder="Buscar por DNI del Paciente..." />
                    <asp:LinkButton ID="btnBuscar" runat="server" CssClass="btn btn-primary" OnClick="btnBuscar_Click">
                        <i class="fas fa-search"></i>
                    </asp:LinkButton>
                </div>
            </div>
            <div class="card-body">
                <asp:Label ID="lblMensaje" runat="server" CssClass="text-danger mb-3 d-block" />
                
                <asp:Repeater ID="rptPacientes" runat="server" OnItemCommand="rptPacientes_ItemCommand">
                    <ItemTemplate>
                        <div class="card mb-3">
                            <div class="card-body">
                                <div class="d-flex justify-content-between">
                                    <div>
                                        <h5 class="card-title"><%# Eval("nombre") %> <%# Eval("primerApellido") %> <%# Eval("segundoApellido") %></h5>
                                        <p class="card-text text-muted mb-0">DNI: <%# Eval("docIdentidad") %></p>
                                    </div>
                                    <div class="d-flex flex-column align-items-end">
                                        <span class='badge <%# Convert.ToBoolean(Eval("activo")) ? "badge-activo" : "badge-inactivo" %> mb-2'>
                                            <%# Convert.ToBoolean(Eval("activo")) ? "Activo" : "Inactivo" %>
                                        </span>
                                        <asp:LinkButton runat="server" CommandName="VerHistorial" CommandArgument='<%# Eval("docIdentidad") %>' CssClass="btn btn-info text-white">
                                            <i class="fas fa-history me-2"></i>Ver Historial del Paciente
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                    <FooterTemplate>
                        <% if (rptPacientes.Items.Count == 0) { %>
                            <div class="alert alert-info text-center">No se encontraron pacientes.</div>
                        <% } %>
                    </FooterTemplate>
                </asp:Repeater>
            </div>
            <div class="card-footer bg-light text-center">
                <div class="paginacion">
                    <asp:Repeater ID="rptPaginas" runat="server" OnItemCommand="rptPaginas_ItemCommand">
                        <ItemTemplate>
                            <asp:PlaceHolder runat="server" Visible='<%# Convert.ToInt32(Eval("Numero")) == Convert.ToInt32(Eval("Actual")) %>'>
                                <span class="activo-pagina"><%# Eval("Numero") %></span>
                            </asp:PlaceHolder>
                            <asp:LinkButton
                                runat="server"
                                CommandName="Paginar"
                                CommandArgument='<%# Eval("Numero") %>'
                                CssClass="btn btn-outline-primary"
                                Visible='<%# Convert.ToInt32(Eval("Numero")) != Convert.ToInt32(Eval("Actual")) %>'>
                                <%# Eval("Numero") %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>
</asp:Content>