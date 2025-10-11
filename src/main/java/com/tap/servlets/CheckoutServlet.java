//package com.tap.servlets;
//
//import java.io.IOException;
//import java.sql.Date;
//import java.sql.Timestamp;
//
//import com.tap.modules.Order; // ✅ correct
//
//import com.tap.DAOimpl.Cart;
//import com.tap.DAOimpl.OrderDAOimpl;
//import com.tap.DAOimpl.OrderItemDAOimpl;
//import com.tap.modules.CartItem;
//import com.tap.modules.OrderItem;
//import com.tap.modules.User;
//
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import jakarta.servlet.http.HttpSession;
//
//@WebServlet("/callingCheckoutServlet")
//public class CheckoutServlet extends HttpServlet {
//	
//	private OrderDAOimpl orderImp;
//	private OrderItemDAOimpl orderItemImpl;
//	
//	@Override
//	public void init() throws ServletException {
//		
//		try {
//			orderImp =new OrderDAOimpl();
//			orderItemImpl=new OrderItemDAOimpl();
//			
//		} catch (Exception e) {
//			e.printStackTrace();
//		}
//		
//	}
//	
//	@Override
//	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//		
//		HttpSession session = req.getSession();
//		Cart cart=(Cart) session.getAttribute("cart");
//		User user=(User) session.getAttribute("user");
//		
//		if(cart !=null && user != null && !cart.getItem().isEmpty()) {
//			
//			
//			String address = req.getParameter("address");
//			String paymentMode=req.getParameter("paymentMode");
//			
//			Order order=new Order(user.getUserId(), (Integer)(session.getAttribute("restaurantId")), cart.getGrantPrice(), "order confirmed", paymentMode);
//			int orderId=orderImp.addOrder(order);
//			
//			for(CartItem cartItem : cart.getItem().values()) {
//				OrderItem orderItem = new OrderItem(orderId, cartItem.getId(), cartItem.getQuantity(), cart.getTotalPrice(cartItem.getId()));
//				orderItemImpl.addOrderItem(orderItem);
//			}
//			
//			session.removeAttribute("cart");
//			
//			resp.sendRedirect("Confirmation.jsp");
//			
//		}else if(user == null){	
//			req.getRequestDispatcher("login.html").forward(req, resp);
//		}else {
//			req.getRequestDispatcher("Cart.jsp").forward(req, resp);
//		}
//			
//	}
//}



package com.tap.servlets;

import java.io.IOException;
import java.sql.Timestamp;

import com.tap.modules.Order;
import com.tap.DAOimpl.Cart;
import com.tap.DAOimpl.OrderDAOimpl;
import com.tap.DAOimpl.OrderItemDAOimpl;
import com.tap.modules.CartItem;
import com.tap.modules.OrderItem;
import com.tap.modules.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callingCheckoutServlet")
public class CheckoutServlet extends HttpServlet {
	
	private OrderDAOimpl orderImp;
	private OrderItemDAOimpl orderItemImpl;
	
	@Override
	public void init() throws ServletException {
		try {
			orderImp = new OrderDAOimpl();
			orderItemImpl = new OrderItemDAOimpl();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		Cart cart = (Cart) session.getAttribute("cart");
		User user = (User) session.getAttribute("user");
		
		if (cart != null && user != null && !cart.getItem().isEmpty()) {
			
			String address = req.getParameter("address");
			String paymentMode = req.getParameter("paymentMode");
			
			// Create order object
			Order order = new Order(
				user.getUserId(),
				(Integer)(session.getAttribute("restaurantId")),
				cart.getGrantPrice(),
				"order confirmed",
				paymentMode
			);
			
			// ✅ set orderDate to current timestamp
			order.setOrderDate(new Timestamp(System.currentTimeMillis()));
			
			// Save order
			int orderId = orderImp.addOrder(order);
			
			// Save order items
			for (CartItem cartItem : cart.getItem().values()) {
				OrderItem orderItem = new OrderItem(
					orderId,
					cartItem.getId(),
					cartItem.getQuantity(),
					cart.getTotalPrice(cartItem.getId())
				);
				orderItemImpl.addOrderItem(orderItem);
			}
			
			// Clear cart after checkout
			session.removeAttribute("cart");
			
			resp.sendRedirect("Confirmation.jsp");
			
		} else if (user == null) {	
			req.getRequestDispatcher("login.html").forward(req, resp);
		} else {
			req.getRequestDispatcher("Cart.jsp").forward(req, resp);
		}
	}
}
