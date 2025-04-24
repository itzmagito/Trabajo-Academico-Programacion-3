
package pe.edu.pucp.usuario.mysql;


import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import pe.edu.pucp.config.DBManager;
import pe.edu.pucp.usuario.dao.PacienteDAO;
import pe.edu.pucp.usuario.dao.PersonaDAO;
import pe.edu.pucp.usuario.model.Paciente;


public class PacienteMySQL implements PacienteDAO{
    private Connection con;
    private PreparedStatement pst;
    private ResultSet rs;

    @Override
    public String insertar(Paciente paciente) {
              String sql; 
            String resultado="";
            PersonaDAO daoPersona=new PersonaMySQL();

            try{
                int pacienteExiste=daoPersona.obtenerPorIdPadre(paciente.getDocIdentidad());
                con=DBManager.getInstance().getConnection();
                if(pacienteExiste==0){
                    sql=" INSERT INTO Persona(docIdentidad,nombres,"
                            + "apellidoPaterno, apellidoMaterno,telefono,direccion,email,"
                            + "fechaNacimiento,genero,foto) VALUES(?,?,?,?,?,?,?,?,?,?)";

                    pst=con.prepareStatement(sql);
                    pst.setString(1,paciente.getDocIdentidad());
                    pst.setString(2,paciente.getNombre());
                    pst.setString(3,paciente.getApellidoPaterno());
                    pst.setString(4,paciente.getApellidoMaterno()); 
                    pst.setString(5,paciente.getTelefono());
                    pst.setString(6,paciente.getDireccion());
                    pst.setString(7,paciente.getEmail());
                    pst.setDate(8,Date.valueOf(paciente.getFechaNacimiento()));
                    pst.setString(9,String.valueOf(paciente.getSexo()));
                    pst.setBytes(10,paciente.getFoto());
                    pst.executeUpdate();

                }


                paciente.setCodigoPaciente(paciente.getDocIdentidad());
                sql="INSERT INTO Paciente(codigoPaciente,tipoSangre,peso,altura,activo)"
                        + " VALUES(?,?,?,?,1)";
                pst=con.prepareStatement(sql);
                pst.setString(1,paciente.getCodigoPaciente());
                pst.setString(2,paciente.getTipoSangre());
                pst.setDouble(3,paciente.getPeso());
                pst.setDouble(4,paciente.getAltura());
                pst.executeUpdate();
                resultado=paciente.getCodigoPaciente();
                System.out.println("Se ha registrado el paciente");
            }catch(SQLException ex){
                System.out.println(ex.getMessage());
            }finally{
            //cerramos la conexion
              try{con.close();}catch (SQLException ex){System.out.println(ex.getMessage());}
            }

            return resultado;

        }

    @Override
    public int modificar(Paciente paciente) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();

            // Actualizar datos en Persona
            String sql = "UPDATE Persona SET nombres = ?, apellidoPaterno = ?, apellidoMaterno = ?, " +
                         "telefono = ?, direccion = ?, email = ?, fechaNacimiento = ?, genero = ?, foto = ? " +
                         "WHERE docIdentidad = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, paciente.getNombre());
            pst.setString(2, paciente.getApellidoPaterno());
            pst.setString(3, paciente.getApellidoMaterno());
            pst.setString(4, paciente.getTelefono());
            pst.setString(5, paciente.getDireccion());
            pst.setString(6, paciente.getEmail());
            pst.setDate(7, Date.valueOf(paciente.getFechaNacimiento()));
            pst.setString(8, String.valueOf(paciente.getSexo()));
            pst.setBytes(9, paciente.getFoto());
            pst.setString(10, paciente.getDocIdentidad());
            resultado += pst.executeUpdate();

            // Actualizar datos en Paciente
            sql = "UPDATE Paciente SET tipoSangre = ?, peso = ?, altura = ? WHERE codigoPaciente = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, paciente.getTipoSangre());
            pst.setDouble(2, paciente.getPeso());
            pst.setDouble(3, paciente.getAltura());
            pst.setString(4, paciente.getCodigoPaciente());
            resultado += pst.executeUpdate();

