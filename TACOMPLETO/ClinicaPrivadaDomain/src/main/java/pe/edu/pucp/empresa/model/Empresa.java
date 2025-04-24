package pe.edu.pucp.empresa.model;

import java.util.ArrayList;

public class Empresa {
    private static int i=1;
    private int idEmpresa;
    private String nombre;
    private int ruc;
    private int telefonoDeContacto;
    private byte[] logo;
    private String linkInstagram;
    private String linkFacebook;
    
    //Relaciones
    private ArrayList<Local> locales;
    
    //Constructores
    public Empresa(){
        this.locales = new ArrayList<Local>();
    }
    
    public Empresa(String nombre, int ruc, int telefonoDeContacto, 
                    String linkInstagram, String linkFacebook){
        this.idEmpresa = i;
        this.nombre = nombre;
        this.ruc = ruc;
        this.telefonoDeContacto = telefonoDeContacto;
        this.linkInstagram = linkInstagram;
        this.linkFacebook = linkFacebook;
        this.locales = new ArrayList<Local>();
        i++;
    }

    //Getters y Setters
    public int getIdEmpresa() {
        return this.idEmpresa;
    }

    
    public void setIdEmpresa(int idEmpresa) {
        this.idEmpresa = idEmpresa;
    }
    
    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public int getRuc() {
        return this.ruc;
    }

    public void setRuc(int ruc) {
        this.ruc = ruc;
    }
    
    public int getTelefonoDeContacto() {
        return this.telefonoDeContacto;
    }

    public void setTelefonoDeContacto(int telefonoDeContacto) {
        this.telefonoDeContacto = telefonoDeContacto;
    }
    
    public byte[] getLogo() {
        return this.logo;
    }
    
    public void setLogo(byte[] logo) {
        this.logo = logo;
    }

    public String getLinkInstagram() {
        return this.linkInstagram;
    }

    public void setLinkInstagram(String linkInstagram) {
        this.linkInstagram = linkInstagram;
    }

    public String getLinkFacebook() {
        return linkFacebook;
    }

    public void setLinkFacebook(String linkFacebook) {
        this.linkFacebook = linkFacebook;
    }
    
    public ArrayList<Local> getLocales() {
        return new ArrayList<Local>(locales);
    }
    
    public void agregarLocal(Local local) {
        this.locales.add(local);
    }
}
