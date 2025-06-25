<%@ Page Language="C#" MasterPageFile="~/doctor/DoctorMaster.Master" AutoEventWireup="true" CodeBehind="HistorialClinicoPaciente.aspx.cs" Inherits="ClinicaWeb.doctor.HistorialClinicoPaciente" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Historial Clínico - NeoSalud
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .info-paciente-header { background-color: #f8f9fa; }
        .cita-card { border-left: 4px solid #0d6efd; }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="card shadow-sm">
            <div class="card-header text-white" style="background-color: #2c3e50;">
                <h4 class="mb-0">Historial Clínico del Paciente</h4>
            </div>
            <div class="card-body">
                <asp:Label ID="lblMensaje" runat="server" CssClass="alert alert-danger" Visible="false" />
                
                <asp:Panel ID="pnlContenido" runat="server" Visible="false">
                    
                    <div class="card mb-4">
                        <div class="card-body info-paciente-header">
                            <div class="row align-items-center">
                                <div class="col-md-8">
                                    <h5 class="mb-1"><asp:Label ID="lblNombrePaciente" runat="server" /></h5>
                                    <p class="text-muted mb-1"><strong>DNI:</strong> <asp:Label ID="lblDniPaciente" runat="server" /></p>
                                    <p class="text-muted mb-0"><strong>Email:</strong> <asp:Label ID="lblEmailPaciente" runat="server" /></p>
                                </div>
                                <div class="col-md-4 text-md-end">
                                    <strong>Código Paciente:</strong>
                                    <span class="badge bg-secondary fs-6"><asp:Label ID="lblCodigoPaciente" runat="server" /></span>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer" id="divObs" runat="server">
                            <strong><i class="fas fa-notes-medical me-2"></i>Observaciones Generales:</strong>
                            <asp:Label ID="lblObsGenerales" runat="server" />
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">Citas Médicas</h5>
                            <asp:Button ID="btnAgregarCita" runat="server" Text="Agregar Nueva Cita" CssClass="btn btn-primary btn-sm" OnClick="btnAgregarCita_Click" />
                        </div>
                        <div class="card-body">
                            <%-- Aquí podrías agregar los filtros de fecha si los necesitas --%>
                            <asp:Repeater ID="rptCitas" runat="server" OnItemCommand="rptCitas_ItemCommand">
                                <ItemTemplate>
                                    <div class="card mb-3 cita-card">
                                        <div class="card-body">
                                            <div class="d-flex justify-content-between">
                                                <div>
                                                    <strong>Fecha:</strong> <%# ((DateTime)Eval("fecha")).ToString("dd/MM/yyyy") %>
                                                    <strong class="ms-3">Hora:</strong> <%# ((DateTime)Eval("hora")).ToString("HH:mm") %>
                                                </div>
                                                <span class="badge bg-info text-dark"><%# Eval("estado") %></span>
                                            </div>
                                            <hr />
                                            <p class="mb-1"><strong>Médico:</strong> <%# ObtenerNombreMedico(Eval("medico")) %></p>
                                            <p class="mb-1"><strong>Modalidad:</strong> <%# Eval("modalidad") %></p>
                                            <p class="mb-2"><strong>Precio:</strong> S/ <%# Eval("precio","{0:N2}") %></p>
                                            <div class="text-end">
    <asp:LinkButton runat="server" CommandName="Editar" CommandArgument='<%# Eval("idCita") %>' CssClass="btn btn-outline-primary btn-sm">
        <i class="fas fa-pen me-1"></i> Editar Cita
    </asp:LinkButton>
</div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                                <FooterTemplate>
                                    <% if (rptCitas.Items.Count == 0) { %>
                                        <div class="alert alert-light text-center">Este paciente no tiene citas registradas.</div>
                                    <% } %>
                                </FooterTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </asp:Panel>
            </div>
            <div class="card-footer text-start">
                <asp:Button runat="server" ID="btnVolver" Text="Volver al Listado" CssClass="btn btn-secondary" OnClick="btnVolver_Click" />
            </div>
        </div>
    </div>
</asp:Content>