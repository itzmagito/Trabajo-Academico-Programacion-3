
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
import pe.edu.pucp.usuario.dao.AdministradorDAO;
import pe.edu.pucp.usuario.dao.PersonaDAO;
import pe.edu.pucp.usuario.model.Administrador;


public class AdministradorMySQL implements AdministradorDAO{
    private Connection con;
    private PreparedStatement pst;
    private ResultSet rs;

    @Override
    public int insertar(Administrador admin) {
        try {
            Map<Integer, Object> parametrosPersona = new HashMap<>();
            parametrosPersona.put(1, admin.getDocIdentidad());
            parametrosPersona.put(2, admin.getNombre());
            parametrosPersona.put(3, admin.getPrimerApellido());
            parametrosPersona.put(4, admin.getSegundoApellido());
            parametrosPersona.put(5, admin.getTelefono());
            parametrosPersona.put(6, admin.getDireccion());
            parametrosPersona.put(7, admin.getEmail());
            parametrosPersona.put(8, admin.getFechaNacimiento());
            parametrosPersona.put(9, String.valueOf(admin.getSexo()));
            parametrosPersona.put(10, admin.getFoto());
            parametrosPersona.put(11, admin.getUsuario().getUsername());

            DBManager.getInstance().ejecutarProcedimiento("insertar_persona", parametrosPersona, null);

            Map<Integer, Object> parametrosAdmin = new HashMap<>();
            parametrosAdmin.put(1, admin.getCodigoAdministrador());

            DBManager.getInstance().ejecutarProcedimiento("insertar_administrador", parametrosAdmin, null);

            System.out.println("Administrador insertado ");
            return 1; 
        } catch (Exception e) {  // aqui el crud taba en int
            System.err.println("Error al insertar administrador: " + e.getMessage());
            return 0; 
        }
    }

    @Override
    public int modificar(Administrador admin) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();

        parametrosEntrada.put(1, admin.getDocIdentidad());
        parametrosEntrada.put(2, admin.getNombre());
        parametrosEntrada.put(3, admin.getPrimerApellido());
        parametrosEntrada.put(4, admin.getSegundoApellido());
        parametrosEntrada.put(5, admin.getTelefono());
        parametrosEntrada.put(6, admin.getDireccion());
        parametrosEntrada.put(7, admin.getEmail());
        parametrosEntrada.put(8, Date.valueOf(admin.getFechaNacimiento()));
        parametrosEntrada.put(9, String.valueOf(admin.getSexo()));
        parametrosEntrada.put(10, admin.getFoto());

        int resultado = DBManager.getInstance().ejecutarProcedimiento("modificar_administrador", parametrosEntrada, null);

        System.out.println("Se ha actualizado correctamente el administrador.");
        return resultado;
    }
    @Override
    public int eliminar(String codigoAdministrador) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        parametrosEntrada.put(1, codigoAdministrador);

        try {
            int resultado = DBManager.getInstance().ejecutarProcedimiento("eliminar_administrador", parametrosEntrada, null);
            if (resultado > 0) {
                System.out.println("Administrador eliminado ");
                return 1;
            } else {
                System.out.println("No se encontro un administrador con dicho codigo");
                return 0;
            }
        } catch (Exception ex) {
            System.err.println("Error al eliminar administrador" + ex.getMessage());
            return 0;
        }
    }





    @Override
    public ArrayList<Administrador> listarTodos() {
        ArrayList<Administrador> administradores = new ArrayList<>();
        ResultSet rs = null;

        try {
            rs = DBManager.getInstance().ejecutarProcedimientoLectura("listar_administradores", null);
            System.out.println("Lectura de administradores...");

            while (rs.next()) {
                Administrador admin = new Administrador();
                admin.setDocIdentidad(rs.getString("docIdentidad"));
                admin.setNombre(rs.getString("nombres"));
                admin.setPrimerApellido(rs.getString("apellidoPaterno"));
                admin.setSegundoApellido(rs.getString("apellidoMaterno"));
                admin.setTelefono(rs.getString("telefono"));
                admin.setDireccion(rs.getString("direccion"));
                admin.setEmail(rs.getString("email"));
                admin.setFechaNacimiento(rs.getDate("fechaNacimiento").toLocalDate());
                admin.setSexo(rs.getString("genero").charAt(0));
                admin.setFoto(rs.getBytes("foto"));
                admin.setActivo(rs.getBoolean("activo"));

                admin.setCodigoAdministrador(rs.getString("docIdentidad")); 

                administradores.add(admin);
            }

            rs.close();
        } catch (Exception ex) {
            System.err.println(ex.getMessage());
        } finally {
            DBManager.getInstance().cerrarConexion();
        }

        return administradores;
    }


    @Override
    public Administrador obtenerPorId(String codigoAdministrador) {
        Administrador admin = null;
        Map<Integer, Object> parametros = new HashMap<>();
        parametros.put(1, codigoAdministrador);

        ResultSet rs = null;

        try {
            rs = DBManager.getInstance().ejecutarProcedimientoLectura("obtener_administrador_por_id", parametros);
            System.out.println("Buscando administrador por código...");

            if (rs.next()) {
                admin = new Administrador();
                admin.setDocIdentidad(rs.getString("docIdentidad"));
                admin.setNombre(rs.getString("nombres"));
                admin.setPrimerApellido(rs.getString("primerApellido"));
                admin.setSegundoApellido(rs.getString("segundoApellido"));
                admin.setTelefono(rs.getString("telefono"));
                admin.setDireccion(rs.getString("direccion"));
                admin.setEmail(rs.getString("email"));
                admin.setFechaNacimiento(rs.getDate("fechaNacimiento").toLocalDate());
                admin.setSexo(rs.getString("genero").charAt(0));
                admin.setFoto(rs.getBytes("foto"));
                admin.setActivo(rs.getBoolean("activo"));

                admin.setCodigoAdministrador(rs.getString("docIdentidad")); // o ajustar si columna específica existe
            }

            rs.close();
        } catch (Exception ex) {
            System.err.println("ERROR: " + ex.getMessage());
        } finally {
            DBManager.getInstance().cerrarConexion();
        }

        return admin;
    }

    @Override
    public int eliminar(int idModelo) {
        return eliminar(String.valueOf(idModelo));
    }






}
