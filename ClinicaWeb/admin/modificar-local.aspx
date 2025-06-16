<%@ Page Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeBehind="modificar-local.aspx.cs" Inherits="ClinicaWeb.admin.modificar_local" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Modificar Local - NeoSalud
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="pagina-gestion">
        <div class="encabezado-gestion">
            <h1>Modificar Local</h1>
            <div class="acciones-gestion">
                <asp:LinkButton ID="btnGuardar" runat="server" CssClass="btn btn-principal" OnClick="btnGuardar_Click">
                    <i class="fas fa-save"></i> Guardar Cambios
                </asp:LinkButton>
                <asp:LinkButton ID="btnCancelar" runat="server" CssClass="btn btn-secundario" OnClick="btnCancelar_Click">
                    <i class="fas fa-times"></i> Cancelar
                </asp:LinkButton>
            </div>
        </div>

        <div class="formulario-gestion">
            <div class="grid-formulario">
                <asp:HiddenField ID="hfIdLocal" runat="server" />

                <div class="form-grupo">
                    <label for="txtDireccion">Dirección</label>
                    <asp:TextBox ID="txtDireccion" runat="server" CssClass="form-control" required></asp:TextBox>
                </div>

                <div class="form-grupo">
                    <label for="txtUbigeo">Ubigeo</label>
                    <asp:TextBox ID="txtUbigeo" runat="server" CssClass="form-control" required></asp:TextBox>
                </div>

                <asp:ScriptManager ID="ScriptManager1" runat="server" />
                <div class="form-grupo">
                    <label for="ddlDepartamento">Departamento</label>
                    <asp:UpdatePanel ID="upDepartamentoCiudad" runat="server">
                        <ContentTemplate>
                            <asp:DropDownList ID="ddlDepartamento" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDepartamento_SelectedIndexChanged" />
                            <br />
                            <label for="ddlCiudad">Ciudad</label>
                            <asp:DropDownList ID="ddlCiudad" runat="server" CssClass="form-control" />
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>

                <div class="form-grupo">
                    <label for="lstEspecialidades">Especialidades</label>
                    <asp:CheckBoxList ID="chkEspecialidades" runat="server" CssClass="form-check" RepeatLayout="Table" RepeatDirection="Vertical" />
                </div>

                <div class="form-grupo">
                    <label for="ddlEstado">Estado</label>
                    <asp:DropDownList ID="ddlEstado" runat="server" CssClass="form-control">
                        <asp:ListItem Text="Activo" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Inactivo" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
