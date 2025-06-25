<%@ Page Title="Detalle de Citas" Language="C#" MasterPageFile="~/doctor/DoctorMaster.Master" AutoEventWireup="true" CodeBehind="DetalleCitasDiagnostico.aspx.cs" Inherits="ClinicaWeb.doctor.DetalleCitasDiagnostico" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Detalle de Paciente - NeoSalud
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .info-paciente-header { background-color: #f8f9fa; border-bottom: 1px solid #dee2e6; }
        .cita-card { border-left: 4px solid #198754; } /* Verde para citas */
        .cita-card-realizada { border-left-color: #6c757d; } /* Gris para citas realizadas */
        .cita-card-cancelada { border-left-color: #dc3545; } /* Rojo para citas canceladas */
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid mt-4">
        <div class="card shadow-sm">
            <div class="card-header">
                <h4 class="mb-0">Historial de Citas</h4>
            </div>
            <div class="card-body">
                <asp:Panel ID="pnlError" runat="server" Visible="false">
                    <div class="alert alert-danger">
                        <asp:Label ID="lblMensajeError" runat="server"></asp:Label>
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlContenido" runat="server">
                    <div class="card mb-4 info-paciente-header">
                        <div class="card-body">
                            <h5 class="card-title"><asp:Label ID="lblNombrePaciente" runat="server" Text="Nombre del Paciente..."></asp:Label></h5>
                            <p class="card-text mb-0"><strong>DNI:</strong> <asp:Label ID="lblDniPaciente" runat="server" Text="..."></asp:Label></p>
                        </div>
                    </div>

                    <h5>Citas Registradas</h5>
                    <asp:Repeater ID="rptCitas" runat="server" OnItemCommand="rptCitas_ItemCommand">
                        <ItemTemplate>
                            <%-- Cambia el color del borde según el estado de la cita --%>
                            <div class="card mb-3 cita-card <%# Eval("estado").ToString() == "REALIZADA" ? "cita-card-realizada" : (Eval("estado").ToString() == "CANCELADA" ? "cita-card-cancelada" : "") %>">
                                <div class="card-body">
                                    <div class="row align-items-center">
                                        <div class="col-md-8">
                                            <p class="mb-1"><strong>Fecha:</strong> <%# ((DateTime)Eval("fecha")).ToString("dd/MM/yyyy") %> a las <%# ((DateTime)Eval("hora")).ToString("HH:mm") %> hrs.</p>
                                            <p class="mb-1"><small><strong>Modalidad:</strong> <%# Eval("modalidad") %></small></p>
                                            <p class="mb-0"><small><strong>Estado:</strong> <%# Eval("estado") %></small></p>
                                        </div>
                                        <div class="col-md-4 text-md-end">
                                            <asp:LinkButton runat="server" CommandName="GestionarDiagnostico" CommandArgument='<%# Eval("idCita") %>' CssClass="btn btn-success">
                                                <i class="fas fa-file-medical-alt me-2"></i>Agregar/Ver Diagnóstico
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                        <FooterTemplate>
                            <% if (rptCitas.Items.Count == 0) { %>
                                <div class="alert alert-info text-center">Este paciente no tiene citas registradas.</div>
                            <% } %>
                        </FooterTemplate>
                    </asp:Repeater>
                </asp:Panel>
            </div>
            <div class="card-footer bg-light">
                <asp:Button ID="btnVolver" runat="server" Text="Volver al Listado de Pacientes" CssClass="btn btn-secondary" OnClick="btnVolver_Click" />
            </div>
        </div>
    </div>
</asp:Content>