package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class Utildb {
    public static Connection connexion() throws Exception{
        try{
            Class.forName("org.mariadb.jdbc.Driver");
            return DriverManager.getConnection("jdbc:mariadb://localhost:3306/Sante","root","");
        }catch(Exception e){
            throw e;
        }
    }
}
