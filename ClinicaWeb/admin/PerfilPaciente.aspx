<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PerfilPaciente.aspx.cs" Inherits="ClinicaWeb.admin.paciente_perfil" MasterPageFile="~/admin/AdminMaster.master" %>


<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="card shadow rounded-4 mx-auto" style="max-width: 700px;">
            <div class="card-body p-4">
                <h3 class="card-title text-center mb-4">Perfil del Paciente</h3>
                <div class="mb-3">
                    <strong>Nombre completo:</strong>
                    <asp:Label ID="lblNombreCompleto" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Código (DNI):</strong>
                    <asp:Label ID="lblCodigo" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Email:</strong>
                    <asp:Label ID="lblEmail" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Teléfono:</strong>
                    <asp:Label ID="lblTelefono" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Dirección:</strong>
                    <asp:Label ID="lblDireccion" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Género:</strong>
                    <asp:Label ID="lblGenero" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Fecha de nacimiento:</strong>
                    <asp:Label ID="lblFechaNacimiento" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Ciudad:</strong>
                    <asp:Label ID="lblCiudad" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Departamento:</strong>
                    <asp:Label ID="lblDepartamento" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Tipo de sangre:</strong>
                    <asp:Label ID="lblTipoSangre" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Peso:</strong>
                    <asp:Label ID="lblPeso" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Altura:</strong>
                    <asp:Label ID="lblAltura" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="mb-3">
                    <strong>Estado:</strong>
                    <asp:Label ID="lblEstado" runat="server" CssClass="d-block"></asp:Label>
                </div>
                <div class="text-center mt-4">
                    <asp:Button ID="btnRegresar" runat="server" Text="Regresar" CssClass="btn btn-secondary me-2" OnClick="btnRegresar_Click" />
                    <asp:Button ID="btnEditar" runat="server" Text="Editar" CssClass="btn btn-warning me-2" OnClick="btnEditar_Click" />
                    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" CssClass="btn btn-danger" OnClick="btnEliminar_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
