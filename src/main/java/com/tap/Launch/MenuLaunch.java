package com.tap.Launch;
import java.util.List;
import java.util.Scanner;

import com.tap.DAO.MenuDAO;
import com.tap.DAOimpl.MenuDAOimpl;
import com.tap.modules.Menu;

public class MenuLaunch {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        MenuDAO dao = new MenuDAOimpl();

        System.out.println("1. Add Menu");
        System.out.println("2. Get Menu by ID");
        System.out.println("3. Update Menu");
        System.out.println("4. Delete Menu");
        System.out.println("5. Get All Menus");
        System.out.println("6. Get Menus by Restaurant ID");
        System.out.print("Choose an option: ");
        int choice = sc.nextInt();

        switch (choice) {
            case 1:
                System.out.println("Enter Menu ID:");
                int id = sc.nextInt();
                System.out.println("Enter Restaurant ID:");
                int restId = sc.nextInt();
                sc.nextLine(); // consume newline
                System.out.println("Enter Item Name:");
                String itemName = sc.nextLine();
                System.out.println("Enter Description:");
                String description = sc.nextLine();
                System.out.println("Enter Price:");
                double price = sc.nextDouble();
                System.out.println("Enter Rating:");
                double rating = sc.nextDouble();
                System.out.println("Is Available (true/false):");
                boolean isAvailable = sc.nextBoolean();
                sc.nextLine();
                System.out.println("Enter Image Path:");
                String imagePath = sc.nextLine();

                Menu menu = new Menu(id, restId, itemName, description, price, rating, isAvailable, imagePath);
                dao.addMenu(menu);
                System.out.println("Menu added successfully.");
                break;

            case 2:
                System.out.println("Enter Menu ID to fetch:");
                Menu m = dao.getMenu(sc.nextInt());
                System.out.println(m);
                break;

            case 3:
                System.out.println("Enter Menu ID to update:");
                int upId = sc.nextInt();
                Menu existing = dao.getMenu(upId);
                if (existing != null) {
                    System.out.println("Enter new Item Name:");
                    sc.nextLine();
                    existing.setItemName(sc.nextLine());
                    System.out.println("Enter new Description:");
                    existing.setDescription(sc.nextLine());
                    System.out.println("Enter new Price:");
                    existing.setPrice(sc.nextDouble());
                    System.out.println("Enter new Rating:");
                    existing.setRatings(sc.nextDouble());
                    System.out.println("Is Available (true/false):");
                    existing.setAvailable(sc.nextBoolean());
                    sc.nextLine();
                    System.out.println("Enter new Image Path:");
                    existing.setImagePath(sc.nextLine());
                    dao.updateMenu(existing);
                    System.out.println("Menu updated successfully.");
                } else {
                    System.out.println("Menu not found.");
                }
                break;

            case 4:
                System.out.println("Enter Menu ID to delete:");
                dao.deleteMenu(sc.nextInt());
                System.out.println("Deleted successfully.");
                break;

            case 5:
                List<Menu> allMenus = dao.getAllMenus();
                for (Menu mn : allMenus) {
                    System.out.println(mn);
                }
                break;

            case 6:
                System.out.println("Enter Restaurant ID to list its menu:");
                List<Menu> menus = dao.getAllMenuByRestaurant(sc.nextInt());
                for (Menu menuItem : menus) {
                    System.out.println(menuItem);
                }
                break;

            default:
                System.out.println("Invalid option.");
        }

        sc.close();
    }
}
