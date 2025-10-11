//package com.tap.DAOimpl;
//
//import java.sql.Connection;
//import java.sql.DriverManager;
//import java.sql.PreparedStatement;
//import java.sql.SQLException;
//import java.sql.Timestamp;
//import java.util.List;
//
//import com.tap.DAO.UserDAO;
//import com.tap.modules.User;
//
//public class UserDAOimpl implements UserDAO {
//	
//	private String URL="jdbc:mysql://localhost:3306/dao_design";
//	private String USERNAME="root";
//	private String PASSWORD="Sakthi@123";
//	private String INSERT="INSERT into `user`(`userId`,`name`,`username`,`password`,`email`,"
//			+ "`phoneNumber`,`address`,`role`,`createdDate`,`lastLoginDate`)"+
//			"values(?,?,?,?,?,?,?,?,?,?)";
//
//	@Override
//	public void addUser(User user) {
//		
//		try {
//			Class.forName("com.mysql.cj.jdbc.Driver");
//			
//			Connection con=DriverManager.getConnection(URL, USERNAME, PASSWORD);
//			
//			PreparedStatement pstmt=con.prepareStatement(INSERT);
//			
//			pstmt.setInt(1, user.getUserId());
//			pstmt.setString(2, user.getName());
//			pstmt.setString(3, user.getUsername());
//			pstmt.setString(4, user.getPassword());
//			pstmt.setString(5, user.getEmail());
//			pstmt.setString(6, user.getPhoneNumber());
//			pstmt.setString(7, user.getAddress());
//			pstmt.setString(8, user.getRole());
//			pstmt.setTimestamp(9, new Timestamp(System.currentTimeMillis()));
//			pstmt.setTimestamp(10, new Timestamp(System.currentTimeMillis()));
//			
//			int res=pstmt.executeUpdate();
//			
//			System.out.println(res);
//
//		} catch (ClassNotFoundException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		} catch (SQLException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}
//
//	}
//
//	@Override
//	public void updateUser(User user) {
//		// TODO Auto-generated method stub
//		
//	}
//
//	@Override
//	public void deleteuser(int id) {
//		// TODO Auto-generated method stub
//		
//	}
//
//	@Override
//	public User getUser(int id) {
//		// TODO Auto-generated method stub
//		return null;
//	}
//
//	@Override
//	public List<User> getAllUsers() {
//		// TODO Auto-generated method stub
//		return null;
//	}
//
//}


