package database;

import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;

public class ConnectionDB {
    public static Connection getConnection(){
        Connection conn;
        try{
            String driver = "com.mysql.cj.jdbc.Driver";
            String url = "jdbc:mysql://localhost:3306/ClayHavenShop";
            String username = "root";
            String pass = "Thanhhuong@3";
            
            Class.forName(driver);
            conn = DriverManager.getConnection(url, username, pass);
            return conn;
        }
        catch(SQLException e){
            return null;
        }
        catch(ClassNotFoundException ex){
            Logger.getLogger(ConnectionDB.class.getName()).log(Level.SEVERE, null, ex);
            return null;
        }
    }
}
