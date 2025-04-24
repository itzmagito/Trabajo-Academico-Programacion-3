/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package pe.edu.pucp.cita.dao;

import java.util.ArrayList;
import pe.edu.pucp.cita.model.CitaMedica;

public interface CitaMedicaDAO {
    int insertar(CitaMedica citaMedica);
    int modificar(CitaMedica citaMedica);
    int eliminar(int idCitaMedica);
    CitaMedica obtenerPorId(int idCitaMedica);
    ArrayList<CitaMedica> listarTodas();
}
