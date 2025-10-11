//import java.util.Scanner;
//
//import com.tap.DAO.UserDAO;
//import com.tap.DAOimpl.UserDAOimpl;
//import com.tap.modules.User;
//
//public class Launch {
//	public static void main(String[] args) {
//		Scanner sc=new Scanner(System.in);
//		
//		System.out.println("Enter the userId");
//		int id=sc.nextInt();
//		System.out.println("Enter the name");
//		String name=sc.next();	
//		System.out.println("Enter the username");
//		String username=sc.next();	
//		System.out.println("Enter the password");
//		String password=sc.next();	
//		System.out.println("Enter the email");
//		String email=sc.next();	
//		System.out.println("Enter the phoneNumber");
//		String phoneNumber=sc.next();	
//		System.out.println("Enter the address");
//		String address=sc.next();	
//		System.out.println("Enter the role");
//		String role=sc.next();	
//		
//		User u = new User(id, name, username, password, email, phoneNumber, address, role);
//		UserDAO oimpl=new UserDAOimpl();
//		oimpl.addUser(u);
//		
//
//	}
//
//}



//import java.util.Scanner;
//
//import com.tap.DAO.UserDAO;
//import com.tap.DAOimpl.UserDAOimpl;
//import com.tap.modules.User;
//
//public class Launch {
//	public static void main(String[] args) {
//		Scanner sc=new Scanner(System.in);
//		
//		System.out.println("Enter the userId");
//		int id=sc.nextInt();
////		System.out.println("Enter the name");
////		String name=sc.next();	
////		System.out.println("Enter the username");
////		String username=sc.next();	
////		System.out.println("Enter the password");
////		String password=sc.next();	
////		System.out.println("Enter the email");
////		String email=sc.next();	
////		System.out.println("Enter the phoneNumber");
////		String phoneNumber=sc.next();	
////		System.out.println("Enter the address");
////		String address=sc.next();	
////		System.out.println("Enter the role");
////		String role=sc.next();	
////		
////		User u = new User(id, name, username, password, email, phoneNumber, address, role);
//		
//		UserDAO oimpl=new UserDAOimpl();
//		User user=oimpl.getUser(id);
//		
//		System.out.println(user);
//	}
//
//}


//import java.util.Scanner;
//
//import com.tap.DAO.UserDAO;
//import com.tap.DAOimpl.UserDAOimpl;
//import com.tap.modules.User;
//
//public class Launch {
//	public static void main(String[] args) {
//		Scanner sc=new Scanner(System.in);
//		
//		System.out.println("Enter the userId");
//		int id=sc.nextInt();
////		System.out.println("Enter the name");
////		String name=sc.next();	
////		System.out.println("Enter the username");
////		String username=sc.next();	
////		System.out.println("Enter the password");
////		String password=sc.next();	
////		System.out.println("Enter the email");
////		String email=sc.next();	
////		System.out.println("Enter the phoneNumber");
////		String phoneNumber=sc.next();	
////		System.out.println("Enter the address");
////		String address=sc.next();	
////		System.out.println("Enter the role");
////		String role=sc.next();	
////		
////		User u = new User(id, name, username, password, email, phoneNumber, address, role);
//		
//		UserDAO impl=new UserDAOimpl();
//		User user=impl.getUser(id);
//		
//		System.out.println(user);
//		user.setPassword("974242");
//		impl.updateUser(user);
//	}
//}





//import java.util.List;
//import java.util.Scanner;
//
//import com.tap.DAO.UserDAO;
//import com.tap.DAOimpl.UserDAOimpl;
//import com.tap.modules.User;
//
//public class Launch {
//	public static void main(String[] args) {
////		Scanner sc=new Scanner(System.in);
////		
////		System.out.println("Enter the userId");
////		int id=sc.nextInt();
////		System.out.println("Enter the name");
////		String name=sc.next();	
////		System.out.println("Enter the username");
////		String username=sc.next();	
////		System.out.println("Enter the password");
////		String password=sc.next();	
////		System.out.println("Enter the email");
////		String email=sc.next();	
////		System.out.println("Enter the phoneNumber");
////		String phoneNumber=sc.next();	
////		System.out.println("Enter the address");
////		String address=sc.next();	
////		System.out.println("Enter the role");
////		String role=sc.next();	
////		
////		User u = new User(id, name, username, password, email, phoneNumber, address, role);
//		
//		UserDAO impl=new UserDAOimpl();
//		
////		impl.addUser(u);
//		
//		List<User> list=impl.getAllUsers();
//		
//		for(User user:list) {
//			System.out.println(user);
//		}
//	
//	}
//}
package com.tap.Launch;


import java.util.List;
import java.util.Scanner;

import com.tap.DAO.UserDAO;
import com.tap.DAOimpl.UserDAOimpl;
import com.tap.modules.User;

public class UserLaunch {
	public static void main(String[] args) {
		Scanner sc=new Scanner(System.in);
		
//		System.out.println("Enter the userId");
//		int id=sc.nextInt();
		System.out.println("Enter the name");
		String name=sc.next();	
//		System.out.println("Enter the username");
//		String username=sc.next();	
//		System.out.println("Enter the password");
//		String password=sc.next();	
//		System.out.println("Enter the email");
//		String email=sc.next();	
//		System.out.println("Enter the phoneNumber");
//		String phoneNumber=sc.next();	
//		System.out.println("Enter the address");
//		String address=sc.next();	
//		System.out.println("Enter the role");
//		String role=sc.next();	
		
//		User u = new User(id, name, username, password, email, phoneNumber, address, role);
		UserDAO oimpl=new UserDAOimpl();
		User user = oimpl.getUserByUsername(name);
		System.out.println(user);
		
//		oimpl.addUser(u);
		

	}
}




