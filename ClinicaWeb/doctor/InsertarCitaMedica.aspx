<%@ Page Title="Registrar Cita Médica" Language="C#" MasterPageFile="~/doctor/DoctorMaster.Master" AutoEventWireup="true" CodeBehind="InsertarCitaMedica.aspx.cs" Inherits="ClinicaWeb.doctor.InsertarCitaMedica" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Registrar Cita - NeoSalud
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <%-- Estilos adicionales si fueran necesarios --%>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="card shadow-sm" style="max-width: 700px; margin: auto;">
            <div class="card-header">
                <h4 class="mb-0">Registrar Nueva Cita Médica</h4>
            </div>
            <div class="card-body">
                <asp:Label ID="lblMensaje" runat="server" CssClass="alert alert-danger" Visible="false" />
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="<%=txtFecha.ClientID %>" class="form-label">Fecha:</label>
                        <asp:TextBox ID="txtFecha" runat="server" TextMode="Date" CssClass="form-control" required="true" />
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="<%=txtHora.ClientID %>" class="form-label">Hora:</label>
                        <asp:TextBox ID="txtHora" runat="server" TextMode="Time" CssClass="form-control" required="true" />
                    </div>
                </div>
                <div class="mb-3">
                    <label for="<%=txtPrecio.ClientID %>" class="form-label">Precio (S/):</label>
                    <asp:TextBox ID="txtPrecio" runat="server" TextMode="Number" step="0.01" CssClass="form-control" required="true" />
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="<%=ddlEstado.ClientID %>" class="form-label">Estado:</label>
                        <asp:DropDownList ID="ddlEstado" runat="server" CssClass="form-select"></asp:DropDownList>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="<%=ddlModalidad.ClientID %>" class="form-label">Modalidad:</label>
                        <asp:DropDownList ID="ddlModalidad" runat="server" CssClass="form-select"></asp:DropDownList>
                    </div>
                </div>
                <div class="mb-3">
                    <label for="<%=ddlMedico.ClientID %>" class="form-label">Médico:</label>
                    <asp:DropDownList ID="ddlMedico" runat="server" CssClass="form-select" required="true"></asp:DropDownList>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="<%=txtIdConsultorio.ClientID %>" class="form-label">ID Consultorio:</label>
                        <asp:TextBox ID="txtIdConsultorio" runat="server" CssClass="form-control" required="true" />
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="<%=txtIdHistorial.ClientID %>" class="form-label">ID Historial:</label>
                        <asp:TextBox ID="txtIdHistorial" runat="server" CssClass="form-control" required="true"/>
                    </div>
                </div>
            </div>
            <div class="card-footer text-end">
                <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-secondary me-2" OnClick="btnCancelar_Click" CausesValidation="false" />
                <asp:Button ID="btnRegistrar" runat="server" Text="Registrar Cita" CssClass="btn btn-primary" OnClick="btnRegistrar_Click" />
            </div>
        </div>
    </div>
</asp:Content>