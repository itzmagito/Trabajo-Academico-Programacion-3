package pe.edu.pucp.cita.mysql;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import pe.edu.pucp.cita.dao.CitaMedicaDAO;
import pe.edu.pucp.cita.model.CitaMedica;
import pe.edu.pucp.cita.model.EstadoCita;
import pe.edu.pucp.cita.model.HistorialClinico;
import pe.edu.pucp.cita.model.Modalidad;
import pe.edu.pucp.config.DBManager;
import pe.edu.pucp.empresa.model.Consultorio;
import pe.edu.pucp.usuario.model.Medico;
import pe.edu.pucp.usuario.model.Paciente;

public class CitaMedicaMySQL implements CitaMedicaDAO{
    
    private ResultSet rs;
    
    @Override
    public int insertar(CitaMedica citaMedica) {
        
        Map<Integer,Object> parametrosSalida = new HashMap<>();
        Map<Integer,Object> parametrosEntrada = new HashMap<>();
        parametrosSalida.put(1, Types.INTEGER);
        parametrosEntrada.put(2, citaMedica.getIdCita());
        parametrosEntrada.put(3, citaMedica.getFecha());
        parametrosEntrada.put(4, citaMedica.getHora());
        parametrosEntrada.put(5, citaMedica.getPrecio());
        parametrosEntrada.put(6, citaMedica.getEstado().toString());
        parametrosEntrada.put(7, citaMedica.getModalidad().toString());
        parametrosEntrada.put(8, citaMedica.getPaciente().getCodigoPaciente());
        parametrosEntrada.put(9, citaMedica.getMedico().getCodigoMedico());
        parametrosEntrada.put(10, citaMedica.getConsultorio().getIdConsultorio());
        parametrosEntrada.put(11, citaMedica.getHistorialClinico().getIdHistorial());
        parametrosEntrada.put(12, citaMedica.isActivo());
        DBManager.getInstance().ejecutarProcedimiento("insertar_cita_medica", parametrosEntrada, parametrosSalida);
        citaMedica.setIdCita((int) parametrosSalida.get(1));
        System.out.println("Se ha realizado el registro de la cita");
        return citaMedica.getIdCita();
    }
    
