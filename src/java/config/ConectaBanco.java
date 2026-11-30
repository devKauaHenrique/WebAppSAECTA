
package config;
import java.sql.*;

public class ConectaBanco {
    public static Connection conectar() throws ClassNotFoundException{
        Connection conn = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/gerenciamento","root","");
        } catch (Exception ex) {
            System.out.println("Erro - SQL: " + ex);
        }        
        return conn;
    }
}
