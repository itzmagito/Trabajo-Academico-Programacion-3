/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package pe.edu.pucp.empresa.mysql;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import pe.edu.pucp.config.DBManager;
import pe.edu.pucp.empresa.dao.EspecialidadDAO;
import pe.edu.pucp.empresa.model.Especialidad;

public class EspecialidadMySQL implements EspecialidadDAO {
    private Connection con;
    private PreparedStatement pst;
    private ResultSet rs;

    @Override

    public int insertar(Especialidad especialidad) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "INSERT INTO Especialidad(nombre) VALUES(?)";
            pst = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            pst.setString(1, especialidad.getNombre());

            resultado = pst.executeUpdate();

            // esto es pal id , que en el sql se incrementa solo
            rs = pst.getGeneratedKeys();
            if (rs.next()) {
                especialidad.setIdEspecialidad(rs.getInt(1));
            }

            System.out.println("Se inserto correctamente la especlidad:" + especialidad.getNombre());
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return resultado;
    }


    @Override
    //le pasamos la especidaldi con el id que tenia con el nuevo nombre
    public int modificar(Especialidad especialidad) {
        int resultado = 0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "UPDATE Especialidad SET nombre = ? WHERE idEspecialidad = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, especialidad.getNombre());
            pst.setInt(2, especialidad.getIdEspecialidad());
            resultado = pst.executeUpdate();
            System.out.println("Especialidad actualizada: " + especialidad.getIdEspecialidad());
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { if (con != null) con.close(); } catch (SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return resultado;
    }

    @Override
    public ArrayList<Especialidad> listarTodas() {
        ArrayList<Especialidad> especialidades = new ArrayList<>();
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT idEspecialidad, nombre FROM Especialidad";
            pst = con.prepareStatement(sql);
            rs = pst.executeQuery();
            while (rs.next()) {
                Especialidad e = new Especialidad();
                e.setIdEspecialidad(rs.getInt("idEspecialidad"));
                e.setNombre(rs.getString("nombre"));
                especialidades.add(e);
            }
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return especialidades;
    }

    @Override
    public Especialidad obtenerPorId(int idEspecialidad) {
        Especialidad especialidad = null;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT nombre FROM Especialidad WHERE idEspecialidad = ?";
            pst = con.prepareStatement(sql);
            pst.setInt(1, idEspecialidad);
            rs = pst.executeQuery();
            if (rs.next()) {
                especialidad = new Especialidad();
                especialidad.setIdEspecialidad(idEspecialidad);
                especialidad.setNombre(rs.getString("nombre"));
            }
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return especialidad;
    }
}
