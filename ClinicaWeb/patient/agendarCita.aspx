<%@ Page Language="C#" MasterPageFile="~/patient/PacienteMaster.master" AutoEventWireup="true" CodeBehind="agendarCita.aspx.cs" Inherits="ClinicaWeb.patient.agendarCita" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

            <div class="dashboard-contenido">
                <div class="encabezado-dashboard">
                    <h1>Agendar Cita</h1>
                </div>

                <!-- Formulario para Agendar Cita -->
                <div class="form-agendar-cita">
                    <form class="form-cita">
                        <div class="campo-form">
                            <label for="medico">Seleccionar Médico</label>
                            <select id="medico" name="medico">
                                <option value="ana-garcia">Dra. Ana García - Cardiología</option>
                                <option value="carlos-ruiz">Dr. Carlos Ruiz - Traumatología</option>
                                <option value="maria-lopez">Dra. María López - Dermatología</option>
                            </select>
                        </div>

                        <div class="campo-form">
                            <label for="especialidad">Especialidad</label>
                            <select id="especialidad" name="especialidad">
                                <option value="cardiologia">Cardiología</option>
                                <option value="traumatologia">Traumatología</option>
                                <option value="dermatologia">Dermatología</option>
                            </select>
                        </div>

                        <div class="campo-form">
                            <label for="fecha">Fecha de la Cita</label>
                            <input type="date" id="fecha" name="fecha" required>
                        </div>

                        <div class="campo-form">
                            <label for="hora">Hora de la Cita</label>
                            <input type="time" id="hora" name="hora" required>
                        </div>

                        <div class="campo-form">
                            <label for="descripcion">Descripción</label>
                            <textarea id="descripcion" name="descripcion" rows="4" placeholder="Describe tu motivo de la consulta (opcional)"></textarea>
                        </div>

                        <div class="campo-form">
                            <button type="submit" class="btn-agendar">Agendar Cita</button>
                        </div>
                    </form>
                </div>
            </div>

<style>
.dropdown-perfil {
    position: relative;
    display: flex;
    align-items: center;
}
.btn-nombre-paciente {
    background: none;
    border: none;
    color: #333;
    font-size: 1rem;
    cursor: pointer;
    margin-left: 8px;
    display: flex;
    align-items: center;
}
.dropdown-content-perfil {
    display: none;
    position: absolute;
    top: 100%;
    right: 0;
    background: #fff;
    min-width: 160px;
    box-shadow: 0 8px 16px rgba(0,0,0,0.2);
    z-index: 1000;
    border-radius: 6px;
    overflow: hidden;
}
.dropdown-content-perfil a {
    color: #333;
    padding: 12px 16px;
    text-decoration: none;
    display: block;
    transition: background 0.2s;
}
.dropdown-content-perfil a:hover {
    background: #f1f1f1;
}
.dropdown-perfil.active .dropdown-content-perfil {
    display: block;
}
</style>
<script>
    function toggleDropdownPerfil() {
        const dropdown = document.getElementById('dropdownPerfil');
        const container = dropdown.parentElement;
        container.classList.toggle('active');
    }
    document.addEventListener('click', function (event) {
        const dropdown = document.getElementById('dropdownPerfil');
        if (!dropdown) return;
        const container = dropdown.parentElement;
        if (!container.contains(event.target)) {
            container.classList.remove('active');
        }
    });
</script>

</asp:Content>