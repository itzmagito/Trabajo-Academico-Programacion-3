
package pe.edu.pucp.usuario.mysql;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import pe.edu.pucp.config.DBManager;
import pe.edu.pucp.usuario.dao.MedicoDAO;
import pe.edu.pucp.usuario.model.Medico;
import java.sql.Date;
import java.sql.SQLException;
import pe.edu.pucp.empresa.model.Especialidad;
import pe.edu.pucp.usuario.dao.PersonaDAO;

    public class MedicoMySQL implements MedicoDAO{
        private Connection con;
        private PreparedStatement pst;
        private ResultSet rs;

    @Override
    public String insertar(Medico medico) {
        String resultado="";
        String sql;
        PersonaDAO daoPersona=new PersonaMySQL();
        try{
            int medicoExiste=daoPersona.obtenerPorIdPadre(medico.getDocIdentidad());
            con=DBManager.getInstance().getConnection();
            if (medicoExiste==0) {
                sql=" INSERT INTO Persona(docIdentidad,nombres,"
                        + "apellidoPaterno, apellidoMaterno,telefono,direccion,email,"
                        + "fechaNacimiento,genero,foto) VALUES(?,?,?,?,?,?,?,?,?,?)";

                pst=con.prepareStatement(sql);
                pst.setString(1,medico.getDocIdentidad());
                pst.setString(2,medico.getNombre());
                pst.setString(3,medico.getApellidoPaterno());
                pst.setString(4,medico.getApellidoMaterno()); 
                pst.setString(5,medico.getTelefono());
                pst.setString(6,medico.getDireccion());
                pst.setString(7,medico.getEmail());
                pst.setDate(8,Date.valueOf(medico.getFechaNacimiento()));
                pst.setString(9,String.valueOf(medico.getSexo()));
                pst.setBytes(10,medico.getFoto());
                pst.executeUpdate();
            }
            
            medico.setCodigoMedico(medico.getCodigoMedico());
            sql="INSERT INTO Medico(codigoMedico,idEspecialidad,numeroColegiatura,"
                    + "activo) VALUES(?,?,?,1)";
            pst=con.prepareStatement(sql);
            pst.setString(1,medico.getCodigoMedico());
            pst.setInt(2,medico.getEspecialidad().getIdEspecialidad());
            pst.setString(3,medico.getNumeroColegiatura());
            pst.executeUpdate();
            resultado=medico.getCodigoMedico();
            

            System.out.println("Se ha registrado el medico..");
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
    public int modificar(Medico medico) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();

            String sql = "UPDATE Persona SET nombres = ?, apellidoPaterno = ?, apellidoMaterno = ?, " +
                         "telefono = ?, direccion = ?, email = ?, fechaNacimiento = ?, genero = ?, foto = ? " +
                         "WHERE docIdentidad = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, medico.getNombre());
            pst.setString(2, medico.getApellidoPaterno());
            pst.setString(3, medico.getApellidoMaterno());
            pst.setString(4, medico.getTelefono());
            pst.setString(5, medico.getDireccion());
            pst.setString(6, medico.getEmail());
            pst.setDate(7, Date.valueOf(medico.getFechaNacimiento()));
            pst.setString(8, String.valueOf(medico.getSexo()));
            pst.setBytes(9, medico.getFoto());
            pst.setString(10, medico.getDocIdentidad());
            resultado = pst.executeUpdate();

            sql = "UPDATE Medico SET idEspecialidad = ?, numeroColegiatura = ? " +
                  "WHERE codigoMedico = ?";
            pst = con.prepareStatement(sql);
            pst.setInt(1, medico.getEspecialidad().getIdEspecialidad());
            pst.setString(2, medico.getNumeroColegiatura());
            pst.setString(3, medico.getCodigoMedico());
            resultado += pst.executeUpdate();

            System.out.println("Se ha actualizado el medico...");
        } catch(SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return resultado;
    }

    @Override
    public int eliminar(String codigoMedico) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "UPDATE Medico SET activo = 0 WHERE codigoMedico = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, String.valueOf(codigoMedico));
            resultado = pst.executeUpdate();
            System.out.println("Se elimino al medico...");
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { con.close(); } catch (SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return resultado;
    }



    
    
    @Override
public Medico obtenerPorId(String codigoMedico) {
    Medico medico = null;
    try {
        con = DBManager.getInstance().getConnection();
        String sql = "SELECT p.docIdentidad, p.nombres, p.apellidoPaterno, " +
             "p.apellidoMaterno, p.telefono, p.direccion, p.email, p.fechaNacimiento, " +
             "p.genero, p.foto, m.numeroColegiatura, m.idEspecialidad, m.activo, e.nombre AS nombreEspecialidad " +
             "FROM Persona p " +
             "INNER JOIN Medico m ON p.docIdentidad = m.codigoMedico " +
             "INNER JOIN Especialidad e ON m.idEspecialidad = e.idEspecialidad " +
             "WHERE m.codigoMedico = ?";


        pst = con.prepareStatement(sql);
        pst.setString(1, codigoMedico);
        rs = pst.executeQuery();
        if (rs.next()) {
            medico = new Medico();
            medico.setCodigoMedico(rs.getString("docIdentidad"));
            medico.setDocIdentidad(rs.getString("docIdentidad"));
            medico.setNombre(rs.getString("nombres"));
            medico.setApellidoPaterno(rs.getString("apellidoPaterno"));
            medico.setApellidoMaterno(rs.getString("apellidoMaterno"));
            medico.setTelefono(rs.getString("telefono"));
            medico.setDireccion(rs.getString("direccion"));
            medico.setEmail(rs.getString("email"));
            medico.setFechaNacimiento(rs.getDate("fechaNacimiento").toLocalDate());
            medico.setSexo(rs.getString("genero").charAt(0));
            medico.setFoto(rs.getBytes("foto"));
            medico.setNumeroColegiatura(rs.getString("numeroColegiatura"));
            medico.setActivo(rs.getBoolean("activo"));
            medico.setEspecialidad(new Especialidad(rs.getString("nombreEspecialidad")));
        }
    } catch (SQLException ex) {
        System.out.println(ex.getMessage());
    } finally {
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
    }
    return medico;
}

        @Override
    public ArrayList<Medico> listarTodas() {
    ArrayList<Medico> medicos = new ArrayList<>();
    try {
        con = DBManager.getInstance().getConnection();
        String sql = "SELECT p.docIdentidad, p.nombres, p.apellidoPaterno, " +
                     "p.apellidoMaterno, p.telefono, p.direccion, p.email, p.fechaNacimiento, " +
                     "p.genero, p.foto, m.numeroColegiatura, m.activo, e.nombre AS nombreEspecialidad " +
                     "FROM Persona p " +
                     "INNER JOIN Medico m ON p.docIdentidad = m.codigoMedico " +
                     "INNER JOIN Especialidad e ON m.idEspecialidad = e.idEspecialidad";
        
        pst = con.prepareStatement(sql);
        rs = pst.executeQuery();
        while (rs.next()) {
            Medico medico = new Medico();
            medico.setCodigoMedico(rs.getString("docIdentidad"));
            medico.setDocIdentidad(rs.getString("docIdentidad"));
            medico.setNombre(rs.getString("nombres"));
            medico.setApellidoPaterno(rs.getString("apellidoPaterno"));
            medico.setApellidoMaterno(rs.getString("apellidoMaterno"));
            medico.setTelefono(rs.getString("telefono"));
            medico.setDireccion(rs.getString("direccion"));
            medico.setEmail(rs.getString("email"));
            medico.setFechaNacimiento(rs.getDate("fechaNacimiento").toLocalDate());
            medico.setSexo(rs.getString("genero").charAt(0));
            medico.setFoto(rs.getBytes("foto"));
            medico.setNumeroColegiatura(rs.getString("numeroColegiatura"));
            medico.setActivo(rs.getBoolean("activo"));
            medico.setEspecialidad(new Especialidad(rs.getString("nombreEspecialidad")));
            medicos.add(medico);
        }
    } catch(SQLException ex){
        System.out.println(ex.getMessage());
    } finally {
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
    }
    return medicos;
}
    
    
}
