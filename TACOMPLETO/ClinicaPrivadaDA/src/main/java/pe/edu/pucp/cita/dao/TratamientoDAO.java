/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package pe.edu.pucp.cita.dao;

import java.util.ArrayList;
import pe.edu.pucp.cita.model.Tratamiento;

public interface TratamientoDAO {
    int insertar(Tratamiento tratamiento, int idCita);
    int modificar(Tratamiento tratamiento, int idCita);
    //int eliminar(int idTratamiento);
    Tratamiento obtenerPorId(int idCita);
    //ArrayList<Tratamiento> listarTodas();
}
