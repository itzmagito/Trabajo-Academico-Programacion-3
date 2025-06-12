<%@ Page Language="C#" MasterPageFile="~/doctor/DoctorMaster.master" AutoEventWireup="true" CodeBehind="configuracionCuenta.aspx.cs" Inherits="ClinicaWeb.doctor.configuracionCuenta" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Configuración de Cuenta - NeoSalud</title>
    <link rel="stylesheet" href="../../styles.css">
    <link rel="stylesheet" href="../../styles/doctor.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <form id="form1" runat="server">
    <div class="contenedor-doctor">
        <main class="contenido-doctor">
            <div class="perfil-doctor">
                <div class="perfil-header">
                    <div class="info-perfil">
                        <h2>Configuración de Cuenta</h2>
                        <p>Actualiza tu correo electrónico y contraseña de acceso.</p>
                    </div>
                </div>
                <div class="formulario-configuracion">
                    <div class="form-grupo">
                        <label for="txtCorreo">Correo electrónico</label>
                        <asp:TextBox ID="txtCorreo" runat="server" CssClass="input-form" type="email" required="required" placeholder="Correo electrónico" />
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
        </main>
    </div>
    </form>
</body>
</html>
<style>
.formulario-configuracion {
    max-width: 400px;
    margin: 0 auto;
    padding: 2rem;
    background: #fff;
    border-radius: 10px;
    box-shadow: 0 4px 16px rgba(44,62,80,0.08);
}
.input-form {
    width: 100%;
    padding: 0.75rem;
    border: 1px solid var(--color-borde);
    border-radius: 0.5rem;
    font-size: 1rem;
    margin-bottom: 1rem;
}
.mensaje-resultado {
    display: block;
    margin-top: 1rem;
    font-size: 1rem;
    color: var(--color-principal);
    text-align: center;
}
</style> 