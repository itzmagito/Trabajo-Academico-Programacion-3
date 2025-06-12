<%@ Page Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeBehind="nuevo-local.aspx.cs" Inherits="ClinicaWeb.admin.nuevo_local" %>


<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Nuevo Local - NeoSalud
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">


                <div class="pagina-gestion">
                    <!-- Encabezado de la página -->
                    <div class="encabezado-gestion">
                        <h1>Nuevo Local</h1>
                        <div class="acciones-gestion">
                            <asp:LinkButton ID="btnGuardar" runat="server" CssClass="btn btn-principal" OnClick="btnGuardar_Click">
                            <i class="fas fa-save"></i> Guardar
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnCancelar" runat="server" CssClass="btn btn-secundario" OnClick="btnCancelar_Click">
                            <i class="fas fa-times"></i> Cancelar
                            </asp:LinkButton>
                        </div>
                    </div>

                    <!-- Formulario -->
                    <div class="formulario-gestion">
                        <div class="grid-formulario">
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
                                        <asp:DropDownList ID="ddlDepartamento" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDepartamento_SelectedIndexChanged">
                                            <asp:ListItem Text="Seleccione un departamento" Value="" />
                                        </asp:DropDownList>
                                        <br />
                                        <label for="ddlCiudad">Ciudad</label>
                                        <asp:DropDownList ID="ddlCiudad" runat="server" CssClass="form-control">
                                            <asp:ListItem Text="Seleccione una ciudad" Value=""></asp:ListItem>
                                        </asp:DropDownList>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                            <div class="form-grupo">
                                <label for="lstEspecialidades">Especialidades</label>
                                <asp:ListBox ID="lstEspecialidades" runat="server" CssClass="form-control listbox-especialidades" SelectionMode="Multiple" Rows="5"></asp:ListBox>
                                <small class="form-text text-muted">Mantenga presionado Ctrl para seleccionar múltiples especialidades</small>
                            </div>
                            <div class="form-grupo">
                                <label for="ddlEstado">Estado</label>
                                <asp:DropDownList ID="ddlEstado" runat="server" CssClass="form-control">
                                    <asp:ListItem Text="Activo" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="No Activo" Value="0"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                    </div>
                </div>
</asp:Content>