//package com.tap.DAOimpl;
//
//import java.sql.Connection;
//import java.sql.DriverManager;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//import java.sql.SQLException;
//import java.sql.Timestamp;
//import java.util.List;
//
//import com.tap.DAO.UserDAO;
//import com.tap.modules.User;
//import com.tap.util.DBconnection;
//
//public class UserDAOimpl implements UserDAO {
//	
////	private String URL="jdbc:mysql://localhost:3306/dao_design";
////	private String USERNAME="root";
////	private String PASSWORD="Sakthi@123";
//	private String INSERT="INSERT into `user`(`userId`,`name`,`username`,`password`,`email`,"
//			+ "`phoneNumber`,`address`,`role`,`createdDate`,`lastLoginDate`)"+
//			"values(?,?,?,?,?,?,?,?,?,?)";
//	private String GET_USER="SELECT * FROM `user` WHERE `userId`=?";
//
//	@Override
//	public void addUser(User user) {
//		
//		try {
////			Class.forName("com.mysql.cj.jdbc.Driver");
////			
////			Connection con=DriverManager.getConnection(URL, USERNAME, PASSWORD);
//			
//			Connection con = DBconnection.getConnection();
//			
//			PreparedStatement pstmt=con.prepareStatement(INSERT);
//			
//			pstmt.setInt(1, user.getUserId());
//			pstmt.setString(2, user.getName());
//			pstmt.setString(3, user.getUsername());
//			pstmt.setString(4, user.getPassword());
//			pstmt.setString(5, user.getEmail());
//			pstmt.setString(6, user.getPhoneNumber());
//			pstmt.setString(7, user.getAddress());
//			pstmt.setString(8, user.getRole());
//			pstmt.setTimestamp(9, new Timestamp(System.currentTimeMillis()));
//			pstmt.setTimestamp(10, new Timestamp(System.currentTimeMillis()));
//			
//			int res=pstmt.executeUpdate();
//			
//			System.out.println(res);
//
//		} 
////		catch (ClassNotFoundException e) {
////			// TODO Auto-generated catch block
////			e.printStackTrace();
////		} 
//		catch (SQLException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}
//
//	}
//
//	@Override
//	public void updateUser(User user) {
//		// TODO Auto-generated method stub
//		
//	}
//
//	@Override
//	public void deleteuser(int id) {
//		// TODO Auto-generated method stub
//		
//	}
//
//	@Override
//	public User getUser(int id) {
//		
//		Connection con = DBconnection.getConnection();
//		
//		User user=null;
//		
//		try {
//			PreparedStatement pstmt=con.prepareStatement(GET_USER);
//			
//			pstmt.setInt(1, id);
//			
//			ResultSet res = pstmt.executeQuery();
//			
//			while(res.next()) {
//				int userId=res.getInt(1);
//				String name=res.getString(2);
//				String username=res.getString(3);
//				String password=res.getString(4);
//				String email=res.getString(5);
//				String phoneNumber=res.getString(6);
//				String address=res.getString(7);
//				String role=res.getString(8);
//				Timestamp createdDate=res.getTimestamp(9);
//				Timestamp lastLoginDate=res.getTimestamp(10);
//                user=new User(userId, name, username, password, email, phoneNumber, address, role, createdDate, lastLoginDate);
//				
//			}
//			
//		} catch (SQLException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}
//		
//		return user;
//	}
//
//	@Override
//	public List<User> getAllUsers() {
//		// TODO Auto-generated method stub
//		return null;
//	}
//}


