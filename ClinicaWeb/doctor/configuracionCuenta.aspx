<%@ Page Language="C#" MasterPageFile="~/doctor/DoctorMaster.master" AutoEventWireup="true" CodeBehind="configuracionCuenta.aspx.cs" Inherits="ClinicaWeb.doctor.configuracionCuenta" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="contenedor-configuracion">
        <div class="perfil-doctor">
            <div class="perfil-header">
                <div class="info-perfil">
                    <h2>Configuración de Cuenta</h2>
                    <p>Actualiza tu usuername y contraseña de acceso.</p>
                </div>
            </div>
            <div class="formulario-configuracion">
                <div class="form-grupo">
                    <label for="txtCorreo">Username</label>
                    <asp:TextBox ID="txtCorreo" runat="server" CssClass="input-form" type="email" required="required" placeholder="Username" />
                </div>
                <div class="form-grupo">
                    <label for="txtPasswordActual">Contraseña actual</label>
                    <asp:TextBox ID="txtPasswordActual" runat="server" CssClass="input-form" TextMode="Password" required="required" placeholder="Contraseña actual" />
                </div>
                <div class="form-grupo">
                    <label for="txtPasswordNueva">Nueva contraseña</label>
                    <asp:TextBox ID="txtPasswordNueva" runat="server" CssClass="input-form" TextMode="Password" required="required" placeholder="Nueva contraseña" />
                </div>
                <div class="form-grupo">
                    <label for="txtPasswordConfirmar">Confirmar nueva contraseña</label>
                    <asp:TextBox ID="txtPasswordConfirmar" runat="server" CssClass="input-form" TextMode="Password" required="required" placeholder="Confirmar nueva contraseña" />
                </div>
                <asp:Button ID="btnGuardar" runat="server" CssClass="btn-guardar" Text="Guardar Cambios" OnClick="btnGuardar_Click" />
                <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje-resultado" />
            </div>
        </div>
    </div>

    <style>
    .contenedor-configuracion {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: calc(100vh - 100px);
        padding: 2rem;
        background-color: #f8f9fa;
    }

    .perfil-doctor {
        width: 100%;
        max-width: 600px;
        background: #fff;
        border-radius: 15px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        overflow: hidden;
    }

    .perfil-header {
        background: var(--color-principal);
        padding: 2rem;
        color: white;
        text-align: center;
    }

    .perfil-header h2 {
        margin: 0;
        font-size: 1.8rem;
        font-weight: 600;
    }

    .perfil-header p {
        margin: 0.5rem 0 0;
        opacity: 0.9;
    }

    .formulario-configuracion {
        padding: 2rem;
    }

    .form-grupo {
        margin-bottom: 1.5rem;
    }

    .form-grupo label {
        display: block;
        margin-bottom: 0.5rem;
        font-weight: 500;
        color: #333;
    }

    .input-form {
        width: 100%;
        padding: 0.75rem 1rem;
        border: 1px solid #ddd;
        border-radius: 8px;
        font-size: 1rem;
        transition: border-color 0.3s, box-shadow 0.3s;
    }

    .input-form:focus {
        border-color: var(--color-principal);
        box-shadow: 0 0 0 3px rgba(var(--color-principal-rgb), 0.1);
        outline: none;
    }

    .btn-guardar {
        width: 100%;
        padding: 0.75rem;
        background: var(--color-principal);
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 1rem;
        font-weight: 500;
        cursor: pointer;
        transition: background-color 0.3s;
    }

    .btn-guardar:hover {
        background: var(--color-principal-hover);
    }

    .mensaje-resultado {
        display: block;
        margin-top: 1rem;
        padding: 0.75rem;
        border-radius: 8px;
        text-align: center;
        font-weight: 500;
    }

    .mensaje-resultado.success {
        background-color: #d4edda;
        color: #155724;
        border: 1px solid #c3e6cb;
    }

    .mensaje-resultado.error {
        background-color: #f8d7da;
        color: #721c24;
        border: 1px solid #f5c6cb;
    }
    </style>
</asp:Content>