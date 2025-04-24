package pe.edu.pucp.cita.model;

import java.time.LocalDate;
import java.util.ArrayList;

public class HistorialClinico {
    private static int i=1;
    private int idHistorial;
    private LocalDate fechaCreacion;
    private String obsGenerales;
    
    //Relaciones
    private ArrayList<CitaMedica> citasMedicas;
    private ArrayList<Tratamiento> tratamientos;
    private ArrayList<Diagnostico> diagnosticos;

    //Constructores
    public HistorialClinico(){
        this.citasMedicas = new ArrayList<CitaMedica>();
        this.tratamientos = new ArrayList<Tratamiento>();
        this.diagnosticos = new ArrayList<Diagnostico>();
    }
    
    public HistorialClinico(LocalDate fechaCreacion, String obsGenerales) {
        this.idHistorial = i;
        this.fechaCreacion = fechaCreacion;
        this.obsGenerales = obsGenerales;
        this.citasMedicas = new ArrayList<CitaMedica>();
        this.tratamientos = new ArrayList<Tratamiento>();
        this.diagnosticos = new ArrayList<Diagnostico>();
        i++;
    }

    public int getIdHistorial() {
        return idHistorial;
    }

    /*
    public void setIdHistorial(int idHistorial) {
        this.idHistorial = idHistorial;
    }
    */

    public LocalDate getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(LocalDate fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public String getObsGenerales() {
        return obsGenerales;
    }

    public void setObsGenerales(String obsGenerales) {
        this.obsGenerales = obsGenerales;
    }
    
    public ArrayList<CitaMedica> getCitasMedicas() {
        return new ArrayList<CitaMedica>(citasMedicas);
    }
    
    public void agregarCitasMedicas(CitaMedica citaMedica) {
        this.citasMedicas.add(citaMedica);
    }
    
    public ArrayList<Tratamiento> getTratamientos() {
        return new ArrayList<Tratamiento>(tratamientos);
    }
    
    public void agregarTratamientos(Tratamiento tratamiento) {
        this.tratamientos.add(tratamiento);
    }
    
    public ArrayList<Diagnostico> getDiagnosticos() {
        return new ArrayList<Diagnostico>(diagnosticos);
    }
    
    public void agregarDiagnosticos(Diagnostico diagnostico) {
        this.diagnosticos.add(diagnostico);
    }
}
