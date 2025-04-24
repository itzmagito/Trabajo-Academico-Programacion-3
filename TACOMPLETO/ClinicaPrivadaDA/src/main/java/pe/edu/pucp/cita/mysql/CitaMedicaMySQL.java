
package pe.edu.pucp.cita.mysql;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import pe.edu.pucp.cita.dao.CitaMedicaDAO;
import pe.edu.pucp.cita.model.CitaMedica;
import pe.edu.pucp.cita.model.EstadoCita;
import pe.edu.pucp.cita.model.Modalidad;
import pe.edu.pucp.config.DBManager;

public class CitaMedicaMySQL implements CitaMedicaDAO{
    private Connection con;
    private PreparedStatement pst;
    private ResultSet rs;
    
    @Override
    public int insertar(CitaMedica citaMedica) {
        int resultado=0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "INSERT INTO CitaMedica(fecha,hora,precio,estado,modalidad,codigoPaciente"
                    + ",codigoMedico,idConsultorio) "
                    + " VALUES (?,?,?,?,?,?,?,?)";
            pst = con.prepareStatement(sql);
            pst.setDate(1, java.sql.Date.valueOf(citaMedica.getFecha()));
            pst.setTime(2, java.sql.Time.valueOf(citaMedica.getHora()));
            pst.setDouble(3,citaMedica.getPrecio());
            pst.setString(4, citaMedica.getEstado().name());
            pst.setString(5,citaMedica.getModalidad().name());
            pst.setString(6,citaMedica.getPaciente().getCodigoPaciente());
            pst.setString(7,citaMedica.getMedico().getCodigoMedico());
            pst.setInt(8, citaMedica.getConsultorio().getIdConsultorio());
            pst.executeUpdate();
            sql = "SELECT @@last_insert_id AS id";
            pst = con.prepareStatement(sql);
            rs = pst.executeQuery();
            rs.next();
            citaMedica.setIdCita(rs.getInt("id"));
            resultado = citaMedica.getIdCita();
            System.out.println("Se ha registrado la cita medica");
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }finally{
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return resultado;
    }

    @Override
    public int modificar(CitaMedica citaMedica) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "UPDATE CitaMedica SET estado = ?, modalidad = ? WHERE idCitaMedica = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, citaMedica.getEstado().name());
            pst.setString(2, citaMedica.getModalidad().name());
            pst.setInt(3, citaMedica.getIdCita());
            resultado= pst.executeUpdate();
            System.out.println("Se ha actualizado la cita...");
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        } finally {
            try{con.close();}catch(SQLException e){System.out.println(e.getMessage());}
        }
        return resultado;
    }

    @Override
    public int eliminar(int idCitaMedica) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "UPDATE CitaMedica SET estado = 'CANCELADA' WHERE idCitaMedica =" +idCitaMedica;
            pst = con.prepareStatement(sql);
            pst.executeUpdate();
            System.out.println("Se ha eliminado la cita...");
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        } finally {
            try{con.close();}catch(SQLException e){System.out.println(e.getMessage());}
        }
        return resultado;
    }

    @Override
    public CitaMedica obtenerPorId(int idCitaMedica) {
        CitaMedica citaMedica = new CitaMedica();
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT fecha,hora,precio,estado,modalidad FROM CitaMedica WHERE estado"
                    + "='PROGRAMADA' AND idCitaMedica ="+idCitaMedica;
            pst = con.prepareStatement(sql);
            rs = pst.executeQuery(sql);
            while(rs.next()){
                citaMedica.setFecha(rs.getDate("fecha").toLocalDate());
                citaMedica.setHora(rs.getTime("hora").toLocalTime());
                citaMedica.setPrecio(rs.getDouble("precio"));
                citaMedica.setEstado(EstadoCita.valueOf(rs.getString("estado")));
                citaMedica.setModalidad(Modalidad.valueOf(rs.getString("modalidad")));
            }
            System.out.println("Se obtuvo la cita...");
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }finally{
            try{con.close();}catch(SQLException e){System.out.println(e.getMessage());}
            try{rs.close();}catch(SQLException e){System.out.println(e.getMessage());}
        }
        return citaMedica;
    }

    @Override
    public ArrayList<CitaMedica> listarTodas() {
        ArrayList<CitaMedica> citasMedicas = new ArrayList<>();
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT fecha,hora,precio,estado,modalidad FROM CitaMedica WHERE estado"
                    + "='PROGRAMADA'";
            pst = con.prepareStatement(sql);
            rs = pst.executeQuery(sql);
            while(rs.next()){
                CitaMedica cita = new CitaMedica();
                cita.setFecha(rs.getDate("fecha").toLocalDate());
                cita.setHora(rs.getTime("hora").toLocalTime());
                cita.setPrecio(rs.getDouble("precio"));
                cita.setEstado(EstadoCita.valueOf(rs.getString("estado")));
                cita.setModalidad(Modalidad.valueOf(rs.getString("modalidad")));
                citasMedicas.add(cita);
            }
            System.out.println("Se obtuvo la lista de citas...");
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }finally{
            try{con.close();}catch(SQLException e){System.out.println(e.getMessage());}
            try{rs.close();}catch(SQLException e){System.out.println(e.getMessage());}
        }
        return citasMedicas;
    }
}
