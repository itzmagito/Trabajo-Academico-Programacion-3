package pe.edu.pucp.cita.model;

public class Tratamiento {
    private int idTratamiento;
    private String descripcionTratamiento;

    //Constructores
    public Tratamiento() {
    }
    
    public Tratamiento(int diasDuracion, String descripcionTratamiento) {
        this.descripcionTratamiento = descripcionTratamiento;
    }

    public int getIdTratamiento() {
        return idTratamiento;
    }

    public void setIdTratamiento(int idTratamiento) {
        this.idTratamiento = idTratamiento;
    }

    public String getDescripcionTratamiento() {
        return descripcionTratamiento;
    }

    public void setDescripcionTratamiento(String descripcionTratamiento) {
        this.descripcionTratamiento = descripcionTratamiento;
    }

}
