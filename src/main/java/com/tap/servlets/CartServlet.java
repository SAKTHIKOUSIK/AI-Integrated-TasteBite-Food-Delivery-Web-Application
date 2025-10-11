//package com.tap.servlets;
//
//import java.io.IOException;
//
//import com.tap.DAOimpl.Cart;
//import com.tap.DAOimpl.MenuDAOimpl;
//import com.tap.modules.CartItem;
//import com.tap.modules.Menu;
//
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import jakarta.servlet.http.HttpSession;
//
//
//@WebServlet("/callCartServlet")
//public class CartServlet  extends HttpServlet{
//	
//	@Override
//	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//		
//		HttpSession session = req.getSession();
//		Cart cart = (Cart)session.getAttribute("cart");
//		
//		Integer sesRestaurantId = (Integer)(session.getAttribute("restaurantId"));
//		int newRestaurantId=Integer.parseInt(req.getParameter("restaurantId"));
//		
//		if(cart == null || sesRestaurantId !=newRestaurantId) {
//			cart=new Cart();
//			session.setAttribute("cart", cart);
//			session.setAttribute("restaurantId", newRestaurantId);
//		}
//		
//		
//		
//		String action = req.getParameter("action");
//		
//		try {
//			if(action.equals("addItem")) {
//				addItemToCart(req,cart);
//			}else if(action.equals("updateItem")) {
//				updateItem(req,cart);
//			}else if(action.equals("removeItem")) {
//				deleteItem(req,cart);
//			}
//		}catch(Exception e) {
//			e.printStackTrace();
//		}
//		
//		resp.sendRedirect("Cart.jsp");
//	}
//	
//	
//	
//	private void addItemToCart(HttpServletRequest req, Cart cart) {
//		
//		int itemId=Integer.parseInt(req.getParameter("menuId"));
//		int quantity=Integer.parseInt(req.getParameter("quantity"));
//		
//		MenuDAOimpl menuImp = new MenuDAOimpl();
//		Menu menu = menuImp.getMenu(itemId);
//		
//		if(menu != null) {
//			CartItem item=new CartItem(menu.getMenuId(), menu.getItemName(), menu.getPrice(), quantity, menu.getRestaurantId());
//			System.out.println("item" +item);
//			cart.addItem(item);
//		}
//	}
//	
//	private void updateItem(HttpServletRequest req, Cart cart) {
//		
//		int itemId = Integer.parseInt(req.getParameter("itemId"));
//		int quantity=Integer.parseInt(req.getParameter("quantity"));
//		cart.updateItem(itemId, quantity);	
//	}
//	
//	private void deleteItem(HttpServletRequest req, Cart cart) {
//		int itemId = Integer.parseInt(req.getParameter("itemId"));
//		cart.deleteItem(itemId);
//
//	}
//	
//	
//	
//	
//}






package com.tap.servlets;

import java.io.IOException;

import com.tap.DAOimpl.Cart;
import com.tap.DAOimpl.MenuDAOimpl;
import com.tap.modules.CartItem;
import com.tap.modules.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callCartServlet")
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        HttpSession session = req.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        // ✅ Get restaurantId from request or session safely
        String restIdStr = req.getParameter("restaurantId");
        Integer sesRestaurantId = (Integer) session.getAttribute("restaurantId");
        int newRestaurantId = 0;

        if (restIdStr != null && !restIdStr.equalsIgnoreCase("null") && !restIdStr.isEmpty()) {
            try {
                newRestaurantId = Integer.parseInt(restIdStr);
            } catch (NumberFormatException e) {
                newRestaurantId = (sesRestaurantId != null) ? sesRestaurantId : 0;
            }
        } else {
            newRestaurantId = (sesRestaurantId != null) ? sesRestaurantId : 0;
        }

        // ✅ Create new cart if null or restaurant changed
        if (cart == null || (sesRestaurantId != null && sesRestaurantId != newRestaurantId)) {
            cart = new Cart();
            session.setAttribute("cart", cart);
            session.setAttribute("restaurantId", newRestaurantId);
        }

        String action = req.getParameter("action");

        try {
            if ("addItem".equalsIgnoreCase(action)) {
                addItemToCart(req, cart);
            } else if ("updateItem".equalsIgnoreCase(action)) {
                updateItem(req, cart);
            } else if ("removeItem".equalsIgnoreCase(action)) {
                deleteItem(req, cart);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect("Cart.jsp");
    }

    private void addItemToCart(HttpServletRequest req, Cart cart) {
        String menuIdStr = req.getParameter("menuId");
        String qtyStr = req.getParameter("quantity");

        if (menuIdStr != null && qtyStr != null) {
            try {
                int itemId = Integer.parseInt(menuIdStr);
                int quantity = Integer.parseInt(qtyStr);

                MenuDAOimpl menuImp = new MenuDAOimpl();
                Menu menu = menuImp.getMenu(itemId);

                if (menu != null) {
                    CartItem item = new CartItem(menu.getMenuId(), menu.getItemName(),
                            menu.getPrice(), quantity, menu.getRestaurantId());
                    cart.addItem(item);
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
    }

    private void updateItem(HttpServletRequest req, Cart cart) {
        String itemIdStr = req.getParameter("itemId");
        String qtyStr = req.getParameter("quantity");

        if (itemIdStr != null && qtyStr != null) {
            try {
                int itemId = Integer.parseInt(itemIdStr);
                int quantity = Integer.parseInt(qtyStr);
                cart.updateItem(itemId, quantity);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
    }

    private void deleteItem(HttpServletRequest req, Cart cart) {
        String itemIdStr = req.getParameter("itemId");

        if (itemIdStr != null) {
            try {
                int itemId = Integer.parseInt(itemIdStr);
                cart.deleteItem(itemId);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
    }
}



