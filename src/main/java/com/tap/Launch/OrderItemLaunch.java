package com.tap.Launch;
import java.util.List;
import java.util.Scanner;

import com.tap.DAO.OrderItemDAO;
import com.tap.DAOimpl.OrderItemDAOimpl;
import com.tap.modules.OrderItem;

public class OrderItemLaunch {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        OrderItemDAO dao = new OrderItemDAOimpl();

        System.out.println("1. Add Order Item");
        System.out.println("2. Get Order Item by ID");
        System.out.println("3. Update Order Item");
        System.out.println("4. Delete Order Item");
        System.out.println("5. Get All Order Items");
        System.out.print("Choose an option: ");
        int choice = sc.nextInt();

        switch (choice) {
            case 1:
                System.out.print("Enter OrderItem ID: ");
                int itemId = sc.nextInt();
                System.out.print("Enter Order ID: ");
                int orderId = sc.nextInt();
                System.out.print("Enter Menu ID: ");
                int menuId = sc.nextInt();
                System.out.print("Enter Quantity: ");
                int qty = sc.nextInt();
                System.out.print("Enter Total Price: ");
                double total = sc.nextDouble();

                OrderItem item = new OrderItem(itemId, orderId, menuId, qty, total);
                dao.addOrderItem(item);
                System.out.println("Order Item added successfully.");
                break;

            case 2:
                System.out.print("Enter OrderItem ID to fetch: ");
                OrderItem ordItem = dao.getOrderItem(sc.nextInt());
                System.out.println(ordItem);
                break;

            case 3:
                System.out.print("Enter OrderItem ID to update: ");
                int updateId = sc.nextInt();
                OrderItem existingItem = dao.getOrderItem(updateId);
                if (existingItem != null) {
                    System.out.print("Enter new Quantity: ");
                    existingItem.setQuantity(sc.nextInt());
                    System.out.print("Enter new Total Price: ");
                    existingItem.setTotalPrize(sc.nextDouble());
                    dao.updateOrderItem(existingItem);
                    System.out.println("Order Item updated successfully.");
                } else {
                    System.out.println("Order Item not found.");
                }
                break;

            case 4:
                System.out.print("Enter OrderItem ID to delete: ");
                dao.deleteOrderItem(sc.nextInt());
                System.out.println("Order Item deleted successfully.");
                break;

            case 5:
                List<OrderItem> list = dao.getAllOrderItems();
                for (OrderItem i : list) {
                    System.out.println(i);
                }
                break;

            default:
                System.out.println("Invalid option.");
        }

        sc.close();
    }
}
