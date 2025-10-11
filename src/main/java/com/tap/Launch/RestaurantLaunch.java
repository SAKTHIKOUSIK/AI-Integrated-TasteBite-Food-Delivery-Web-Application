package com.tap.Launch;
import java.util.List;
import java.util.Scanner;

import com.tap.DAO.RestaurantDAO;
import com.tap.DAOimpl.RestaurantDAOimpl;
import com.tap.modules.Restaurant;

public class RestaurantLaunch {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        RestaurantDAO impl = new RestaurantDAOimpl();

        // Uncomment the section you want to test one at a time

        // ------------------------ ADD RESTAURANT ------------------------
//        System.out.println("Enter the restaurantId");
//        int id = sc.nextInt();
//        sc.nextLine(); // Consume newline
//
//        System.out.println("Enter the name");
//        String name = sc.nextLine();
//
//        System.out.println("Enter the address");
//        String address = sc.nextLine();
//
//        System.out.println("Enter the phone");
//        String phone = sc.nextLine();
//
//        System.out.println("Enter the rating");
//        double rating = sc.nextDouble();
//        sc.nextLine();
//
//        System.out.println("Enter the cuisineType");
//        String cuisineType = sc.nextLine();
//
//        System.out.println("Is Active (true/false)");
//        boolean isActive = sc.nextBoolean();
//
//        System.out.println("Enter ETA");
//        int eta = sc.nextInt();
//
//        System.out.println("Enter adminUserId");
//        int adminUserId = sc.nextInt();
//        sc.nextLine();
//
//        System.out.println("Enter imagePath");
//        String imagePath = sc.nextLine();
//
//        Restaurant res = new Restaurant(id, name, address, phone, rating, cuisineType, isActive, eta, adminUserId, imagePath);
//        impl.addRestaurant(res);

        // ------------------------ GET ONE RESTAURANT ------------------------
//        System.out.println("Enter restaurantId to fetch:");
//        int id = sc.nextInt();
//        Restaurant res = impl.getRestaurant(id);
//        System.out.println(res);

        // ------------------------ UPDATE RESTAURANT ------------------------
//        System.out.println("Enter restaurantId to update:");
//        int id = sc.nextInt();
//        Restaurant res = impl.getRestaurant(id);
//        System.out.println("Old Data: " + res);
//
//        res.setPhone("9999999999"); // Sample update
//        res.setActive(false);
//        impl.updateRestaurant(res);

        // ------------------------ GET ALL RESTAURANTS ------------------------
//        List<Restaurant> list = impl.getAllRestaurants();
//        for (Restaurant r : list) {
//            System.out.println(r);
//        }

        // ------------------------ DELETE RESTAURANT ------------------------
        System.out.println("Enter restaurantId to delete:");
        int id = sc.nextInt();
        impl.deleteRestaurant(id);
    }
}
