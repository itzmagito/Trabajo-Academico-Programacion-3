<%@ Page Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeBehind="ModificarPersona.aspx.cs" Inherits="ClinicaWeb.admin.ModificarPersona" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Modificar Persona - NeoSalud
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="registro-persona-container">
        <div class="registro-persona-card">
            <div class="registro-persona-header">
                <div class="header-content">
                    <div class="admin-info-header">
                        <div class="admin-avatar-header">
                            <asp:Image ID="imgAdminFoto" runat="server" CssClass="admin-foto" />
                            <div class="admin-avatar-placeholder" id="adminAvatarPlaceholder">
                                <i class="fas fa-user-edit"></i>
                            </div>
                        </div>
                        <div class="admin-details-header">
                            <h3 id="adminName">Modificar Persona</h3>
                            <span id="adminRole">Sistema NeoSalud</span>
                        </div>
                    </div>
                    <div class="registro-persona-icon">
                        <i class="fas fa-user-edit"></i>
                    </div>
                </div>
                <div class="registro-persona-title">
                    <h2>Modificar Persona</h2>
                    <p>Actualice los datos de la persona según su rol</p>
                </div>
            </div>

            <div class="registro-persona-content">

                <!-- FORMULARIO embebido completo -->
                <div class="form-section">
                    <div class="section-header">
                        <i class="fas fa-user"></i>
                        <h3>Datos Personales</h3>
                    </div>

                    <div class="form-grid">
                        <div class="form-group">
                            <label for="txtDocIdentidad"><i class="fas fa-id-card"></i> Documento de Identidad</label>
                            <asp:TextBox ID="txtDocIdentidad" runat="server" CssClass="form-input" ReadOnly="true" />
                        </div>

                        <div class="form-group">
                            <label for="txtNombre"><i class="fas fa-user"></i> Nombre</label>
                            <asp:TextBox ID="txtNombre" runat="server" CssClass="form-input" />
                        </div>

                        <div class="form-group">
                            <label for="txtPrimerApellido"><i class="fas fa-user"></i> Primer Apellido</label>
                            <asp:TextBox ID="txtPrimerApellido" runat="server" CssClass="form-input" />
                        </div>

                        <div class="form-group">
                            <label for="txtSegundoApellido"><i class="fas fa-user"></i> Segundo Apellido</label>
                            <asp:TextBox ID="txtSegundoApellido" runat="server" CssClass="form-input" />
                        </div>

                        <div class="form-group">
                            <label for="txtTelefono"><i class="fas fa-phone"></i> Teléfono</label>
                            <asp:TextBox ID="txtTelefono" runat="server" CssClass="form-input" />
                        </div>

                        <div class="form-group">
                            <label for="txtDireccion"><i class="fas fa-map-marker-alt"></i> Dirección</label>
                            <asp:TextBox ID="txtDireccion" runat="server" CssClass="form-input" />
                        </div>

                        <div class="form-group">
                            <label for="txtEmail"><i class="fas fa-envelope"></i> Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" />
                        </div>

                        <div class="form-group">
                            <label for="txtFechaNacimiento"><i class="fas fa-calendar"></i> Fecha de Nacimiento</label>
                            <asp:TextBox ID="txtFechaNacimiento" runat="server" CssClass="form-input" type="date" />
                        </div>

                        <div class="form-group">
                            <label for="ddlSexo"><i class="fas fa-venus-mars"></i> Sexo</label>
                            <asp:DropDownList ID="ddlSexo" runat="server" CssClass="form-select">
                                <asp:ListItem Value="">Seleccione sexo</asp:ListItem>
                                <asp:ListItem Value="M">Masculino</asp:ListItem>
                                <asp:ListItem Value="F">Femenino</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label for="ddlDepartamento"><i class="fas fa-map"></i> Departamento</label>
                            <asp:DropDownList ID="ddlDepartamento" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlDepartamento_SelectedIndexChanged" />
                        </div>

                        <div class="form-group">
                            <label for="ddlCiudad"><i class="fas fa-city"></i> Ciudad</label>
                            <asp:DropDownList ID="ddlCiudad" runat="server" CssClass="form-select" />
                        </div>

                        <div class="form-group full-width">
                            <label for="fileFoto"><i class="fas fa-camera"></i> Foto</label>
                            <asp:FileUpload ID="fileFoto" runat="server" CssClass="form-control" />
                        </div>
                    </div>
                </div>

                <!-- PACIENTE -->
                <asp:Panel ID="pnlPaciente" runat="server" CssClass="form-section" Visible="false">
                    <div class="section-header"><i class="fas fa-heartbeat"></i><h3>Datos de Paciente</h3></div>
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="ddlTipoSangre"><i class="fas fa-tint"></i> Tipo de Sangre</label>
                            <asp:DropDownList ID="ddlTipoSangre" runat="server" CssClass="form-select" />
                        </div>
                        <div class="form-group">
                            <label for="txtPeso"><i class="fas fa-weight"></i> Peso (kg)</label>
                            <asp:TextBox ID="txtPeso" runat="server" CssClass="form-input" />
                        </div>
                        <div class="form-group">
                            <label for="txtAltura"><i class="fas fa-ruler-vertical"></i> Altura (m)</label>
                            <asp:TextBox ID="txtAltura" runat="server" CssClass="form-input" />
                        </div>
                    </div>
                </asp:Panel>

                <!-- MEDICO -->
                <asp:Panel ID="pnlMedico" runat="server" CssClass="form-section" Visible="false">
                    <div class="section-header"><i class="fas fa-user-md"></i><h3>Datos de Médico</h3></div>
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="txtNumeroColegiatura"><i class="fas fa-certificate"></i> Nº Colegiatura</label>
                            <asp:TextBox ID="txtNumeroColegiatura" runat="server" CssClass="form-input" />
                        </div>
                        <div class="form-group">
                            <label for="ddlEspecialidad"><i class="fas fa-stethoscope"></i> Especialidad</label>
                            <asp:DropDownList ID="ddlEspecialidad" runat="server" CssClass="form-select" />
                        </div>
                    </div>
                </asp:Panel>

                <!-- ADMINISTRADOR -->
                <asp:Panel ID="pnlAdministrador" runat="server" CssClass="form-section" Visible="false">
                    <div class="section-header"><i class="fas fa-user-shield"></i><h3>Datos de Administrador</h3></div>
                    <div class="admin-info">
                        <i class="fas fa-info-circle"></i>
                        <p>No se requieren campos adicionales para el administrador.</p>
                    </div>
                </asp:Panel>

                <!-- ACCIONES -->
                <div class="form-actions">
                    <asp:Button ID="btnCancelar" runat="server" CssClass="btn-cancel" Text="Cancelar" OnClick="btnCancelar_Click" />
                    <asp:Button ID="btnGuardar" runat="server" CssClass="btn-save" Text="Guardar Cambios" OnClick="btnGuardar_Click" />
                </div>

                <asp:Label ID="lblMensaje" runat="server" CssClass="message-result" />
            </div>
        </div>
    </div>
</asp:Content>
