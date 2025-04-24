/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package pe.edu.pucp.cita.mysql;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import pe.edu.pucp.cita.dao.TratamientoDAO;
import pe.edu.pucp.cita.model.Tratamiento;
import pe.edu.pucp.config.DBManager;

public class TratamientoMySQL implements TratamientoDAO{
    private Connection con;
    private PreparedStatement pst;
    private ResultSet rs;
    @Override
    public int insertar(Tratamiento tratamiento, int idCita) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "INSERT Tratamiento(descripcionTratamiento,idCitaMedica) VALUES (?,?)";
            pst = con.prepareStatement(sql);
            pst.setString(1, tratamiento.getDescripcionTratamiento());
            pst.setInt(2, idCita);
            resultado = pst.executeUpdate();
            System.out.println("Se inserto el tratamiento en la cita con id:"+idCita);
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        } finally {
            try{con.close();}catch(SQLException e){System.out.println(e.getMessage());}
        }
        return resultado;
    }

    @Override
    public int modificar(Tratamiento tratamiento, int idCita) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "UPDATE Tratamiento SET descripcionTratamiento = ? WHERE idCitaMedica = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, tratamiento.getDescripcionTratamiento());
            pst.setInt(2, idCita);
            resultado = pst.executeUpdate();
            System.out.println("Se modifico el tratamiento en la cita con id:"+idCita);
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        } finally {
            try{con.close();}catch(SQLException e){System.out.println(e.getMessage());}
        }
        return resultado;
    }

    @Override
    public Tratamiento obtenerPorId(int idCita) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
    
}
