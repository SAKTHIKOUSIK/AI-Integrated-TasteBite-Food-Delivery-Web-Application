package com.tap.Launch;
import java.util.List;
import java.util.Scanner;

import com.tap.DAO.OrderDAO;
import com.tap.DAOimpl.OrderDAOimpl;
import com.tap.modules.Order;

import java.sql.Timestamp;

public class OrderLaunch {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        OrderDAO dao = new OrderDAOimpl();

        System.out.println("1. Add Order");
        System.out.println("2. Get Order by ID");
        System.out.println("3. Update Order");
        System.out.println("4. Delete Order");
        System.out.println("5. Get All Orders");
        System.out.print("Choose an option: ");
        int choice = sc.nextInt();

        switch (choice) {
            case 1:
                System.out.print("Enter Order ID: ");
                int orderId = sc.nextInt();
                System.out.print("Enter User ID: ");
                int userId = sc.nextInt();
                System.out.print("Enter Restaurant ID: ");
                int restaurantId = sc.nextInt();
                System.out.print("Enter Total Amount: ");
                double totalAmount = sc.nextDouble();
                sc.nextLine(); // consume newline
                System.out.print("Enter Order Status: ");
                String status = sc.nextLine();
                System.out.print("Enter Payment Mode: ");
                String paymentMode = sc.nextLine();

                Order order = new Order(orderId, userId, restaurantId, new Timestamp(System.currentTimeMillis()),
                        totalAmount, status, paymentMode);

                dao.addOrder(order);
                System.out.println("Order added successfully.");
                break;

            case 2:
                System.out.print("Enter Order ID to fetch: ");
                Order ord = dao.getOrder(sc.nextInt());
                System.out.println(ord);
                break;

            case 3:
                System.out.print("Enter Order ID to update: ");
                int upId = sc.nextInt();
                Order existing = dao.getOrder(upId);
                if (existing != null) {
                    System.out.print("Enter new Total Amount: ");
                    existing.setTotalAmount(sc.nextDouble());
                    sc.nextLine();
                    System.out.print("Enter new Status: ");
                    existing.setStatus(sc.nextLine());
                    System.out.print("Enter new Payment Mode: ");
                    existing.setPaymentMode(sc.nextLine());
                    dao.updateOrder(existing);
                    System.out.println("Order updated successfully.");
                } else {
                    System.out.println("Order not found.");
                }
                break;

            case 4:
                System.out.print("Enter Order ID to delete: ");
                dao.deleteOrder(sc.nextInt());
                System.out.println("Order deleted successfully.");
                break;

            case 5:
                List<Order> list = dao.getAllOrders();
                for (Order o : list) {
                    System.out.println(o);
                }
                break;

            default:
                System.out.println("Invalid option.");
        }

        sc.close();
    }
}
