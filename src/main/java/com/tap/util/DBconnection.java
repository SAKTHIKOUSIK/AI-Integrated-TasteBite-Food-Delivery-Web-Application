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

            // Check if running on Heroku
            String dbUrl = System.getenv("CLEARDB_DATABASE_URL"); // Heroku provides this
            if (dbUrl != null) {
                // Parse Heroku ClearDB URL
                try {
                    URI dbUri = new URI(dbUrl);
                    String username = dbUri.getUserInfo().split(":")[0];
                    String password = dbUri.getUserInfo().split(":")[1];
                    String dbUrlJdbc = "jdbc:mysql://" + dbUri.getHost() + dbUri.getPath() + "?reconnect=true";
                    con = DriverManager.getConnection(dbUrlJdbc, username, password);
                } catch (URISyntaxException e) {
                    e.printStackTrace();
                }
            } else {
                // Local DB for testing
                String URL = "jdbc:mysql://localhost:3306/fooddeliverydb";
                String USERNAME = "root";
                String PASSWORD = "Sakthi@123";
                con = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        return con;
    }
}
