package pe.edu.pucp.usuario.services;

import jakarta.jws.WebService;
import jakarta.jws.WebMethod;
import jakarta.jws.WebParam;
import java.util.ArrayList;
import pe.edu.pucp.usuario.bo.UsuarioBO;
import pe.edu.pucp.usuario.model.Usuario;

@WebService(serviceName = "UsuarioWS", 
        targetNamespace = "http://services.pucp.edu.pe")
public class UsuarioWS {

    private UsuarioBO boUsuario = new UsuarioBO();;
    
    @WebMethod(operationName = "insertarUsuario")
    public int insertarUsuario(@WebParam(name = "usuario") Usuario usuario) {
        return boUsuario.insertar(usuario);
    }
    
    @WebMethod(operationName = "modificarUsuario")
    public int modificarUsuario(@WebParam(name = "usuario") Usuario usuario) {
        return boUsuario.modificar(usuario);
    }
    
    @WebMethod(operationName = "eliminarUsuario")
    public int eliminarUsuario(@WebParam(name = "username") String username) {
        return boUsuario.eliminar(username);
    }
    
    @WebMethod(operationName = "listarUsuario")
    public ArrayList<Usuario> listarUsuario(){
        return boUsuario.listarTodos();
    }
    
    @WebMethod(operationName = "obtenerUsuarioPorUsername")
    public Usuario obtenerUsuarioPorUsername(
            @WebParam(name = "username") String username){
        return boUsuario.obtenerPorUsername(username);
    }
}
