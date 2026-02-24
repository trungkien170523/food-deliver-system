package com.codegym.project_team2.repository;

import com.codegym.project_team2.model.DeliveryItem;
import com.codegym.project_team2.model.DishOption;
import com.codegym.project_team2.model.ShipperOrdersCount;
import com.codegym.project_team2.service.DeliveryService;
import com.codegym.project_team2.util.BaseRepository;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DeliveryRepository implements IDeliveryRepository {
    @Override
    public List<DeliveryItem> getDeliveryItems(int id) {
        String query = "call GetShipperDeliveryList(?)";
        List<DeliveryItem> deliveryItems = new ArrayList<>();
        Connection connection = BaseRepository.getConnectDB();
        try {
            PreparedStatement statement = connection.prepareStatement(query);
            statement.setInt(1, id);
            statement.execute();
            ResultSet resultSet = statement.getResultSet();
            while (resultSet.next()) {
                int orderId = resultSet.getInt("OrderId");
                String restaurantName = resultSet.getString("RestaurantName");
                String customerName = resultSet.getString("CustomerName");
                String dishesWithQuantity = resultSet.getString("DishesWithQuantity");
                Timestamp pickkupTime = resultSet.getTimestamp("PickupTime");
                Timestamp deliverdTime = resultSet.getTimestamp("DeliveredTime");
                String deliveryStatus = resultSet.getString("OrderStatus");
                double deliveryPrice = resultSet.getDouble("TotalPrice");
                DeliveryItem deliveryItem = new DeliveryItem(orderId, restaurantName, customerName, dishesWithQuantity, pickkupTime, deliverdTime, deliveryStatus, deliveryPrice);
                deliveryItems.add(deliveryItem);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return deliveryItems;
    }

    @Override
    public DeliveryItem getDeliveryItemById(int id) {
        String query = "call GetOrderDetails(?)";
        Connection connection = BaseRepository.getConnectDB();
        try {
            PreparedStatement statement = connection.prepareStatement(query);
            statement.setInt(1, id);
            statement.execute();
            ResultSet resultSet = statement.getResultSet();
            if (resultSet.next()) {
                int orderId = resultSet.getInt("OrderId");
                String restaurantName = resultSet.getString("RestaurantName");
                String customerName = resultSet.getString("CustomerName");
                String dishesWithQuantity = resultSet.getString("DishesWithQuantity");
                Timestamp pickkupTime = resultSet.getTimestamp("PickupTime");
                Timestamp deliverdTime = resultSet.getTimestamp("DeliveredTime");
                String deliveryStatus = resultSet.getString("OrderStatus");
                double deliveryPrice = resultSet.getDouble("TotalPrice");
                DeliveryItem deliveryItem = new DeliveryItem(orderId, restaurantName, customerName, dishesWithQuantity, pickkupTime, deliverdTime, deliveryStatus, deliveryPrice);
                return deliveryItem;
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return null;
    }
    public List<DishOption> getDishesWithOption(int id) {
        String query = "call GetOrderDishesWithOptions(?)";
        List<DishOption> dishesOptions = new ArrayList<>();
        Connection connection = BaseRepository.getConnectDB();
        try {
            PreparedStatement statement = connection.prepareStatement(query);
            statement.setInt(1, id);
            statement.execute();
            ResultSet resultSet = statement.getResultSet();
            while (resultSet.next()) {
                int dishId = resultSet.getInt("DishID");
                String dishName = resultSet.getString("DishName");
                int dishQuantity = resultSet.getInt("Quantity");
                String options = resultSet.getString("Options");
                DishOption dishOption = new DishOption(dishId, dishName, dishQuantity, options);
                dishesOptions.add(dishOption);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return dishesOptions;
    }

    @Override
    public void changeDeliveryStatus(int id, String status) {
        String query = "UPDATE `food_ordering_system`.`orders` SET `status` = ? WHERE (`id` = ?);";
        Connection connection = BaseRepository.getConnectDB();
        try {
            PreparedStatement statement = connection.prepareStatement(query);
            statement.setString(1, status);
            statement.setInt(2, id);
            statement.execute();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public int showNumbersOfOrdersHistory(int id) {
        String query = "call CountShipperOrders(?)";
        Connection connection = BaseRepository.getConnectDB();
        try {
            PreparedStatement statement = connection.prepareStatement(query);
            statement.setInt(1, id);
            statement.execute();
            ResultSet resultSet = statement.getResultSet();
            while (resultSet.next()) {
                int numberofOrders = resultSet.getInt("NumberOfOrders");
                return numberofOrders;
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return 0;
    }

    @Override
    public int shipperWithLeastOrders() {
        String query = "call GetShipperOrderCounts();";
        Connection connection = BaseRepository.getConnectDB();
        List<ShipperOrdersCount> shipperOrdersCounts = new ArrayList<>();
        try {
            PreparedStatement statement = connection.prepareStatement(query);
            statement.execute();
            ResultSet resultSet = statement.getResultSet();
            while (resultSet.next()){
                int id = resultSet.getInt("ShipperID");
                int ordersCount = resultSet.getInt("CurrentOrderCount");
                ShipperOrdersCount shipperOrdersCount = new ShipperOrdersCount(id, ordersCount);
                shipperOrdersCounts.add(shipperOrdersCount);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return shipperOrdersCounts.get(shipperOrdersCounts.size()-1).getId();
    }

    @Override
    public void addOrderToShipper() {
        DeliveryService deliveryService = new DeliveryService();
        String query = "SELECT o.id FROM orders o LEFT JOIN shipper_orders so ON o.id = so.order_id WHERE so.order_id IS NULL";
        Connection connection = BaseRepository.getConnectDB();
        try {
            PreparedStatement statement = connection.prepareStatement(query);
            ResultSet resultSet = statement.executeQuery(); // Use executeQuery instead of execute
            List<Integer> orderIds = new ArrayList<>(); // Store the order IDs

            while (resultSet.next()) {
                int orderId = resultSet.getInt("id");
                orderIds.add(orderId); // Add order id to the list
            }

            for (int orderId : orderIds) { // Loop through the order IDs
                int leastBusyShipperId = deliveryService.shipperWithLeastOrders();
                String insertShipperOrder = "INSERT INTO shipper_orders (order_id, shipper_id) VALUES (" + orderId + ", " + leastBusyShipperId + ")";
                statement.executeUpdate(insertShipperOrder);
            }

        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public void confirmShipper(int shipperId, int orderId) {
        String query = "UPDATE orders SET shipper_id = ? WHERE id = ?;";
        Connection connection = BaseRepository.getConnectDB();
        try {
            PreparedStatement statement = connection.prepareStatement(query);
            statement.setInt(1, shipperId);
            statement.setInt(2, orderId);
            statement.execute();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

}