//
//package com.tap.DAOimpl;
//
//import java.sql.Connection;
//import java.sql.DriverManager;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//import java.sql.SQLException;
//import java.sql.Timestamp;
//import java.util.List;
//
//import com.tap.DAO.UserDAO;
//import com.tap.modules.User;
//import com.tap.util.DBconnection;
//
//public class UserDAOimpl implements UserDAO {
//	
////	private String URL="jdbc:mysql://localhost:3306/dao_design";
////	private String USERNAME="root";
////	private String PASSWORD="Sakthi@123";
//	private String INSERT="INSERT into `user`(`userId`,`name`,`username`,`password`,`email`,"
//			+ "`phoneNumber`,`address`,`role`,`createdDate`,`lastLoginDate`)"+
//			"values(?,?,?,?,?,?,?,?,?,?)";
//	private String GET_USER="SELECT * FROM `user` WHERE `userId`=?";
//	private String UPDATE="UPDATE `user` SET `name`=?,`username`=?, `password`=?, `email`=?, `phoneNumber`=?, `address`=? WHERE `userId`=?";
//
//	@Override
//	public void addUser(User user) {
//		
//		try {
////			Class.forName("com.mysql.cj.jdbc.Driver");
////			
////			Connection con=DriverManager.getConnection(URL, USERNAME, PASSWORD);
//			
//			Connection con = DBconnection.getConnection();
//			
//			PreparedStatement pstmt=con.prepareStatement(INSERT);
//			
//			pstmt.setInt(1, user.getUserId());
//			pstmt.setString(2, user.getName());
//			pstmt.setString(3, user.getUsername());
//			pstmt.setString(4, user.getPassword());
//			pstmt.setString(5, user.getEmail());
//			pstmt.setString(6, user.getPhoneNumber());
//			pstmt.setString(7, user.getAddress());
//			pstmt.setString(8, user.getRole());
//			pstmt.setTimestamp(9, new Timestamp(System.currentTimeMillis()));
//			pstmt.setTimestamp(10, new Timestamp(System.currentTimeMillis()));
//			
//			int res=pstmt.executeUpdate();
//			
//			System.out.println(res);
//
//		} 
////		catch (ClassNotFoundException e) {
////			// TODO Auto-generated catch block
////			e.printStackTrace();
////		} 
//		catch (SQLException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}
//
//	}
//
//	@Override
//	public void updateUser(User user) {
//		
//		Connection con = DBconnection.getConnection();		
//		
//		try {
//			PreparedStatement pstmt=con.prepareStatement(UPDATE);
//			
//			pstmt.setString(1, user.getName());
//			pstmt.setString(2, user.getUsername());
//			pstmt.setString(3, user.getPassword());
//			pstmt.setString(4, user.getEmail());
//			pstmt.setString(5, user.getPhoneNumber());
//			pstmt.setString(6, user.getAddress());
//			pstmt.setInt(7, user.getUserId());
//			
//			int res=pstmt.executeUpdate();
//			
//			System.out.println(res);
//
//			
//		} catch (SQLException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}		
//		
//	}
//
//	@Override
//	public void deleteuser(int id) {
//		// TODO Auto-generated method stub
//		
//	}
//
//	@Override
//	public User getUser(int id) {
//		
//		Connection con = DBconnection.getConnection();
//		
//		User user=null;
//		
//		try {
//			PreparedStatement pstmt=con.prepareStatement(GET_USER);
//			
//			pstmt.setInt(1, id);
//			
//			ResultSet res = pstmt.executeQuery();
//			
//			while(res.next()) {
//				int userId=res.getInt(1);
//				String name=res.getString(2);
//				String username=res.getString(3);
//				String password=res.getString(4);
//				String email=res.getString(5);
//				String phoneNumber=res.getString(6);
//				String address=res.getString(7);
//				String role=res.getString(8);
//				Timestamp createdDate=res.getTimestamp(9);
//				Timestamp lastLoginDate=res.getTimestamp(10);
//                user=new User(userId, name, username, password, email, phoneNumber, address, role, createdDate, lastLoginDate);
//				
//			}
//			
//		} catch (SQLException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}
//		
//		return user;
//	}
//
//	@Override
//	public List<User> getAllUsers() {
//		// TODO Auto-generated method stub
//		return null;
//	}
//}






package com.tap.DAOimpl;

import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.UserDAO;
import com.tap.modules.User;
import com.tap.util.DBconnection;

public class UserDAOimpl implements UserDAO {
	
//	private String URL="jdbc:mysql://localhost:3306/dao_design";
//	private String USERNAME="root";
//	private String PASSWORD="Sakthi@123";
	
	
	
	private String INSERT="INSERT into `user`(`name`,`username`,`password`,`email`,"
			+ "`phoneNumber`,`address`,`role`,`createdDate`,`lastLoginDate`)"+
			"values(?,?,?,?,?,?,?,?,?)";
	private String GET_USER="SELECT * FROM `user` WHERE `userId`=?";
	private String UPDATE="UPDATE `user` SET `name`=?,`username`=?, `password`=?, `email`=?, `phoneNumber`=?, `address`=? WHERE `userId`=?";
	private String GET_ALL_USER="SELECT * FROM `user`";
	private String DELETE ="DELETE FROM `user` WHERE `UserID`=?";
	private String getUserByUsername="SELECT * FROM `user` WHERE `username`=?";


	@Override
	public int addUser(User user) {
		
		int res=0;
		
		try {
			
//			Class.forName("com.mysql.cj.jdbc.Driver");
//			
//			Connection con=DriverManager.getConnection(URL, USERNAME, PASSWORD);
			
			Connection con = DBconnection.getConnection();
			
			PreparedStatement pstmt=con.prepareStatement(INSERT);
//			System.out.println("from adduser" + user);
			pstmt.setString(1, user.getName());
			pstmt.setString(2, user.getUsername());
			pstmt.setString(3, user.getPassword());
			pstmt.setString(4, user.getEmail());
			pstmt.setString(5, user.getPhoneNumber());
			pstmt.setString(6, user.getAddress());
			pstmt.setString(7, user.getRole());
			pstmt.setTimestamp(8, new Timestamp(System.currentTimeMillis()));
			pstmt.setTimestamp(9, new Timestamp(System.currentTimeMillis()));
			
			res=pstmt.executeUpdate();
			
//			System.out.println(res);

		} 
//		catch (ClassNotFoundException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		} 
		catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return res;

	}

