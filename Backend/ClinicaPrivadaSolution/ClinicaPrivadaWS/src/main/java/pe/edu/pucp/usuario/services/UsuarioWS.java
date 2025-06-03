package pe.edu.pucp.usuario.services;

import jakarta.jws.WebService;
import jakarta.jws.WebMethod;
import jakarta.jws.WebParam;
import java.util.ArrayList;
import pe.edu.pucp.usuario.bo.UsuarioBO;
import pe.edu.pucp.usuario.model.Usuario;

@WebService(serviceName = "UsuarioWS")
public class UsuarioWS {

    private UsuarioBO boUsuario;
    
    @WebMethod(operationName = "insertarUsuario")
    public int insertarUsuario(@WebParam(name = "usuario") Usuario usuario) {
        boUsuario = new UsuarioBO();
        return boUsuario.insertar(usuario);
    }
    
    @WebMethod(operationName = "modificarUsuario")
    public int modificarUsuario(@WebParam(name = "usuario") Usuario usuario) {
        boUsuario = new UsuarioBO();
        return boUsuario.modificar(usuario);
    }
    
    @WebMethod(operationName = "eliminarUsuario")
    public int eliminarUsuario(@WebParam(name = "username") String username) {
        boUsuario = new UsuarioBO();
        return boUsuario.eliminar(username);
    }
    
    @WebMethod(operationName = "listarUsuario")
    public ArrayList<Usuario> listarUsuario(){
        boUsuario = new UsuarioBO();
        return boUsuario.listarTodos();
    }
    
    @WebMethod(operationName = "obtenerUsuarioPorUsername")
    public Usuario obtenerUsuarioPorUsername(
            @WebParam(name = "username") String username){
        boUsuario = new UsuarioBO();
        return boUsuario.obtenerPorUsername(username);
    }
}
