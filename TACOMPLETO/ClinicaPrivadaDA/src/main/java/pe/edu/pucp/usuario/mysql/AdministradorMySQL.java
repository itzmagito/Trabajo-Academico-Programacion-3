
package pe.edu.pucp.usuario.mysql;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import pe.edu.pucp.config.DBManager;
import pe.edu.pucp.usuario.dao.AdministradorDAO;
import pe.edu.pucp.usuario.dao.PersonaDAO;
import pe.edu.pucp.usuario.model.Administrador;


public class AdministradorMySQL implements AdministradorDAO{
    private Connection con;
    private PreparedStatement pst;
    private ResultSet rs;

    @Override
    public String insertar(Administrador admin) {
            String resultado="";
            String sql;
            PersonaDAO daoPersona=new PersonaMySQL();
            try{
               int adminExiste= daoPersona.obtenerPorIdPadre(admin.getDocIdentidad());

                con=DBManager.getInstance().getConnection();
                if(adminExiste==0){

                    sql=" INSERT INTO Persona(docIdentidad,nombres,"
                            + "apellidoPaterno, apellidoMaterno,telefono,direccion,email,"
                            + "fechaNacimiento,genero,foto,username) VALUES(?,?,?,?,?,?,?,?,?,?,?)";

                    pst=con.prepareStatement(sql);
                    pst.setString(1,admin.getDocIdentidad());
                    pst.setString(2,admin.getNombre());
                    pst.setString(3,admin.getApellidoPaterno());
                    pst.setString(4,admin.getApellidoMaterno()); 
                    pst.setString(5,admin.getTelefono());
                    pst.setString(6,admin.getDireccion());
                    pst.setString(7,admin.getEmail());
                    pst.setDate(8,Date.valueOf(admin.getFechaNacimiento()));
                    pst.setString(9,String.valueOf(admin.getSexo()));
                    pst.setBytes(10,admin.getFoto());
                    pst.setString(11,admin.getUsuario().getUsername());
                    pst.executeUpdate();
                }

                admin.setCodigoAdministrador(admin.getCodigoAdministrador());
                sql="INSERT INTO Administrador(codigoAdministrador,activo)"
                        + "VALUES(?,1)";
                pst=con.prepareStatement(sql);
                pst.setString(1,admin.getCodigoAdministrador());
                pst.executeUpdate();
                resultado=admin.getCodigoAdministrador();

                System.out.println("Se ha registrado el administrador..");
            }catch(SQLException ex){
                System.out.println(ex.getMessage());
            }finally{
                try{con.close();}catch(SQLException ex){
                    System.out.println(ex.getMessage());
                }
            }
            return resultado;
        }

    @Override
    public int modificar(Administrador admin) {
    int resultado = 0;
    try {
        con = DBManager.getInstance().getConnection();
        String sql = "UPDATE Persona SET docIdentidad = ?, nombres = ?, apellidoPaterno = ?, " +
             "apellidoMaterno = ?, telefono = ?, direccion = ?, email = ?, fechaNacimiento = ?, " +
             "genero = ?, foto = ? WHERE docIdentidad = ?";

        pst = con.prepareStatement(sql);
        pst.setString(1, admin.getDocIdentidad());
        pst.setString(2, admin.getNombre());
        pst.setString(3, admin.getApellidoPaterno());
        pst.setString(4, admin.getApellidoMaterno());
        pst.setString(5, admin.getTelefono());
        pst.setString(6, admin.getDireccion());
        pst.setString(7, admin.getEmail());
        pst.setDate(8, Date.valueOf(admin.getFechaNacimiento()));
        pst.setString(9, String.valueOf(admin.getSexo()));
        pst.setBytes(10, admin.getFoto());
        pst.setString(11, admin.getCodigoAdministrador());
        resultado = pst.executeUpdate();
        System.out.println("Se ha actualizado el administrador...");
    } catch (SQLException ex) {
        System.out.println(ex.getMessage());
    } finally {
        try { con.close(); } catch (SQLException ex) { System.out.println(ex.getMessage()); }
    }
    return resultado;
}
    @Override
    public int eliminar(String codigoAdministrador) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "UPDATE Administrador SET activo = 0 WHERE codigoAdministrador = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, String.valueOf(codigoAdministrador));
            resultado = pst.executeUpdate();
            System.out.println("Se ha desactivado el administrador...");
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { con.close(); } catch (SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return resultado;
    }


