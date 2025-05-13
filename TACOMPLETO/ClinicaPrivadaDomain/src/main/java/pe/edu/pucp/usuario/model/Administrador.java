package pe.edu.pucp.usuario.model;

import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

public class Administrador extends Persona {
    
    private String codigoAdministrador;
    private boolean activo;
    //Constructores
    public Administrador(){}
    
    public Administrador(String docIdentidad, String nombres, String apellidoPaterno, String apellidoMaterno,
                        String telefono, String direccion, String email, LocalDate fechaNacimiento, char genero,byte[] foto,
                        Usuario usuario){
        super(docIdentidad, nombres, apellidoPaterno, apellidoMaterno, telefono, direccion, email, fechaNacimiento, genero,foto ,usuario);
        this.codigoAdministrador = getDocIdentidad();
        
    }
    
    //Getters y Setters
    public String getCodigoAdministrador(){
        return this.codigoAdministrador;
    }

    public void setCodigoAdministrador(String codigoAdministrador) {
        this.codigoAdministrador = codigoAdministrador;
    }

    
    public  boolean isActivo(){
        return activo;
    }

    /*
    public void setCodigoAdministrador(int codigoAdministrador){
    this.codigoAdministrador = codigoAdministrador;
    }
     */
    public void setActivo(boolean activo) {
        this.activo = activo;
    }

    public String toString() {
        DateTimeFormatter sdf = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        return "Administrador: "+getNombre()+" "+getApellidoPaterno()+" "+getApellidoMaterno()
                +" "+sdf.format(getFechaNacimiento())+" "+getSexo()+
                " "+getCodigoAdministrador();
    }
    @Override
    public String consultarDatos() {
        String cad = "";
        return cad;
    }
}
