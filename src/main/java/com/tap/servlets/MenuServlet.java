//package com.tap.servlets;
//import java.io.IOException;
//import java.util.List;
//import com.tap.DAOimpl.MenuDAOimpl;
//import com.tap.modules.Menu;
//import jakarta.servlet.RequestDispatcher;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//
//@WebServlet("/menu")
//public class MenuServlet extends HttpServlet {
//
//	@Override
//	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//		
//		int  restID = Integer.parseInt(req.getParameter("restaurantID"));
//		
//		MenuDAOimpl impl = new MenuDAOimpl();
//		
//		List<Menu> menuByRestaurant = impl.getAllMenuByRestaurant(restID);
//		
//		for(Menu menu : menuByRestaurant) {
//			System.out.println(menu);
//		}
//		
//		req.setAttribute("menus", menuByRestaurant);
//		
//		
//		RequestDispatcher rd = req.getRequestDispatcher("Menu.jsp");
//		
//		rd.forward(req, resp);
//		
//	}
//}

package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOimpl.MenuDAOimpl;
import com.tap.DAOimpl.RestaurantDAOimpl;
import com.tap.modules.Menu;
import com.tap.modules.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        int restID = Integer.parseInt(req.getParameter("restaurantID"));
        
        MenuDAOimpl menuDAO = new MenuDAOimpl();
        RestaurantDAOimpl restaurantDAO = new RestaurantDAOimpl();
        
        // ✅ fetch menus & restaurant details
        List<Menu> menuByRestaurant = menuDAO.getAllMenuByRestaurant(restID);
        Restaurant restaurant = restaurantDAO.getRestaurant(restID);

        req.setAttribute("menus", menuByRestaurant);
        req.setAttribute("restaurant", restaurant);

        RequestDispatcher rd = req.getRequestDispatcher("Menu.jsp");
        rd.forward(req, resp);
    }
}

