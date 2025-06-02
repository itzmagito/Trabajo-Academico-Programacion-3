package pe.edu.pucp.usuario.model;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import pe.edu.pucp.cita.model.CitaMedica;

public class Paciente extends Persona {
    
    private String codigoPaciente;
    private int tipoSangreID;
    private double peso;
    private double altura;
    private boolean activo;
    //Relaciones
    private ArrayList<CitaMedica> citasMedicas;

    // Constructores
    public Paciente(){
        this.citasMedicas = new ArrayList<CitaMedica>();
    }
	
    public Paciente(String docIdentidad, String nombres, String primerApellido, String segundoApellido,
                    String telefono, String direccion, String email, LocalDate fechaNacimiento, char genero,byte[] foto,
                    Usuario usuario, int tipoSangreID, double peso, double altura) {
        super(docIdentidad, nombres, primerApellido, segundoApellido, telefono, direccion, email, fechaNacimiento, genero,foto, usuario);
        this.codigoPaciente = getDocIdentidad();
        this.tipoSangreID = tipoSangreID;
        this.peso = peso;
        this.altura = altura;
        this.citasMedicas = new ArrayList<CitaMedica>();
        
    }

    //Getters y Setters
    public String getCodigoPaciente() {
        return this.codigoPaciente;
    }

    public void setCodigoPaciente(String codigoPaciente) {
        this.codigoPaciente = codigoPaciente;
    }

    public int getTipoSangre() {
        return this.tipoSangreID;
    }

    public void setTipoSangre(int tipoSangreID) {
        this.tipoSangreID = tipoSangreID;
    }

    public double getPeso() {
        return this.peso;
    }

    public void setPeso(double peso) {
        this.peso = peso;
    }

    public double getAltura() {
        return this.altura;
    }

    public void setAltura(double altura) {
        this.altura = altura;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }
    
	
    public ArrayList<CitaMedica> getCitasMedicas() {
        return new ArrayList<CitaMedica>(citasMedicas);
    }
    
    public void agregartCitasMedicas(CitaMedica citasMedica) {
        this.citasMedicas.add(citasMedica);
    }
    @Override
    public String toString() {
        DateTimeFormatter sdf = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        return "Paciente: "+getNombre()+" "+getPrimerApellido()+" "+getSegundoApellido()
                +" "+sdf.format(getFechaNacimiento())+" "+getSexo()+
                " "+getTipoSangre()+" "+getPeso()+" "+getAltura();
    }
    @Override
    public  String consultarDatos(){
        String cad = "";
        return cad;
    }

    public int getTipoSangreID() {
        return tipoSangreID;
    }

    public void setTipoSangreID(int tipoSangreID) {
        this.tipoSangreID = tipoSangreID;
    }
}

