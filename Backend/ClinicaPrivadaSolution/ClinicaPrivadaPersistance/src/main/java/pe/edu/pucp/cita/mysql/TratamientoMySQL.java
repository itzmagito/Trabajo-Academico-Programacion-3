package pe.edu.pucp.cita.mysql;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import pe.edu.pucp.cita.dao.TratamientoDAO;
import pe.edu.pucp.cita.model.Tratamiento;
import pe.edu.pucp.config.DBManager;

public class TratamientoMySQL implements TratamientoDAO{

    private ResultSet rs;
    @Override
    public int insertar(Tratamiento tratamiento) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        Map<Integer, Object> parametrosSalida = new HashMap<>();
        
        parametrosEntrada.put(1, tratamiento.getIdTratamiento());
        parametrosEntrada.put(2, tratamiento.getDescripcionTratamiento());
        
        DBManager.getInstance().ejecutarProcedimiento("insertar_tratamiento", parametrosEntrada, parametrosSalida);
        
        tratamiento.setIdTratamiento((int) parametrosSalida.get(1));
        
        System.out.println("Se ha registrado el tratamiento correctamente.");
        
        return tratamiento.getIdTratamiento();
    }

    
    @Override
    public int modificar(Tratamiento tratamiento) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        
        parametrosEntrada.put(1, tratamiento.getIdTratamiento());
        parametrosEntrada.put(2, tratamiento.getDescripcionTratamiento());
        
        int resultado = DBManager.getInstance().ejecutarProcedimiento("modificar_tratamiento", parametrosEntrada, null);
        
        System.out.println("Se ha realizado la modificación del tratamiento.");
        
        return resultado;
    }
    
    @Override
    public int eliminar(int idTratamiento) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        
        parametrosEntrada.put(1, idTratamiento);
        
        int resultado = DBManager.getInstance().ejecutarProcedimiento("eliminar_tratamiento", parametrosEntrada, null);
        
        System.out.println("El tratamiento con ID " + idTratamiento + " ha sido eliminado correctamente.");
        
        return resultado;  
    }

    public ArrayList<Tratamiento> listarTodos() {
        ArrayList<Tratamiento> tratamientos = new ArrayList<>();
        
        rs = DBManager.getInstance().ejecutarProcedimientoLectura("idTratamiento", null);
        System.out.println("Lectura de tratamientos...");

        try {
            while (rs.next()) {
                Tratamiento tratamiento = new Tratamiento();
                
                tratamiento.setIdTratamiento(rs.getInt("idTratamiento"));
                tratamiento.setDescripcionTratamiento(rs.getString("descripcionTratamiento"));
                tratamiento.setActivo(true);
                
                tratamientos.add(tratamiento);
            }
        } catch (SQLException ex) {
            System.out.println("ERROR: " + ex.getMessage());
        } finally {
            DBManager.getInstance().cerrarConexion();
        }
        
        return tratamientos;
    }
    
    @Override
    public Tratamiento obtenerPorId(int idTratamiento) {
        Tratamiento tratamiento = null;
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        parametrosEntrada.put(1, idTratamiento);
        rs = DBManager.getInstance().ejecutarProcedimientoLectura("idTratamiento", parametrosEntrada);
        System.out.println("Lectura de tratamiento...");
        try{
            if(rs.next()){
                tratamiento = new Tratamiento();
                tratamiento.setIdTratamiento(rs.getInt("idTratamiento"));
                tratamiento.setDescripcionTratamiento(rs.getString("descripcionTratamiento"));
                tratamiento.setActivo(true);
            }
        }catch(SQLException ex){
            System.out.println("ERROR: " + ex.getMessage());
        }finally{
            DBManager.getInstance().cerrarConexion();
        }
        return tratamiento;
    }

    @Override
    public int eliminar(String idModelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
