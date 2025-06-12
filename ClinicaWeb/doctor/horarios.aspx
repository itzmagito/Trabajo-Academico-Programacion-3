<%@ Page Language="C#" MasterPageFile="~/doctor/DoctorMaster.master" AutoEventWireup="true" CodeBehind="horarios.aspx.cs" Inherits="ClinicaWeb.doctor.horarios" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dashboard-contenido">
        <div class="encabezado-dashboard">
            <h1>Mis Horarios</h1>
            <div class="acciones-horarios">
                <button class="btn-publicar">
                    <i class="fas fa-globe"></i>
                    Publicar Disponibilidad
                </button>
            </div>
        </div>

        <!-- Barra de búsqueda -->
        <div class="barra-busqueda">
            <div class="buscador">
                <i class="fas fa-search"></i>
                <asp:TextBox ID="txtBuscar" runat="server" placeholder="Buscar hora..." CssClass="input-buscar" AutoPostBack="true" OnTextChanged="txtBuscar_TextChanged" />
            </div>
        </div>

        <!-- Configuración de Horarios -->
        <div class="configuracion-horarios">
            <!-- Horario Regular -->
            <section class="seccion-horario">
                <h2>Horario Regular</h2>
                <div class="grid-horario">
                    <!-- Lunes -->
                    <div class="dia-horario">
                        <h3>Lunes</h3>
                        <div class="horario-dia">
                            <div class="turno">
                                <div class="turno-header">
                                    <span class="estado-turno activo">Activo</span>
                                    <button class="btn-toggle"><i class="fas fa-toggle-on"></i></button>
                                </div>
                                <div class="horas-turno">
                                    <div class="hora-item">
                                        <label>Inicio</label>
                                        <input type="time" value="09:00">
                                    </div>
                                    <div class="hora-item">
                                        <label>Fin</label>
                                        <input type="time" value="17:00">
                                    </div>
                                </div>
                                <div class="duracion-cita">
                                    <label>Duración de Cita</label>
                                    <select>
                                        <option>15 minutos</option>
                                        <option selected>30 minutos</option>
                                        <option>45 minutos</option>
                                        <option>1 hora</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Martes -->
                    <div class="dia-horario">
                        <h3>Martes</h3>
                        <div class="horario-dia">
                            <div class="turno">
                                <div class="turno-header">
                                    <span class="estado-turno activo">Activo</span>
                                    <button class="btn-toggle"><i class="fas fa-toggle-on"></i></button>
                                </div>
                                <div class="horas-turno">
                                    <div class="hora-item">
                                        <label>Inicio</label>
                                        <input type="time" value="09:00">
                                    </div>
                                    <div class="hora-item">
                                        <label>Fin</label>
                                        <input type="time" value="17:00">
                                    </div>
                                </div>
                                <div class="duracion-cita">
                                    <label>Duración de Cita</label>
                                    <select>
                                        <option>15 minutos</option>
                                        <option selected>30 minutos</option>
                                        <option>45 minutos</option>
                                        <option>1 hora</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Miércoles -->
                    <div class="dia-horario">
                        <h3>Miércoles</h3>
                        <div class="horario-dia">
                            <div class="turno">
                                <div class="turno-header">
                                    <span class="estado-turno inactivo">Inactivo</span>
                                    <button class="btn-toggle"><i class="fas fa-toggle-off"></i></button>
                                </div>
                                <div class="horas-turno deshabilitado">
                                    <div class="hora-item">
                                        <label>Inicio</label>
                                        <input type="time" value="09:00" disabled>
                                    </div>
                                    <div class="hora-item">
                                        <label>Fin</label>
                                        <input type="time" value="17:00" disabled>
                                    </div>
                                </div>
                                <div class="duracion-cita deshabilitado">
                                    <label>Duración de Cita</label>
                                    <select disabled>
                                        <option>15 minutos</option>
                                        <option selected>30 minutos</option>
                                        <option>45 minutos</option>
                                        <option>1 hora</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Jueves -->
                    <div class="dia-horario">
                        <h3>Jueves</h3>
                        <div class="horario-dia">
                            <div class="turno">
                                <div class="turno-header">
                                    <span class="estado-turno activo">Activo</span>
                                    <button class="btn-toggle"><i class="fas fa-toggle-on"></i></button>
                                </div>
                                <div class="horas-turno">
                                    <div class="hora-item">
                                        <label>Inicio</label>
                                        <input type="time" value="09:00">
                                    </div>
                                    <div class="hora-item">
                                        <label>Fin</label>
                                        <input type="time" value="17:00">
                                    </div>
                                </div>
                                <div class="duracion-cita">
                                    <label>Duración de Cita</label>
                                    <select>
                                        <option>15 minutos</option>
                                        <option selected>30 minutos</option>
                                        <option>45 minutos</option>
                                        <option>1 hora</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Viernes -->
                    <div class="dia-horario">
                        <h3>Viernes</h3>
                        <div class="horario-dia">
                            <div class="turno">
                                <div class="turno-header">
                                    <span class="estado-turno activo">Activo</span>
                                    <button class="btn-toggle"><i class="fas fa-toggle-on"></i></button>
                                </div>
                                <div class="horas-turno">
                                    <div class="hora-item">
                                        <label>Inicio</label>
                                        <input type="time" value="09:00">
                                    </div>
                                    <div class="hora-item">
                                        <label>Fin</label>
                                        <input type="time" value="17:00">
                                    </div>
                                </div>
                                <div class="duracion-cita">
                                    <label>Duración de Cita</label>
                                    <select>
                                        <option>15 minutos</option>
                                        <option selected>30 minutos</option>
                                        <option>45 minutos</option>
                                        <option>1 hora</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Excepciones -->
            <section class="seccion-excepciones">
                <h2>Excepciones</h2>
                <div class="lista-excepciones">
                    <div class="excepcion-item">
                        <div class="fecha-excepcion">
                            <i class="fas fa-calendar"></i>
                            <span>25 de Marzo, 2024</span>
                        </div>
                        <div class="motivo-excepcion">
                            <i class="fas fa-info-circle"></i>
                            <span>Día Festivo - No hay atención</span>
                        </div>
                        <button class="btn-eliminar"><i class="fas fa-trash"></i></button>
                    </div>
                    <div class="excepcion-item">
                        <div class="fecha-excepcion">
                            <i class="fas fa-calendar"></i>
                            <span>28 de Marzo, 2024</span>
                        </div>
                        <div class="motivo-excepcion">
                            <i class="fas fa-clock"></i>
                            <span>Horario Especial: 10:00 - 14:00</span>
                        </div>
                        <button class="btn-eliminar"><i class="fas fa-trash"></i></button>
                    </div>
                </div>
                <button class="btn-agregar-excepcion">
                    <i class="fas fa-plus"></i>
                    Agregar Excepción
                </button>
            </section>
        </div>
    </div>

    <style>
    .dashboard-contenido {
        padding: 2rem;
    }
    .encabezado-dashboard {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
    }
    .barra-busqueda {
        margin-bottom: 2rem;
    }
    .buscador {
        position: relative;
        max-width: 400px;
    }
    .buscador i {
        position: absolute;
        left: 12px;
        top: 50%;
        transform: translateY(-50%);
        color: #666;
    }
    .input-buscar {
        width: 100%;
        padding: 12px 12px 12px 40px;
        border: 1px solid #ddd;
        border-radius: 8px;
        font-size: 1rem;
        transition: border-color 0.3s;
    }
    .input-buscar:focus {
        outline: none;
        border-color: #4a90e2;
    }
    .configuracion-horarios {
        background: #fff;
        border-radius: 12px;
        padding: 2rem;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    </style>

    <script>
    function toggleDropdownPerfilDoctor(btn) {
        const container = btn.parentElement;
        container.classList.toggle('active');
    }
    document.addEventListener('click', function(event) {
        document.querySelectorAll('.dropdown-perfil-doctor.active').forEach(function(container) {
            if (!container.contains(event.target)) {
                container.classList.remove('active');
            }
        });
    });
    </script>
</asp:Content>