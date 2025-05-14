package pe.edu.pucp.cita.model;

import java.time.LocalDate;

public class Diagnostico {
    private int idDiagnostico;
    private String descripcionDiagnostico;
    private LocalDate fecha;
    private boolean activo;
    
    //Relaciones
    //private HistorialClinico historialClinico;
    private CitaMedica citaMedica;
    //Constructores
    public Diagnostico() {}
	
    public Diagnostico( String descripcionDiagnostico, LocalDate fecha) {
        this.descripcionDiagnostico = descripcionDiagnostico;
        this.fecha = fecha;
    }

    public LocalDate getFecha() {
        return this.fecha;
    }

    public void setFecha(LocalDate fecha) {
        this.fecha = fecha;
    }

    public String getDescripcionDiagnostico() {
        return descripcionDiagnostico;
    }

    public void setDescripcionDiagnostico(String descripcionDiagnostico) {
        this.descripcionDiagnostico = descripcionDiagnostico;
    }

    public CitaMedica getCitaMedica() {
        return citaMedica;
    }

    public void setCitaMedica(CitaMedica citaMedica) {
        this.citaMedica = citaMedica;
    }

    public int getIdDiagnostico() {
        return idDiagnostico;
    }

    public void setIdDiagnostico(int idDiagnostico) {
        this.idDiagnostico = idDiagnostico;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }

}

