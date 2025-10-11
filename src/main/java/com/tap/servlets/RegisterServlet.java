package com.tap.servlets;

import java.io.IOException;
import java.io.PrintWriter;

import com.tap.DAOimpl.UserDAOimpl;
import com.tap.modules.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/callingRegister")
public class RegisterServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
//		System.out.println("Hello from register servlet");
		
		String name=req.getParameter("fullname");
		String userName=req.getParameter("username");
		String password=req.getParameter("password");
		String email=req.getParameter("email");
		String phoneNumber=req.getParameter("mobile");
		String address=req.getParameter("address");
		String role=req.getParameter("role");
		
		User user=new User(name, userName, password, email, phoneNumber,address, role);
		UserDAOimpl UserDAOimpl=new UserDAOimpl();
		
//		System.out.println(user);
		int res=UserDAOimpl.addUser(user);
//		System.out.println( "res" + res);
		
		PrintWriter out=resp.getWriter();
		
		if(res==1) {
			RequestDispatcher disp=req.getRequestDispatcher("login.html");
			disp.forward(req, resp);
		}
		else {
			RequestDispatcher disp=req.getRequestDispatcher("register.html");
			disp.include(req, resp);
		}
	
		
	}

}
