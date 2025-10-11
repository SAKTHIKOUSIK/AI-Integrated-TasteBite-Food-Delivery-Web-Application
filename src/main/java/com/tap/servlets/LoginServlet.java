//package com.tap.servlets;
//
//import java.io.IOException;
//import java.io.PrintWriter;
//
//import com.tap.DAOimpl.UserDAOimpl;
//import com.tap.modules.User;
//
//import jakarta.servlet.RequestDispatcher;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//
//@WebServlet("/callingLoginServlet")
//public class LoginServlet  extends HttpServlet{
//	private static int count=3;
//	
//	@Override
//	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//		
//		String userName=req.getParameter("userName");
////		System.out.println(userName);
//		String password=req.getParameter("Password");
//		
//		UserDAOimpl impl=new UserDAOimpl();
////		User user=impl.getUser(userName);
//		User user = impl.getUserByUsername(userName); // ✅ Correct
////		System.out.println(user);
//
//		
//		PrintWriter out=resp.getWriter();
//		
//		if(user==null) {
//			out.println("Invalid user, please register");
//			return;
//		}
//		
//		String uname=user.getUsername();
////		System.out.println(uname);
//		String pword=user.getPassword();
////		System.out.println(pword);
//		
//		if(userName.equalsIgnoreCase(uname) && password.equalsIgnoreCase(pword)) {
//			out.println("Hey, "+userName + " Welcome to dashboard");
//		}else if(count > 0) {
//			count--;
//			RequestDispatcher rd=req.getRequestDispatcher("Login.html");
//			rd.include(req, resp);
//		}else {
//			out.print("Hey, "+ userName +" you are blocked, contact admin.");
//		}
//		
//		
//	}
//
//}



package com.tap.servlets;

import java.io.IOException;
import java.io.PrintWriter;

import com.tap.DAOimpl.Cart;
import com.tap.DAOimpl.UserDAOimpl;
import com.tap.modules.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callingLoginServlet")
public class LoginServlet  extends HttpServlet{
	private static int count=3;
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		Cart cart=(Cart) session.getAttribute("cart");
		
		String userName=req.getParameter("userName");
//		System.out.println(userName);
		String password=req.getParameter("Password");
		
		UserDAOimpl impl=new UserDAOimpl();
//		User user=impl.getUser(userName);
		User user = impl.getUserByUsername(userName); // ✅ Correct
//		System.out.println(user);

		
		PrintWriter out=resp.getWriter();
		
		if(user==null) {
			out.println("Invalid user, please register");
			return;
		}
		
		String uname=user.getUsername();
//		System.out.println(uname);
		String pword=user.getPassword();
//		System.out.println(pword);
		
		if(userName.equalsIgnoreCase(uname) && password.equalsIgnoreCase(pword)) {
			session.setAttribute("user", user);
			req.getRequestDispatcher("restaurant").forward(req, resp);
		}else if(count > 0) {
			count--;
//			RequestDispatcher rd=req.getRequestDispatcher("Login.html");
//			rd.include(req, resp);
			req.getRequestDispatcher("login.html").include(req, resp);
		}else {
			out.print("Hey, "+ userName +" you are blocked, contact admin.");
		}
		
		
	}

}