    @Override
    public int modificar(CitaMedica citaMedica) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        parametrosEntrada.put(1, citaMedica.getIdCita());
        parametrosEntrada.put(2, citaMedica.getFecha());
        parametrosEntrada.put(3, citaMedica.getHora());
        parametrosEntrada.put(4, citaMedica.getPrecio());
        parametrosEntrada.put(5, citaMedica.getEstado().toString());
        parametrosEntrada.put(6, citaMedica.getModalidad().toString());
        parametrosEntrada.put(7, citaMedica.getPaciente().getCodigoPaciente());
        parametrosEntrada.put(8, citaMedica.getMedico().getCodigoMedico());
        parametrosEntrada.put(9, citaMedica.getConsultorio().getIdConsultorio());
        parametrosEntrada.put(10, citaMedica.getHistorialClinico().getIdHistorial());
        parametrosEntrada.put(11, citaMedica.isActivo());
        int resultado = DBManager.getInstance().ejecutarProcedimiento("modificar_cita_medica_administrador", parametrosEntrada, null);
        System.out.println("Se ha realizado la modificacion de la cita");
        return resultado;
    }
    
    @Override
    public int eliminar(int idCitaMedica) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        parametrosEntrada.put(1, idCitaMedica);
        int resultado = DBManager.getInstance().ejecutarProcedimiento("eliminar_cita_medica", parametrosEntrada, null);
        System.out.println("Se ha realizado la eliminacion de la cita");
        return resultado;
    }
    
    @Override
    public ArrayList<CitaMedica> listarTodos() {
        ArrayList<CitaMedica> citas = null;
        rs = DBManager.getInstance().ejecutarProcedimientoLectura("listar_citas_medicas", null);
        System.out.println("Lectura de citas...");
        try{
            while(rs.next()){
                if(citas == null) citas = new ArrayList<>();
                CitaMedica cita = new CitaMedica();
                
                // Asignar los valores desde el ResultSet a los atributos del objeto CitaMedica
                cita.setIdCita(rs.getInt("idCitaMedica"));
                cita.setFecha(rs.getDate("fecha").toLocalDate());
                cita.setHora(rs.getTime("hora").toLocalTime());
                cita.setPrecio(rs.getDouble("precio"));
                // Manejamos con ENUM
                cita.setEstado(EstadoCita.valueOf(rs.getString("estado")));
                cita.setModalidad(Modalidad.valueOf(rs.getString("modalidad")));
                
                // Obtener relaciones de otras tablas
                Paciente paciente = new Paciente();
                paciente.setCodigoPaciente(rs.getString("codigoPaciente"));
                cita.setPaciente(paciente);
                
                Medico medico = new Medico();
                medico.setCodigoMedico(rs.getString("codigoMedico"));
                cita.setMedico(medico);
                
                Consultorio consultorio = new Consultorio();
                consultorio.setIdConsultorio(rs.getInt("idConsultorio"));
                cita.setConsultorio(consultorio);
                
                HistorialClinico historial = new HistorialClinico();
                historial.setIdHistorial(rs.getInt("idHistorial"));
                cita.setHistorialClinico(historial);
                
                cita.setActivo(true);
                
                citas.add(cita);
            }
        }catch(SQLException ex){
            System.out.println("ERROR: " + ex.getMessage());
        }finally{
            DBManager.getInstance().cerrarConexion();
        }
        return citas;
    }
    
    
    
    @Override
    public int modificarCitaMedico(CitaMedica citaMedica) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        parametrosEntrada.put(1, citaMedica.getIdCita());
        parametrosEntrada.put(2, citaMedica.getHora());
        parametrosEntrada.put(3, citaMedica.getEstado().toString());
        parametrosEntrada.put(4, citaMedica.getModalidad().toString());
        parametrosEntrada.put(5, citaMedica.isActivo());
        int resultado = DBManager.getInstance().ejecutarProcedimiento("modificar_cita_medica_medico", parametrosEntrada, null);
        System.out.println("Se ha realizado la modificacion de la cita");
        return resultado;
    }
    @Override
    public int modificarCitaPaciente(CitaMedica citaMedica) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();

        parametrosEntrada.put(1, citaMedica.getIdCita());
        parametrosEntrada.put(2, citaMedica.getHora()); 
        parametrosEntrada.put(3, citaMedica.getModalidad().toString()); 
        parametrosEntrada.put(4, citaMedica.isActivo()); 

        int resultado = DBManager.getInstance().ejecutarProcedimiento("modificar_cita_medica_paciente", parametrosEntrada, null);

        System.out.println("Se ha realizado la modificación de la cita médica.");

        return resultado; 
    }

    
    @Override
    public int cancelarCitaMedica(int idCitaMedica) {
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        parametrosEntrada.put(1, idCitaMedica);

        int resultado = DBManager.getInstance().ejecutarProcedimiento("cancelar_cita", parametrosEntrada, null);

        System.out.println("La cita médica con ID " + idCitaMedica + " ha sido cancelada correctamente.");

        return resultado;
    }
    
    @Override
    public ArrayList<CitaMedica> obtenerCitasPorFecha(LocalDate fechaInicio, LocalDate fechaFin) {
        ArrayList<CitaMedica> citas = new ArrayList<>();
        
        Map<Integer, Object> parametrosEntrada = new HashMap<>();
        parametrosEntrada.put(1, fechaInicio);
        parametrosEntrada.put(2, fechaFin);
        
        // Ejecutar el procedimiento para obtener citas médicas por fecha
        rs = DBManager.getInstance().ejecutarProcedimientoLectura("reporte_citas_por_fecha", parametrosEntrada);

        System.out.println("Lectura de citas médicas entre las fechas " + fechaInicio + " y " + fechaFin);

        try {
            while (rs.next()) {
                CitaMedica cita = new CitaMedica();
                cita.setIdCita(rs.getInt("idCitaMedica"));
                cita.setFecha(rs.getDate("fecha").toLocalDate());
                cita.setHora(rs.getTime("hora").toLocalTime());
                cita.setPrecio(rs.getDouble("precio"));
                cita.setEstado(EstadoCita.valueOf(rs.getString("estado")));
                cita.setModalidad(Modalidad.valueOf(rs.getString("modalidad")));
                
                // Obtener relaciones de otras tablas
                Paciente paciente = new Paciente();
                paciente.setCodigoPaciente(rs.getString("codigoPaciente"));
                cita.setPaciente(paciente);
                
                Medico medico = new Medico();
                medico.setCodigoMedico(rs.getString("codigoMedico"));
                cita.setMedico(medico);
                
                Consultorio consultorio = new Consultorio();
                consultorio.setIdConsultorio(rs.getInt("idConsultorio"));
                cita.setConsultorio(consultorio);
                
                HistorialClinico historial = new HistorialClinico();
                historial.setIdHistorial(rs.getInt("idHistorial"));
                cita.setHistorialClinico(historial);
                
                cita.setActivo(true);

                citas.add(cita);
            }
        } catch (SQLException ex) {
            System.out.println("ERROR: " + ex.getMessage());
        } finally {
            DBManager.getInstance().cerrarConexion();
        }

        return citas;
    }

    @Override
    public int eliminar(String idModelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
