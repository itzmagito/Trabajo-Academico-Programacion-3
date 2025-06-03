package pe.edu.pucp.usuario.model;

public class Usuario {
    private String username;
    private String password;
    private Rol rol;
    private boolean activo;
	
    //Constructores
    public Usuario() {
    }

    public Usuario(String username, String password,Rol rol) {
            this.username = username;
            this.password = password;
            this.rol=rol;
    }

    //Getters y Setters
    public String getUsername() {
        return this.username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return this.password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public Rol getRol() {
        return rol;
    }

    public void setRol(Rol rol) {
        this.rol = rol;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }
    
}

