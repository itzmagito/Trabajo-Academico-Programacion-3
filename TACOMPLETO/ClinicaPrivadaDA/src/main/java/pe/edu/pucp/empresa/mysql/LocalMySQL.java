
package pe.edu.pucp.empresa.mysql;

import pe.edu.pucp.config.DBManager;
import pe.edu.pucp.empresa.dao.LocalDAO;
import pe.edu.pucp.empresa.model.Empresa;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.sql.Date;
import java.sql.SQLException;
import pe.edu.pucp.empresa.model.Local;

public class LocalMySQL implements LocalDAO{
    private Connection con;
    private PreparedStatement pst;
    private ResultSet rs;
    
    @Override
    public int insertar(Local local){
        int resultado=0;
        
        try{
            con = DBManager.getInstance().getConnection();
            String sql = "INSERT INTO Local(direccion,ubigeo,ciudad,"
                    + "departamento,idEmpresa,activo) VALUES(?,?,?,?,?,1)";
            
            pst=con.prepareStatement(sql);
            //pst.setInt(1, local.getIdLocal());
            pst.setString(1, local.getDireccion());
            pst.setString(2, local.getUbigeo());
            pst.setString(3, local.getCiudad());
            pst.setString(4, local.getDepartamento());
            pst.setInt(5, local.getEmpresa().getIdEmpresa());
            pst.executeUpdate();
            
            sql = "SELECT @@last_insert_id AS id";
            pst = con.prepareStatement(sql);
            rs = pst.executeQuery();
            rs.next();
            local.setIdLocal(rs.getInt("id"));
            
            resultado = local.getIdLocal();
            
            System.out.println("Se ha registrado el local.");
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
    public int modificar(Local local){
        int resultado = 0;

        try {
            con = DBManager.getInstance().getConnection();
            String sql = "UPDATE Local SET direccion = ?, ubigeo = ?, ciudad = ?, "
                       + "departamento = ?, idEmpresa = ? WHERE idLocal = ?";

            pst = con.prepareStatement(sql);
            pst.setString(1, local.getDireccion());
            pst.setString(2, local.getUbigeo());
            pst.setString(3, local.getCiudad());
            pst.setString(4, local.getDepartamento());
            pst.setInt(5, local.getEmpresa().getIdEmpresa());
            pst.setInt(6, local.getIdLocal());

            resultado = pst.executeUpdate();

            System.out.println("Se ha modificado el local.");
        } catch(SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { con.close(); } catch(SQLException ex) {
                System.out.println(ex.getMessage());
            }
        }

        return resultado;
    }
    
    @Override
    public int eliminar(int local){
        int resultado = 0;

        try {
            con = DBManager.getInstance().getConnection();
            String sql = "UPDATE Local SET activo = 0 WHERE idLocal = "+local;

            pst = con.prepareStatement(sql);
            resultado = pst.executeUpdate();

            System.out.println("Se ha eliminado el local.");
        } catch(SQLException ex) {
            System.out.println(ex.getMessage());
        } finally {
            try { con.close(); } catch(SQLException ex) {
                System.out.println(ex.getMessage());
            }
        }
        return resultado;
    }
    
    @Override
    public ArrayList<Local> listarTodas() {
        ArrayList<Local> locales = new ArrayList<>();
        try{
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT idLocal, direccion, ubigeo, ciudad, departamento FROM Local WHERE activo = 1";
            pst = con.prepareStatement(sql);
            rs = pst.executeQuery();
            while(rs.next()){
                Local local = new Local();
                local.setIdLocal(rs.getInt("idLocal"));
                local.setDireccion(rs.getString("direccion"));
                local.setUbigeo(rs.getString("ubigeo"));
                local.setCiudad(rs.getString("ciudad"));
                local.setDepartamento(rs.getString("departamento"));
                local.setActivo(true);
                locales.add(local);
            }
            
        }catch(SQLException ex){
            System.out.println(ex.getMessage());
        }finally{
            try{rs.close();}catch(SQLException ex){System.out.println(ex.getMessage());}
            try{con.close();}catch(SQLException ex){System.out.println(ex.getMessage());}
        }
        return locales;
    }
    
    @Override
    public Local obtenerLocalPorId(int idLocal){
        Local local = new Local();
        local.setActivo(false);
        try{
            con = DBManager.getInstance().getConnection();
            String sql = "SELECT idLocal, direccion, ubigeo, ciudad, departamento FROM Local WHERE activo = 1 AND idLocal ="+idLocal;
            pst = con.prepareStatement(sql);
            rs = pst.executeQuery();
            while(rs.next()){
                local.setIdLocal(rs.getInt("idLocal"));
                local.setDireccion(rs.getString("direccion"));
                local.setUbigeo(rs.getString("ubigeo"));
                local.setCiudad(rs.getString("ciudad"));
                local.setDepartamento(rs.getString("departamento"));
                local.setActivo(true);
            }
            
        } catch(SQLException ex){
            System.out.println(ex.getMessage());
        } finally {
            try { rs.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
            try { con.close(); } catch(SQLException ex) { System.out.println(ex.getMessage()); }
        }
        return local;
    }
}
