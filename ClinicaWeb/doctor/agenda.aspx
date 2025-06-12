<%@ Page Language="C#" MasterPageFile="~/doctor/DoctorMaster.master" AutoEventWireup="true" CodeBehind="agenda.aspx.cs" Inherits="ClinicaWeb.doctor.agenda" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dashboard-contenido">
        <div class="encabezado-dashboard">
            <h1>Mi Agenda</h1>
            <div class="acciones-agenda">
                <button class="btn-nueva-cita">
                    <i class="fas fa-plus"></i>
                    Nueva Cita
                </button>
                <button class="btn-exportar">
                    <i class="fas fa-download"></i>
                    Exportar Agenda
                </button>
            </div>
        </div>

        <!-- Filtros -->
        <div class="filtros-agenda">
            <div class="busqueda-agenda">
                <i class="fas fa-search"></i>
                <input type="text" placeholder="Buscar por paciente o motivo...">
            </div>
            <div class="filtros-estado">
                <button class="btn-filtro activo">Todas</button>
                <button class="btn-filtro">Confirmadas</button>
                <button class="btn-filtro">En Espera</button>
                <button class="btn-filtro">Completadas</button>
            </div>
        </div>

        <!-- Vista de Agenda -->
        <div class="vista-agenda">
            <!-- Selector de Mes -->
            <div class="mes-selector">
                <button class="btn-mes"><i class="fas fa-chevron-left"></i></button>
                <h2>Marzo 2024</h2>
                <button class="btn-mes"><i class="fas fa-chevron-right"></i></button>
            </div>

            <!-- Calendario y Lista de Citas -->
            <div class="grid-agenda">
                <!-- Calendario -->
                <div class="calendario">
                    <div class="dias-semana">
                        <span>Lun</span>
                        <span>Mar</span>
                        <span>Mié</span>
                        <span>Jue</span>
                        <span>Vie</span>
                        <span>Sáb</span>
                        <span>Dom</span>
                    </div>
                    <div class="dias-mes">
                        <div class="dia-mes inactivo">26</div>
                        <div class="dia-mes inactivo">27</div>
                        <div class="dia-mes inactivo">28</div>
                        <div class="dia-mes">1</div>
                        <div class="dia-mes">2</div>
                        <div class="dia-mes">3</div>
                        <div class="dia-mes">4</div>
                        <div class="dia-mes activo">18</div>
                        <div class="dia-mes">19</div>
                        <div class="dia-mes">20</div>
                        <!-- ... -->
                    </div>
                </div>

                <!-- Lista de Citas -->
                <div class="lista-citas-dia">
                    <h3>Citas del 18 de Marzo</h3>
                    <div class="citas-horario">
                        <div class="cita-item">
                            <div class="hora-cita">09:00</div>
                            <div class="info-cita">
                                <div class="paciente-cita">
                                    <img src="https://via.placeholder.com/40" alt="Paciente">
                                    <div>
                                        <h4>Juan Pérez</h4>
                                        <p>Consulta General</p>
                                    </div>
                                </div>
                                <div class="estado-cita">
                                    <span class="estado atendido">Atendido</span>
                                    <div class="acciones-cita">
                                        <button class="btn-ver-historial">Ver Historial</button>
                                        <button class="btn-notas">Agregar Notas</button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Más citas... -->
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