    @Override
    public ArrayList<Administrador> listarTodas() {
        ArrayList<Administrador> administradores = new ArrayList<>();
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT p.docIdentidad, p.nombres, p.apellidoPaterno, " +
                         "p.apellidoMaterno, p.telefono, p.direccion, p.email, p.fechaNacimiento, " +
                         "p.genero, p.foto, a.activo " +
                         "FROM Persona p " +
                         "INNER JOIN Administrador a ON p.docIdentidad = a.codigoAdministrador";
            
                        /*
        
            String sql = "SELECT p.docIdentidad, p.nombres, p.apellidoPaterno, " +
                         "p.apellidoMaterno, p.telefono, p.direccion, p.email, p.fechaNacimiento, " +
                         "p.genero, p.foto, a.activo " +
                         "FROM Persona p " +
                         "INNER JOIN Administrador a ON p.docIdentidad = a.codigoAdministrador " +
                         "WHERE a.activo = 1"; */
            

            pst = con.prepareStatement(sql);
            rs = pst.executeQuery();
            while (rs.next()) {
                Administrador admin = new Administrador();
                admin.setCodigoAdministrador(rs.getString("docIdentidad"));
                admin.setDocIdentidad(rs.getString("docIdentidad"));
                admin.setNombre(rs.getString("nombres"));
                admin.setApellidoPaterno(rs.getString("apellidoPaterno"));
                admin.setApellidoMaterno(rs.getString("apellidoMaterno"));
                admin.setTelefono(rs.getString("telefono"));
                admin.setDireccion(rs.getString("direccion"));
                admin.setEmail(rs.getString("email"));
                admin.setFechaNacimiento(rs.getDate("fechaNacimiento").toLocalDate());
                admin.setSexo(rs.getString("genero").charAt(0));
                admin.setFoto(rs.getBytes("foto"));
                admin.setActivo(rs.getBoolean("activo"));
                administradores.add(admin);
                }
            } catch(SQLException ex){
        System.out.println(ex.getMessage());
    } finally {
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
    }
    return administradores;
    }
    @Override
    public Administrador obtenerPorId(String codigoAdministrador) {
        Administrador admin = null;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT p.docIdentidad, p.nombres, p.apellidoPaterno, " +
                         "p.apellidoMaterno, p.telefono, p.direccion, p.email, p.fechaNacimiento, " +
                         "p.genero, p.foto, a.activo " +
                         "FROM Persona p " +
                         "INNER JOIN Administrador a ON p.docIdentidad = a.codigoAdministrador " +
                         "WHERE a.codigoAdministrador = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, codigoAdministrador);
            rs = pst.executeQuery();
            if (rs.next()) {
                admin = new Administrador();
                admin.setCodigoAdministrador(rs.getString("docIdentidad"));
                admin.setDocIdentidad(rs.getString("docIdentidad"));
                admin.setNombre(rs.getString("nombres"));
                admin.setApellidoPaterno(rs.getString("apellidoPaterno"));
                admin.setApellidoMaterno(rs.getString("apellidoMaterno"));
                admin.setTelefono(rs.getString("telefono"));
                admin.setDireccion(rs.getString("direccion"));
                admin.setEmail(rs.getString("email"));
                admin.setFechaNacimiento(rs.getDate("fechaNacimiento").toLocalDate());
                admin.setSexo(rs.getString("genero").charAt(0));
                admin.setFoto(rs.getBytes("foto"));
                admin.setActivo(rs.getBoolean("activo"));
            }
        } catch(SQLException ex){
            System.out.println(ex.getMessage());
        } finally {
            //Cerramos la conexión.
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return admin;
    }


}
