
package pe.edu.pucp.config;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;


public class DBManager {
    private static DBManager dbManager;
    private Properties datos;
    private final String hostname ;
    private final String usuario ;
    private final String password;
    private final String database;
    private final String puerto ;
    private final String url;
    private Connection con;
    private String rutaArchivo="db.properties";
    
    
      private DBManager(){
        //lectura del archivo properties
        datos=new Properties();
        try{
            InputStream inputStream
                    = getClass().getClassLoader().getResourceAsStream(rutaArchivo);
            datos.load(inputStream);
        }catch(IOException ex){
            System.out.println(ex.getMessage());
        }
        hostname=datos.getProperty("hostname");
        usuario=datos.getProperty("usuario");
        password=datos.getProperty("password");
        puerto=datos.getProperty("puerto");
        database=datos.getProperty("database");
        this.url= "jdbc:mysql://"+hostname + ":" + puerto +"/"+database;
    }
    
    public static DBManager getInstance(){
        if(dbManager==null) dbManager=new DBManager();
        return dbManager;
    }
    //nos permite obtener una conexion con la base de datos
    public Connection getConnection(){
        
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            con=DriverManager.getConnection(url,usuario,password);
             System.out.println("Se establecio la conexion con la BD");
        }catch(ClassNotFoundException | SQLException ex){
            System.out.println(ex.getMessage());
        }
        return con;
     }

}