            System.out.println("Se actualizo el paciente");
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try{con.close();}catch (SQLException ex){System.out.println(ex.getMessage());}
        }

        return resultado;
    }


    @Override
    public int eliminar(String codigoPaciente) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "UPDATE Paciente SET activo = 0 WHERE codigoPaciente = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, codigoPaciente);
            resultado = pst.executeUpdate();
            System.out.println("Se cambio el estado del paciente con codigo: " + codigoPaciente);
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try{con.close();}catch (SQLException ex){System.out.println(ex.getMessage());}
        }
        return resultado;
    }

    @Override
    public ArrayList<Paciente> listarTodas() {
        ArrayList<Paciente> pacientes = new ArrayList<>();
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT p.docIdentidad, p.nombres, p.apellidoPaterno, " +
                         "p.apellidoMaterno, p.telefono, p.direccion, p.email, " +
                         "p.fechaNacimiento, p.genero, p.foto, " +
                         "pa.tipoSangre, pa.peso, pa.altura, pa.activo " +
                         "FROM Persona p " +
                         "INNER JOIN Paciente pa ON p.docIdentidad = pa.codigoPaciente";

            pst = con.prepareStatement(sql);
            rs = pst.executeQuery();

            while (rs.next()) {
                Paciente paciente = new Paciente();
                paciente.setCodigoPaciente(rs.getString("docIdentidad"));
                paciente.setDocIdentidad(rs.getString("docIdentidad"));
                paciente.setNombre(rs.getString("nombres"));
                paciente.setApellidoPaterno(rs.getString("apellidoPaterno"));
                paciente.setApellidoMaterno(rs.getString("apellidoMaterno"));
                paciente.setTelefono(rs.getString("telefono"));
                paciente.setDireccion(rs.getString("direccion"));
                paciente.setEmail(rs.getString("email"));
                paciente.setFechaNacimiento(rs.getDate("fechaNacimiento").toLocalDate());
                paciente.setSexo(rs.getString("genero").charAt(0));
                paciente.setFoto(rs.getBytes("foto"));
                paciente.setTipoSangre(rs.getString("tipoSangre"));
                paciente.setPeso(rs.getDouble("peso"));
                paciente.setAltura(rs.getDouble("altura"));
                paciente.setActivo(rs.getBoolean("activo"));
                pacientes.add(paciente);
            }
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return pacientes;
    }
    
    @Override
    public Paciente obtenerPorId(String codigoPaciente) {
        Paciente paciente = null;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT p.docIdentidad, p.nombres, p.apellidoPaterno, " +
                         "p.apellidoMaterno, p.telefono, p.direccion, p.email, " +
                         "p.fechaNacimiento, p.genero, p.foto, " +
                         "pa.tipoSangre, pa.peso, pa.altura, pa.activo " +
                         "FROM Persona p " +
                         "INNER JOIN Paciente pa ON p.docIdentidad = pa.codigoPaciente " +
                         "WHERE pa.codigoPaciente = ?";

            pst = con.prepareStatement(sql);
            pst.setString(1, codigoPaciente);
            rs = pst.executeQuery();

            if (rs.next()) {
                paciente = new Paciente();
                paciente.setCodigoPaciente(rs.getString("docIdentidad"));
                paciente.setDocIdentidad(rs.getString("docIdentidad"));
                paciente.setNombre(rs.getString("nombres"));
                paciente.setApellidoPaterno(rs.getString("apellidoPaterno"));
                paciente.setApellidoMaterno(rs.getString("apellidoMaterno"));
                paciente.setTelefono(rs.getString("telefono"));
                paciente.setDireccion(rs.getString("direccion"));
                paciente.setEmail(rs.getString("email"));
                paciente.setFechaNacimiento(rs.getDate("fechaNacimiento").toLocalDate());
                paciente.setSexo(rs.getString("genero").charAt(0));
                paciente.setFoto(rs.getBytes("foto"));
                paciente.setTipoSangre(rs.getString("tipoSangre"));
                paciente.setPeso(rs.getDouble("peso"));
                paciente.setAltura(rs.getDouble("altura"));
                paciente.setActivo(rs.getBoolean("activo"));
            }
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { if (con != null) con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }

        return paciente;
    }
}
