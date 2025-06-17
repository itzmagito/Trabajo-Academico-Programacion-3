<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="agregar-medico.aspx.cs" Inherits="ClinicaWeb.admin.agregar_medico" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8" />
    <title>Agregar Médico</title>
    <link rel="stylesheet" href="../../styles.css" />
    <link rel="stylesheet" href="../../styles/admin.css" />
    <link rel="stylesheet" href="../../styles/medicos.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="contenedor-admin">
            <main class="contenido-principal">
                <div class="pagina-gestion">
                    <div class="encabezado-gestion">
                        <h1>Agregar Médico</h1>
                    </div>
                    <div class="tarjeta-gestion" style="max-width: 600px; margin: 0 auto;">
                        <div class="tarjeta-contenido">
                            <div class="info-basica">
                                <label for="txtCodigoMedico">Código de Médico</label>
                                <asp:TextBox ID="txtCodigoMedico" runat="server" CssClass="input" />

                                <label for="txtNombre">Nombre</label>
                                <asp:TextBox ID="txtNombre" runat="server" CssClass="input" />

                                <label for="txtPrimerApellido">Primer Apellido</label>
                                <asp:TextBox ID="txtPrimerApellido" runat="server" CssClass="input" />

                                <label for="txtSegundoApellido">Segundo Apellido</label>
                                <asp:TextBox ID="txtSegundoApellido" runat="server" CssClass="input" />

                                <label for="txtTelefono">Teléfono</label>
                                <asp:TextBox ID="txtTelefono" runat="server" CssClass="input" />

                                <label for="txtDireccion">Dirección</label>
                                <asp:TextBox ID="txtDireccion" runat="server" CssClass="input" />

                                <label for="txtEmail">Email</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="input" />

                                <label for="ddlSexo">Sexo</label>
                                <asp:DropDownList ID="ddlSexo" runat="server" CssClass="input">
                                    <asp:ListItem Text="Masculino" Value="M" />
                                    <asp:ListItem Text="Femenino" Value="F" />
                                </asp:DropDownList>

                                <label>Fecha de Nacimiento</label>
                                <div style="display: flex; gap: 8px;">
                                    <asp:DropDownList ID="ddlAnio" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlAnio_SelectedIndexChanged" CssClass="input" />
                                    <asp:DropDownList ID="ddlMes" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlMes_SelectedIndexChanged" CssClass="input">
                                        <asp:ListItem Text="Mes" Value="" />
                                        <asp:ListItem Text="01" Value="1" />
                                        <asp:ListItem Text="02" Value="2" />
                                        <asp:ListItem Text="03" Value="3" />
                                        <asp:ListItem Text="04" Value="4" />
                                        <asp:ListItem Text="05" Value="5" />
                                        <asp:ListItem Text="06" Value="6" />
                                        <asp:ListItem Text="07" Value="7" />
                                        <asp:ListItem Text="08" Value="8" />
                                        <asp:ListItem Text="09" Value="9" />
                                        <asp:ListItem Text="10" Value="10" />
                                        <asp:ListItem Text="11" Value="11" />
                                        <asp:ListItem Text="12" Value="12" />
                                    </asp:DropDownList>
                                    <asp:DropDownList ID="ddlDia" runat="server" CssClass="input" />
                                </div>

                                <label for="ddlEspecialidad">Especialidad</label>
                                <asp:DropDownList ID="ddlEspecialidad" runat="server" CssClass="input" />

                                <label for="txtNumeroColegiatura">Número de Colegiatura</label>
                                <asp:TextBox ID="txtNumeroColegiatura" runat="server" CssClass="input" />
                            </div>
                            <div style="margin-top:2rem; display:flex; gap:1rem;">
                                <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn" OnClick="btnGuardar_Click" />
                                <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn" OnClick="btnCancelar_Click" CausesValidation="False"/>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </form>
</body>
</html>
