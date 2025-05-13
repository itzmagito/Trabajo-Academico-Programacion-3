package pe.edu.pucp.usuario.model;

import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import pe.edu.pucp.cita.model.CitaMedica;

public class Paciente extends Persona {
    
    private String codigoPaciente;
    private String tipoSangre;
    private double peso;
    private double altura;
    private boolean activo;
    //Relaciones
    private ArrayList<CitaMedica> citasMedicas;

    // Constructores
    public Paciente(){
        this.citasMedicas = new ArrayList<CitaMedica>();
    }
	
    public Paciente(String docIdentidad, String nombres, String apellidoPaterno, String apellidoMaterno,
                    String telefono, String direccion, String email, LocalDate fechaNacimiento, char genero,byte[] foto,
                    Usuario usuario, String tipoSangre, double peso, double altura) {
        super(docIdentidad, nombres, apellidoPaterno, apellidoMaterno, telefono, direccion, email, fechaNacimiento, genero, foto,usuario);
        this.codigoPaciente = getDocIdentidad();
        this.tipoSangre = tipoSangre;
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

    public String getTipoSangre() {
        return this.tipoSangre;
    }

    public void setTipoSangre(String tipoSangre) {
        this.tipoSangre = tipoSangre;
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
        return "Paciente: "+getNombre()+" "+getApellidoPaterno()+" "+getApellidoMaterno()
                +" "+sdf.format(getFechaNacimiento())+" "+getSexo()+
                " "+getTipoSangre()+" "+getPeso()+" "+getAltura();
    }
    @Override
    public  String consultarDatos(){
        String cad = "";
        return cad;
    }
}

