package pe.edu.pucp.usuario.model;

import java.time.LocalTime;

public class Disponibilidad {
    private static int i=1;
    private int idDisponibilidad;
    private Dia dia;
    private LocalTime horaInicio;
    private LocalTime horaFin;
    private boolean activo;

    //Constructores
    public Disponibilidad() {}

    public Disponibilidad(Dia dia, LocalTime horaInicio, LocalTime horaFin) {
        this.idDisponibilidad = i;
        this.dia = dia;
        this.horaInicio = horaInicio;
        this.horaFin = horaFin;
        i++;
    }

    //Getters y setters
    public int getIdDisponibilidad() {
        return this.idDisponibilidad;
    }
    
    public Dia getDia() {
        return this.dia;
    }

    public void setDia(Dia dia) {
        this.dia = dia;
    }

    public LocalTime getHoraInicio() {
        return this.horaInicio;
    }

    public void setHoraInicio(LocalTime horaInicio) {
        this.horaInicio = horaInicio;
    }

    public LocalTime getHoraFin() {
        return this.horaFin;
    }

    public void setHoraFin(LocalTime horaFin) {
        this.horaFin = horaFin;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }
}

