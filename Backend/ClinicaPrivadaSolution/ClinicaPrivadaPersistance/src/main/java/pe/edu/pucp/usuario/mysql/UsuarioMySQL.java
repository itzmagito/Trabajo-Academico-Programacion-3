package pe.edu.pucp.usuario.mysql;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import pe.edu.pucp.config.DBManager;
import pe.edu.pucp.usuario.dao.UsuarioDAO;
import pe.edu.pucp.usuario.model.Rol;
import pe.edu.pucp.usuario.model.Usuario;

public class UsuarioMySQL implements UsuarioDAO{
    private ResultSet rs;

    @Override
    public int insertar(Usuario usuario) {
        try {
            Map<Integer, Object> parametrosEntrada = new HashMap<>();
            parametrosEntrada.put(1, usuario.getUsername());
            parametrosEntrada.put(2, usuario.getPassword());
            parametrosEntrada.put(3, usuario.getRol().toString());
            parametrosEntrada.put(4, usuario.isActivo());

            DBManager.getInstance().ejecutarProcedimiento("insertar_consultorio", parametrosEntrada,null);

            System.out.println("Se ha realizado el registro del usuario.");
            return 1;

        } catch (Exception e) {
            System.err.println("Error al insertar usuario: " + e.getMessage());
            return 0;
        }
    }
    
    @Override
    public int modificar(Usuario usuario) {
        try {
            Map<Integer, Object> parametrosEntrada = new HashMap<>();
            parametrosEntrada.put(1, usuario.getUsername());
            parametrosEntrada.put(2, usuario.getPassword());
            parametrosEntrada.put(3, usuario.getRol().toString());

            int resultado = DBManager.getInstance().ejecutarProcedimiento("modificar_usuario", parametrosEntrada, null);
            System.out.println("Usuario modificado correctamente.");
            return resultado;

        } catch (Exception ex) {
            System.err.println("Error al modificar usuario: " + ex.getMessage());
            return 0;
        }
    }
    
    @Override
    public int eliminar(String username) {
        try {
            Map<Integer, Object> parametros = new HashMap<>();
            parametros.put(1, username);

            int resultado = DBManager.getInstance().ejecutarProcedimiento("eliminar_usuario", parametros, null);
            System.out.println("Usuario eliminado correctamente.");
            return resultado;
        } catch (Exception ex) {
            System.err.println("Error al eliminar usuario: " + ex.getMessage());
            return 0;
        }
    }
    
    @Override
    public ArrayList<Usuario> listarTodos() {
        ArrayList<Usuario> usuarios = new ArrayList<>();
        rs = null;

        try {
            rs = DBManager.getInstance().ejecutarProcedimientoLectura("listar_usuarios", null);
            System.out.println("Lectura de usuarios...");

            while (rs.next()) {
                Usuario usuario = new Usuario();
                usuario.setUsername(rs.getString("username"));
                usuario.setPassword(rs.getString("password"));
                usuario.setRol(Rol.valueOf(rs.getString("rol")));
                usuario.setActivo(true);

                usuarios.add(usuario);
            }

            rs.close();
        } catch (Exception ex) {
            System.err.println("Error al listar usuarios: " + ex.getMessage());
        } finally {
            DBManager.getInstance().cerrarConexion();
        }

        return usuarios;
    }
    
    @Override
    public Usuario obtenerPorUsername(String username) {
        Usuario usuario = null;
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        parametrosEntrada.put(1, username);
        rs = DBManager.getInstance().ejecutarProcedimientoLectura("obtener_usuario_por_username", parametrosEntrada);
        System.out.println("Lectura de usuario...");
        try{
            if(rs.next()){
                usuario = new Usuario();
                usuario.setUsername(rs.getString("username"));
                usuario.setPassword(rs.getString("password"));
                usuario.setRol(Rol.valueOf(rs.getString("rol")));
                usuario.setActivo(true);
            }
        }catch(SQLException ex){
            System.out.println("ERROR: " + ex.getMessage());
        }finally{
            DBManager.getInstance().cerrarConexion();
        }
        return usuario;
    }

    @Override
    public int eliminar(int idModelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
