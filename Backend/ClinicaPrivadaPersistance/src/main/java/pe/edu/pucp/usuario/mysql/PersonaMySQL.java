
package pe.edu.pucp.usuario.mysql;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import pe.edu.pucp.config.DBManager;
import pe.edu.pucp.usuario.dao.PersonaDAO;
import pe.edu.pucp.usuario.model.Persona;
public class PersonaMySQL implements PersonaDAO{
    private Connection con;
    private PreparedStatement pst;
    private ResultSet rs;

    @Override
    public int obtenerPorIdPadre(String docIdentidad) {
        
        int estoRetornara=0;
        try {
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT p.docIdentidad, p.nombres, p.apellidoPaterno, "
                       + "p.apellidoMaterno, p.telefono, p.direccion, "
                       + "p.email, p.fechaNacimiento, p.genero, p.foto "
                       + "FROM Persona p WHERE p.docIdentidad = ?";

            pst = con.prepareStatement(sql);
            pst.setString(1, docIdentidad);
            rs = pst.executeQuery();
            
            if (rs.next()) {
                // Solo si existe una fila en el ResultSet
                estoRetornara = 1;
            }
        } catch(SQLException ex){
            System.out.println(ex.getMessage());
        } finally {
            //Cerramos la conexión.
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return estoRetornara;
    }

    @Override
    public int insertar(Persona modelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    @Override
    public int modificar(Persona modelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    @Override
    public int eliminar(int idModelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    @Override
    public ArrayList<Persona> listarTodos() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    @Override
    public int eliminar(String idModelo) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
    

}
