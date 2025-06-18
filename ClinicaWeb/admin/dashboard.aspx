<%@ Page Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="ClinicaWeb.admin.dashboard" %>


<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Dashboard - NeoSalud
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
            <div class="dashboard-contenido">
                <!-- Métricas Principales -->
                <div class="grid-metricas">
                    <div class="tarjeta-metrica">
                        <div class="icono-metrica">
                            <i class="fas fa-calendar-check"></i>
                        </div>
                        <div class="info-metrica">
                            <h3>Citas Hoy</h3>
                            <div class="valor">24</div>
                            <div class="tendencia positiva">
                                <i class="fas fa-arrow-up"></i> 12% vs ayer
                            </div>
                        </div>
                    </div>
                    <div class="tarjeta-metrica">
                        <div class="icono-metrica">
                            <i class="fas fa-clock"></i>
                        </div>
                        <div class="info-metrica">
                            <h3>En Espera</h3>
                            <div class="valor">8</div>
                            <div class="tendencia negativa">
                                <i class="fas fa-arrow-up"></i> 3% vs ayer
                            </div>
                        </div>
                    </div>
                    <div class="tarjeta-metrica">
                        <div class="icono-metrica">
                            <i class="fas fa-check-circle"></i>
                        </div>
                        <div class="info-metrica">
                            <h3>Atendidos</h3>
                            <div class="valor">16</div>
                            <div class="tendencia positiva">
                                <i class="fas fa-arrow-up"></i> 8% vs ayer
                            </div>
                        </div>
                    </div>
                    <div class="tarjeta-metrica">
                        <div class="icono-metrica">
                            <i class="fas fa-calendar-alt"></i>
                        </div>
                        <div class="info-metrica">
                            <h3>Próxima Cita</h3>
                            <div class="valor">14:30</div>
                            <div class="tendencia">
                                Dr. García - Cardiología
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Secciones de Gestión -->
                <div class="secciones-gestion">
                    <!-- Últimas Citas -->
                    <div class="seccion">
                        <div class="seccion-header">
                            <h2>Últimas Citas</h2>
                            <div class="acciones-gestion">
                                <button class="btn-nuevo">
                                    <i class="fas fa-plus"></i> Nueva Cita
                                </button>
                                <button class="btn-filtro">
                                    <i class="fas fa-filter"></i>
                                </button>
                            </div>
                        </div>
                        <div class="seccion-contenido">
                            <div class="lista-citas">
                                <div class="cita-item">
                                    <div class="fecha-cita">
                                        <span class="dia">15</span>
                                        <span class="mes">Mar</span>
                                        <span class="hora">14:30</span>
                                    </div>
                                    <div class="info-cita">
                                        <div class="paciente-info">
                                            <h4>Juan Pérez</h4>
                                            <p>Consulta General</p>
                                            <div class="medico-info">
                                                <i class="fas fa-user-md"></i>
                                                <span>Dr. García</span>
                                            </div>
                                        </div>
                                        <div class="estado-cita">
                                            <span class="estado completada">Completada</span>
                                            <div class="acciones-cita">
                                                <button class="btn-accion" title="Ver Detalles">
                                                    <i class="fas fa-eye"></i>
                                                </button>
                                                <button class="btn-accion" title="Generar Reporte">
                                                    <i class="fas fa-file-medical"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="cita-item">
                                    <div class="fecha-cita">
                                        <span class="dia">15</span>
                                        <span class="mes">Mar</span>
                                        <span class="hora">15:00</span>
                                    </div>
                                    <div class="info-cita">
                                        <div class="paciente-info">
                                            <h4>María López</h4>
                                            <p>Control Rutina</p>
                                            <div class="medico-info">
                                                <i class="fas fa-user-md"></i>
                                                <span>Dra. Martínez</span>
                                            </div>
                                        </div>
                                        <div class="estado-cita">
                                            <span class="estado confirmada">Programada</span>
                                            <div class="acciones-cita">
                                                <button class="btn-accion" title="Ver Detalles">
                                                    <i class="fas fa-eye"></i>
                                                </button>
                                                <button class="btn-accion" title="Cancelar">
                                                    <i class="fas fa-times"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="cita-item">
                                    <div class="fecha-cita">
                                        <span class="dia">15</span>
                                        <span class="mes">Mar</span>
                                        <span class="hora">15:30</span>
                                    </div>
                                    <div class="info-cita">
                                        <div class="paciente-info">
                                            <h4>Carlos Ruiz</h4>
                                            <p>Revisión</p>
                                            <div class="medico-info">
                                                <i class="fas fa-user-md"></i>
                                                <span>Dr. Sánchez</span>
                                            </div>
                                        </div>
                                        <div class="estado-cita">
                                            <span class="estado completada">Completada</span>
                                            <div class="acciones-cita">
                                                <button class="btn-accion" title="Ver Detalles">
                                                    <i class="fas fa-eye"></i>
                                                </button>
                                                <button class="btn-accion" title="Generar Reporte">
                                                    <i class="fas fa-file-medical"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Horarios Pendientes -->
                    <div class="seccion">
                        <div class="seccion-header">
                            <h2>Horarios Pendientes</h2>
                        </div>
                        <div class="seccion-contenido">
                            <div class="lista-horarios">
                                <asp:Repeater ID="rptHorarios" runat="server">
                                    <ItemTemplate>
                                        <div class="horario-item">
                                            <div class="info-horario">
                                                <h4><%# Eval("Nombre") %></h4>
                                                <p><%# Eval("Especialidad") %></p>
                                                <span class="estado pendiente"><%# Eval("Pendientes") %> horarios por revisar</span>
                                            </div>
                                            <asp:Button runat="server" CssClass="btn-accion3"
                                                CommandName="VerDisponibilidades"
                                                CommandArgument='<%# Eval("CodigoMedico") + "|" + Eval("Nombre") %>'
                                                Text='Gestionar Horarios' />
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<!-- Modal de Disponibilidades -->
<div class="modal fade" id="modalDisponibilidades" tabindex="-1" aria-labelledby="modalDisponibilidadesLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="modalDisponibilidadesLabel">Disponibilidades de <span id="nombreMedicoModal"></span></h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
      </div>
      <div class="modal-body">
        <asp:Repeater ID="rptDisponibilidades" runat="server">
          <HeaderTemplate>
            <table class="table">
              <thead>
                <tr>
                  <th>Día</th>
                  <th>Hora Inicio</th>
                  <th>Hora Fin</th>
                  <th>Estado</th>
                  <th>Acción</th>
                </tr>
              </thead>
              <tbody>
          </HeaderTemplate>
          <ItemTemplate>
            <tr>
                <td><%# Eval("dia")%></td>
                <td><%# ((DateTime)Eval("horaInicio")).ToString("HH:mm") %></td>
                <td><%# ((DateTime)Eval("horaFin")).ToString("HH:mm") %></td>
              <td>
                <%# (bool)Eval("activo") ? "Activo" : "Inactivo" %>
              </td>
              <td>
                <asp:Button runat="server" ID="btnCambiarEstado"
                    CssClass="btn btn-sm"
                    Text='<%# (bool)Eval("activo") ? "Inactivar" : "Activar" %>'
                    CommandName="CambiarEstado"
                    CommandArgument='<%# Eval("idDisponibilidad") %>'/>
              </td>
            </tr>
          </ItemTemplate>
          <FooterTemplate>
              </tbody>
            </table>
          </FooterTemplate>
        </asp:Repeater>
      </div>
    </div>
  </div>
</div>
</asp:Content>

