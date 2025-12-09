//package com.tap.util;
//import java.sql.Connection;
//import java.sql.DriverManager;
//import java.sql.SQLException;
//
//public class DBconnection {
//	private static String URL="jdbc:mysql://localhost:3306/fooddeliverydb";
//	private static String USERNAME="root";
//	private static String PASSWORD="Sakthi@123";
//	private static Connection con;
//	
//	public static Connection getConnection() {
//		
//		try {
//			Class.forName("com.mysql.cj.jdbc.Driver");
//			con=DriverManager.getConnection(URL, USERNAME, PASSWORD);
//		} catch (ClassNotFoundException e) {
//			e.printStackTrace();
//		} catch (SQLException e) {
//			e.printStackTrace();
//		}
//		return con;
//		
//	}
//}


package com.tap.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.net.URI;
import java.net.URISyntaxException;

public class DBconnection {
    private static Connection con;

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Check for Render DATABASE_URL (priority 1)
            String dbUrl = System.getenv("DATABASE_URL");
            
            // Check for Heroku ClearDB URL (priority 2)
            if (dbUrl == null) {
                dbUrl = System.getenv("CLEARDB_DATABASE_URL");
            }
            
            if (dbUrl != null) {
                // Parse database URL (works for both Render and Heroku)
                try {
                    URI dbUri = new URI(dbUrl);
                    String username = dbUri.getUserInfo().split(":")[0];
                    String password = dbUri.getUserInfo().split(":")[1];
                    
                    // Build JDBC URL with SSL and timezone settings
                    String dbUrlJdbc = "jdbc:mysql://" + dbUri.getHost() + 
                                      (dbUri.getPort() != -1 ? ":" + dbUri.getPort() : "") + 
                                      dbUri.getPath() + 
                                      "?useSSL=true&serverTimezone=UTC&allowPublicKeyRetrieval=true";
                    
                    con = DriverManager.getConnection(dbUrlJdbc, username, password);
                    System.out.println("Connected to cloud database successfully!");
                } catch (URISyntaxException e) {
                    e.printStackTrace();
                }
            } else {
                // Local DB for testing
                String URL = "jdbc:mysql://localhost:3306/fooddeliverydb?useSSL=false&serverTimezone=UTC";
                String USERNAME = "root";
                String PASSWORD = "Sakthi@123";
                con = DriverManager.getConnection(URL, USERNAME, PASSWORD);
                System.out.println("Connected to local database successfully!");
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        return con;
    }
}