	@Override
	public void updateUser(User user) {
		
		Connection con = DBconnection.getConnection();		
		
		try {
			PreparedStatement pstmt=con.prepareStatement(UPDATE);
			
			pstmt.setString(1, user.getName());
			pstmt.setString(2, user.getUsername());
			pstmt.setString(3, user.getPassword());
			pstmt.setString(4, user.getEmail());
			pstmt.setString(5, user.getPhoneNumber());
			pstmt.setString(6, user.getAddress());
			pstmt.setInt(7, user.getUserId());
			
			int res=pstmt.executeUpdate();
			
			System.out.println(res);

			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}		
		
	}

	@Override
	public void deleteuser(int id) {
		
		Connection con = DBconnection.getConnection();
	
		try {
			PreparedStatement pstmt = con.prepareStatement(DELETE);
			
			pstmt.setInt(1, id);
			
			int res=pstmt.executeUpdate();
			
			System.out.println(res);
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public User getUser(int id) {
		
		Connection con = DBconnection.getConnection();
		
		User user=null;
		
		try {
			PreparedStatement pstmt=con.prepareStatement(GET_USER);
			
			pstmt.setInt(1, id);
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next()) {
				int userId=res.getInt(1);
				String name=res.getString(2);
				String username=res.getString(3);
				String password=res.getString(4);
				String email=res.getString(5);
				String phoneNumber=res.getString(6);
				String address=res.getString(7);
				String role=res.getString(8);
				Timestamp createdDate=res.getTimestamp(9);
				Timestamp lastLoginDate=res.getTimestamp(10);
                user=new User(userId, name, username, password, email, phoneNumber, address, role, createdDate, lastLoginDate);
				
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return user;
	}
	
	
	@Override
	public User getUserByUsername(String username) {
	    User user = null;
	    try {
	        Connection con = DBconnection.getConnection();
	        PreparedStatement pstmt = con.prepareStatement(getUserByUsername);
	        pstmt.setString(1, username);
	        ResultSet res = pstmt.executeQuery();
	        
	        while(res.next()) {
				int userId=res.getInt(1);
				String name=res.getString(2);
				String user_name=res.getString(3);
				String password=res.getString(4);
				String email=res.getString(5);
				String phoneNumber=res.getString(6);
				String address=res.getString(7);
				String role=res.getString(8);
				Timestamp createdDate=res.getTimestamp(9);
				Timestamp lastLoginDate=res.getTimestamp(10);
                user=new User(userId, name, user_name, password, email, phoneNumber, address, role, createdDate, lastLoginDate);
				
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return user;
	}


	@Override
	public List<User> getAllUsers() {
		
		Connection con = DBconnection.getConnection();
		
		List<User> list=new ArrayList<User>();
		
		User user;
		
		try {
			PreparedStatement pstmt=con.prepareStatement(GET_ALL_USER);
			
			ResultSet res=pstmt.executeQuery();
			while(res.next()) {
				int userId=res.getInt(1);
				String name=res.getString(2);
				String username=res.getString(3);
				String password=res.getString(4);
				String email=res.getString(5);
				String phoneNumber=res.getString(6);
				String address=res.getString(7);
				String role=res.getString(8);
				Timestamp createdDate=res.getTimestamp(9);
				Timestamp lastLoginDate=res.getTimestamp(10);
                user=new User(userId, name, username, password, email, phoneNumber, address, role, createdDate, lastLoginDate);
				list.add(user);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}
}