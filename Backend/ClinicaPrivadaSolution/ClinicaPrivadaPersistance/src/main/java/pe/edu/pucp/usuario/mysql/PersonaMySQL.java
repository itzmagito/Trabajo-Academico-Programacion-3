
package pe.edu.pucp.usuario.mysql;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import pe.edu.pucp.config.DBManager;
import pe.edu.pucp.usuario.dao.PersonaDAO;
import pe.edu.pucp.usuario.model.Persona;
import pe.edu.pucp.usuario.model.Rol;
import pe.edu.pucp.usuario.model.Usuario;
public class PersonaMySQL implements PersonaDAO{
    private ResultSet rs;

    @Override
    public int obtenerPorDocIdentidad(String docIdentidad) {
        int estoRetornara=0;
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        parametrosEntrada.put(1, docIdentidad);
        rs = DBManager.getInstance().ejecutarProcedimientoLectura("obtener_persona_por_docIdentidad", parametrosEntrada);
        System.out.println("Lectura de persona...");
        try{
            if(rs.next()){
                estoRetornara = 1;
            }
        }catch(SQLException ex){
            System.out.println("ERROR: " + ex.getMessage());
        }finally{
            DBManager.getInstance().cerrarConexion();
        }
        return estoRetornara;
    }
    @Override
    public int insertar(Persona persona) {
        try {
            Map<Integer, Object> parametrosEntrada = new HashMap<>();
            parametrosEntrada.put(1, persona.getDocIdentidad());
            parametrosEntrada.put(2, persona.getNombre());
            parametrosEntrada.put(3, persona.getPrimerApellido());
            parametrosEntrada.put(4, persona.getSegundoApellido());
            parametrosEntrada.put(5, persona.getTelefono());
            parametrosEntrada.put(6, persona.getDireccion());
            parametrosEntrada.put(7, persona.getEmail());
            parametrosEntrada.put(8, persona.getFechaNacimiento());
            parametrosEntrada.put(9, String.valueOf(persona.getSexo()));
            parametrosEntrada.put(10, persona.getFoto());
            parametrosEntrada.put(11, persona.getUsuario().getUsername());

            DBManager.getInstance().ejecutarProcedimiento("insertar_persona", parametrosEntrada,null);

            System.out.println("Se ha realizado el registro del usuario.");
            return 1;

        } catch (Exception e) {
            System.err.println("Error al insertar usuario: " + e.getMessage());
            return 0;
        }
    }
    
    @Override
    public int modificar(Persona persona) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();

        parametrosEntrada.put(1, persona.getDocIdentidad());
        parametrosEntrada.put(2, persona.getNombre());
        parametrosEntrada.put(3, persona.getPrimerApellido());
        parametrosEntrada.put(4, persona.getSegundoApellido());
        parametrosEntrada.put(5, persona.getTelefono());
        parametrosEntrada.put(6, persona.getDireccion());
        parametrosEntrada.put(7, persona.getEmail());
        parametrosEntrada.put(8, Date.valueOf(persona.getFechaNacimiento()));
        parametrosEntrada.put(9, String.valueOf(persona.getSexo()));
        parametrosEntrada.put(10, persona.getFoto());
        parametrosEntrada.put(11, persona.getUsuario().getUsername());

        int resultado = DBManager.getInstance().ejecutarProcedimiento("modificar_persona", parametrosEntrada, null);
        System.out.println("medico modificado correctamente.");
        return resultado;
    }
    
    @Override
    public int eliminar(String docIdentidad) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        parametrosEntrada.put(1, docIdentidad);

        try {
            int resultado = DBManager.getInstance().ejecutarProcedimiento("eliminar_persona", parametrosEntrada, null);
            if (resultado > 0) {
                System.out.println("Persona eliminada correctamente.");
                return 1;
            } else {
                System.out.println("No se encontró una persona con el código indicado.");
                return 0;
            }
        } catch (Exception ex) {
            System.err.println("Error al eliminar persona: " + ex.getMessage());
            return 0;
        }
    }
    
    /*
    @Override
    public ArrayList<Persona> listarTodos() {
        ArrayList<Persona> personas = new ArrayList<>();
        rs = null;

        try {
            rs = DBManager.getInstance().ejecutarProcedimientoLectura("listar_personas", null);
            while (rs.next()) {
                Persona persona = new Persona() {
                    @Override
                    public String consultarDatos() {
                        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
                    }
                };
                persona.setDocIdentidad(rs.getString("docIdentidad"));
                persona.setNombre(rs.getString("nombres"));
                persona.setPrimerApellido(rs.getString("primerApellido"));
                persona.setSegundoApellido(rs.getString("segundoApellido"));
                persona.setTelefono(rs.getString("telefono"));
                persona.setDireccion(rs.getString("direccion"));
                persona.setEmail(rs.getString("email"));
                persona.setFechaNacimiento(rs.getDate("fechaNacimiento").toLocalDate());
                persona.setSexo(rs.getString("genero").charAt(0));
                persona.setFoto(rs.getBytes("foto"));
                
                Usuario usuario = new Usuario();
                usuario.setUsername(rs.getString("username"));
                persona.setUsuario(usuario);
                persona.setActivo(rs.getBoolean("activo"));

                personas.add(persona);
            }

            rs.close();
        } catch (Exception ex) {
            System.err.println("Error al listar personas: " + ex.getMessage());
        } finally {
            DBManager.getInstance().cerrarConexion();
        }

        return personas;
    }
    */
    @Override
    public ArrayList<Persona> listarTodos() {
        ArrayList<Persona> personas = null;
        rs = DBManager.getInstance().ejecutarProcedimientoLectura("listar_personas", null);
        System.out.println("Lectura de personas...");
        try {
            while (rs.next()) {
                if(personas == null) personas = new ArrayList<>();
                //Persona persona = new Persona();
                Persona persona = null;
                persona.setDocIdentidad(rs.getString("docIdentidad"));
                persona.setNombre(rs.getString("nombres"));
                persona.setPrimerApellido(rs.getString("primerApellido"));
                persona.setSegundoApellido(rs.getString("segundoApellido"));
            }
        }catch(SQLException ex){
            System.out.println("ERROR: " + ex.getMessage());
        }finally{
            DBManager.getInstance().cerrarConexion();
        }
        return personas;
    }
    /*
    @Override
    public int obtenerPorIdPadre(String docIdentidad) {
        
        int estoRetornara=0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT p.docIdentidad, p.nombres, p.primerApellido, "
                       + "p.segundoApellido, p.telefono, p.direccion, "
                       + "p.email, p.fechaNacimiento, p.genero, p.foto "
                       + "FROM Persona p WHERE p.docIdentidad = ?";

            pst = con.prepareStatement(sql);
            pst.setString(1, docIdentidad);
            rs = pst.executeQuery();
            
            if (rs.next()) {
                // Solo si existe una fila en el ResultSet
                estoRetornara = 1;
            }
        } catch(SQLException ex){
            System.out.println(ex.getMessage());
        } finally {
            //Cerramos la conexión.
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return estoRetornara;
    }
    */

    @Override
    public int eliminar(int idModelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}