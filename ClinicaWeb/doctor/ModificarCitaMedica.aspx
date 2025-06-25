<%@ Page Title="Modificar Cita Médica" Language="C#" MasterPageFile="~/doctor/DoctorMaster.Master" AutoEventWireup="true" CodeBehind="ModificarCitaMedica.aspx.cs" Inherits="ClinicaWeb.doctor.ModificarCitaMedica" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Modificar Cita - NeoSalud
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
           <asp:Panel ID="pnlFormulario" runat="server">
                <div class="card shadow-sm" style="max-width: 700px; margin: auto;">
                    <div class="card-header">
                        <h4 class="mb-0">Modificar Cita Médica</h4>
                    </div>
                    <div class="card-body">
                        <asp:Label ID="lblMensaje" runat="server" CssClass="alert alert-danger" Visible="false" />
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Fecha:</label>
                                <asp:TextBox ID="txtFecha" runat="server" TextMode="Date" CssClass="form-control" />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Hora:</label>
                                <asp:TextBox ID="txtHora" runat="server" TextMode="Time" CssClass="form-control" />
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Precio (S/):</label>
                            <asp:TextBox ID="txtPrecio" runat="server" CssClass="form-control" />
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Estado:</label>
                                <asp:DropDownList ID="ddlEstado" runat="server" CssClass="form-select" />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Modalidad:</label>
                                <asp:DropDownList ID="ddlModalidad" runat="server" CssClass="form-select" />
                            </div>
                        </div>


                        <div class="mb-3">
                            <label class="form-label">Paciente (Código):</label>
                            <asp:TextBox ID="txtCodigoPaciente" runat="server" CssClass="form-control" ReadOnly="true" />
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">ID Consultorio:</label>
                                <asp:TextBox ID="txtIdConsultorio" runat="server" CssClass="form-control" ReadOnly="true" />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">ID Historial Clínico:</label>
                                <asp:TextBox ID="txtIdHistorial" runat="server" CssClass="form-control" ReadOnly="true" />
                            </div>
                        </div>


                        <div class="mb-3">
                            <label class="form-label">Médico:</label>
                            <asp:DropDownList ID="ddlMedico" runat="server" CssClass="form-select" />
                        </div>
                        <div class="mb-3 form-check">
                            <asp:CheckBox ID="chkActivo" runat="server" CssClass="form-check-input" />
                            <label class="form-check-label" for="<%=chkActivo.ClientID %>">Cita Activa</label>
                        </div>
                    </div>
                    <div class="card-footer text-end">
                        <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-secondary me-2" OnClick="btnCancelar_Click" CausesValidation="false" />
                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar Cambios" CssClass="btn btn-primary" OnClick="btnGuardar_Click" />
                    </div>
                </div>
            </asp:Panel>
    </div>
</asp:Content>