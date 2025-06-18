/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package pe.edu.pucp.usuario.mysql;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import pe.edu.pucp.config.DBManager;
import pe.edu.pucp.usuario.dao.DisponibilidadDAO;
import pe.edu.pucp.usuario.model.Disponibilidad;
/**
 *
 * @author andre
 */
public class DisponibilidadMySQL implements DisponibilidadDAO{

    @Override
    public int insertar(Disponibilidad disponibilidad) {
            Map<Integer, Object> parametrosSalida = new HashMap<>();
            Map<Integer, Object> parametrosEntrada = new HashMap<>();

            parametrosSalida.put(1, Types.INTEGER); // _idConsultorio
            parametrosEntrada.put(2, disponibilidad.getDia().toString());
            SimpleDateFormat sdfHora = new SimpleDateFormat("HH:mm:ss");
            String horaFormateada = sdfHora.format(disponibilidad.getHoraInicio());
            parametrosEntrada.put(3,horaFormateada);
            String horaFinFormateada = sdfHora.format(disponibilidad.getHoraFin());
            parametrosEntrada.put(4, horaFinFormateada);
            parametrosEntrada.put(5,disponibilidad.getMedico().getCodigoMedico());
            parametrosEntrada.put(6, disponibilidad.isActivo() ? 1 : 0);

            DBManager.getInstance().ejecutarProcedimiento("insertar_disponibilidad", parametrosEntrada, parametrosSalida);
            disponibilidad.setIdDisponibilidad((int) parametrosSalida.get(1));

            System.out.println("Se ha insertado la disponibilidad correctamente.");
            return disponibilidad.getIdDisponibilidad();
    }

    @Override
    public int modificar(Disponibilidad modelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    @Override
    public int eliminar(int idModelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    @Override
    public int eliminar(String idModelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    @Override
    public ArrayList<Disponibilidad> listarTodos() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
    
}
