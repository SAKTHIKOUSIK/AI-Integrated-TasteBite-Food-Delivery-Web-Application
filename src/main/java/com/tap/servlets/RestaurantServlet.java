//package com.tap.servlets;
//
//import java.io.IOException;
//import java.util.List;
//
//import com.tap.DAOimpl.RestaurantDAOimpl;
//import com.tap.modules.Restaurant;
//
//import jakarta.servlet.RequestDispatcher;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//
//@WebServlet("/restaurant")
//public class RestaurantServlet extends HttpServlet {
//	
//@Override
//protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//	
//      RestaurantDAOimpl daoImpl = new RestaurantDAOimpl();
//      
//      List<Restaurant> allRestaurants = daoImpl.getAllRestaurants();
//      
//      for(Restaurant restaurant : allRestaurants) {
//    	  System.out.println(restaurant);
//      }
//      
//      req.setAttribute("allRestaurants", allRestaurants);
//      
//      RequestDispatcher rd = req.getRequestDispatcher("Restaurant.jsp");
//      rd.forward(req, resp);
//	
//}
//	
//	
//
//}


package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOimpl.RestaurantDAOimpl;
import com.tap.modules.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/restaurant")
public class RestaurantServlet extends HttpServlet {

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String query = req.getParameter("query"); // Get search text
        RestaurantDAOimpl daoImpl = new RestaurantDAOimpl();
        List<Restaurant> allRestaurants;

        if (query != null && !query.trim().isEmpty()) {
            allRestaurants = daoImpl.searchRestaurants(query.trim()); // new method
        } else {
            allRestaurants = daoImpl.getAllRestaurants();
        }

        req.setAttribute("allRestaurants", allRestaurants);

        RequestDispatcher rd = req.getRequestDispatcher("Restaurant.jsp");
        rd.forward(req, resp);
    }
}

