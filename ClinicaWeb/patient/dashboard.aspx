<%@ Page Language="C#" MasterPageFile="~/patient/PacienteMaster.master" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="ClinicaWeb.patient.dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

            <div class="dashboard-contenido">
                <div class="encabezado-dashboard">
                    <h1>Bienvenido, <%: Session["NombrePaciente"] ?? "Paciente" %></h1>
                    <a class="btn-nueva-cita" href="agendarCita.aspx">
                        <i class="fas fa-plus"></i>
                        Nueva Cita
                    </a>
                </div>

                <!-- Próxima Cita -->
                <section class="seccion proxima-cita">
                    <h2>Tu Próxima Cita</h2>
                    <div class="cita-detalle">
                        <div class="info-cita-principal">
                            <div class="fecha-hora">
                                <i class="fas fa-calendar"></i>
                                <span>20 de Marzo, 2024</span>
                                <i class="fas fa-clock"></i>
                                <span>10:30 AM</span>
                            </div>
                            <h3>Consulta con Dra. Ana García</h3>
                            <p class="especialidad">Cardiología</p>
                            <p class="local"><i class="fas fa-hospital"></i> Clínica Central - Consultorio 302</p>
                        </div>
                        <div class="acciones-cita">
                            <button class="btn-cancelar">Cancelar Cita</button>
                            <button class="btn-reprogramar">Reprogramar</button>
                        </div>
                    </div>
                </section>

                <!-- Secciones de Gestión -->
                <div class="secciones-gestion">
                    <!-- Historial de Citas -->
                    <section class="seccion">
                        <h2>Historial de Citas</h2>
                        <div class="lista-citas">
                            <div class="cita-item">
                                <div class="fecha-cita">
                                    <span class="dia">15</span>
                                    <span class="mes">Mar</span>
                                </div>
                                <div class="info-cita">
                                    <h4>Dr. Carlos Ruiz</h4>
                                    <p>Control Post-operatorio</p>
                                    <span class="estado completada">Completada</span>
                                </div>
                            </div>
                            <div class="cita-item">
                                <div class="fecha-cita">
                                    <span class="dia">10</span>
                                    <span class="mes">Mar</span>
                                </div>
                                <div class="info-cita">
                                    <h4>Dra. María López</h4>
                                    <p>Consulta General</p>
                                    <span class="estado completada">Completada</span>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Médicos Frecuentes -->
                    <section class="seccion">
                        <h2>Mis Médicos</h2>
                        <div class="lista-medicos">
                            <div class="medico-item">
                                <img src="https://via.placeholder.com/60" alt="Médico">
                                <div class="info-medico">
                                    <h4>Dra. Ana García</h4>
                                    <p>Cardiología</p>
                                    <a class="btn-nueva-cita" href="agendarCita.aspx">
                                        <i class="fas fa-plus"></i>
                                        Nueva Cita
                                    </a>
                                </div>
                            </div>
                            <div class="medico-item">
                                <img src="https://via.placeholder.com/60" alt="Médico">
                                <div class="info-medico">
                                    <h4>Dr. Carlos Ruiz</h4>
                                    <p>Traumatología</p>
                                    <a class="btn-nueva-cita" href="agendarCita.aspx">
                                        <i class="fas fa-plus"></i>
                                        Nueva Cita
                                    </a>

                                </div>
                            </div>
                        </div>
                    </section>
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
        .dropdown-content-perfil a:hover {
            background: #f1f1f1;
        }
        .dropdown-link {
            color: #333;
            padding: 12px 16px;
            text-decoration: none;
            display: block;
            transition: background 0.2s;
            cursor: pointer;
        }
        .dropdown-link:hover {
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
        document.addEventListener('click', function(event) {
            const dropdown = document.getElementById('dropdownPerfil');
            if (!dropdown) return;
            const container = dropdown.parentElement;
            if (!container.contains(event.target)) {
                container.classList.remove('active');
            }
        });
        </script> 
</asp:Content>