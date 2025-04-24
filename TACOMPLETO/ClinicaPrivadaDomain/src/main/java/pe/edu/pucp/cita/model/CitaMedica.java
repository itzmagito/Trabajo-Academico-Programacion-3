package pe.edu.pucp.cita.model;

import java.time.LocalDate;
import java.time.LocalTime;
import pe.edu.pucp.empresa.model.Consultorio;
import pe.edu.pucp.usuario.model.Medico;
import pe.edu.pucp.usuario.model.Paciente;

public class CitaMedica {
    private int idCita;
    private LocalDate fecha;
    private LocalTime hora;
    private double precio;
    private EstadoCita estado;
    private Modalidad modalidad;

    //Relaciones
    private Medico medico;
    private Paciente paciente;
    private Consultorio consultorio;
    private Tratamiento tratamiento;
    private Diagnostico diagnostico;

    //Constructores
    public CitaMedica(){}

    public CitaMedica( LocalDate fecha, LocalTime hora, EstadoCita estado, 
                      double precio, Modalidad modalidad) {
        this.fecha = fecha;
        this.hora = hora;
        this.precio = precio;
        this.estado = estado;
        this.modalidad = modalidad;
    }

    //Getters y Setters
    public int getIdCita() {
        return this.idCita;
    }
    

    public Consultorio getConsultorio() {
        return consultorio;
    }

    
    public void setIdCita(int idCita) {
    this.idCita = idCita;
    }
     
    public void setConsultorio(Consultorio consultorio) {
        this.consultorio = consultorio;
    }

    public LocalDate getFecha() {
        return this.fecha;
    }

    public void setFecha(LocalDate fecha) {
        this.fecha = fecha;
    }

    public LocalTime getHora() {
        return this.hora;
    }

    public void setHora(LocalTime hora) {
        this.hora = hora;
    }
    
    public double getPrecio(){
        return this.precio;
    }
    
    public void setPrecio(double precio){
        this.precio = precio;
    }
    
    public EstadoCita getEstado() {
        return this.estado;
    }

    public void setEstado(EstadoCita estado) {
        this.estado = estado;
    }

    public Modalidad getModalidad() {
        return this.modalidad;
    }

    public void setModalidad(Modalidad modalidad) {
        this.modalidad = modalidad;
    }

    public Medico getMedico() {
        return this.medico;
    }

    public void setMedico(Medico medico) {
        this.medico = medico;
    }

    public Paciente getPaciente() {
        return this.paciente;
    }

    public void setPaciente(Paciente paciente) {
        this.paciente = paciente;
    }

    public Tratamiento getTratamiento() {
        return this.tratamiento;
    }

    public void setTratamiento(Tratamiento tratamiento) {
        this.tratamiento = tratamiento;
    }

    public Diagnostico getDiagnostico() {
            return this.diagnostico;
    }

    public void setDiagnostico(Diagnostico diagnostico) {
            this.diagnostico = diagnostico;
    }

    @Override
    public String toString() {
        return "CitaMedica:" + "fecha=" + fecha + ", hora=" + hora + ", precio=" + precio + ", estado=" + estado + ", modalidad=" + modalidad;
    }

}
