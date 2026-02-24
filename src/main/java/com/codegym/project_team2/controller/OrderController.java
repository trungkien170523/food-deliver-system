package com.codegym.project_team2.controller;

import com.codegym.project_team2.dto.OrderDto;
import com.codegym.project_team2.dto.RestaurantDto;
import com.codegym.project_team2.model.User;
import com.codegym.project_team2.service.IOrderService;
import com.codegym.project_team2.service.IRestaurantService;
import com.codegym.project_team2.service.OrderService;
import com.codegym.project_team2.service.RestaurantService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "OrderController", value = "/orders")
public class OrderController extends HttpServlet {
    private IRestaurantService restaurantService = new RestaurantService();
    private IOrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //lay du lieu action
        String action = req.getParameter("action");
        if (action == null) {
            action = "";
        }
        switch (action) {
            case "showOrder":
                showOrder(req, resp);
                break;
            case "updateOrder":
                updateStatus(req, resp);
                break;
            case "cancelOrder":
                cancelStatus(req, resp);
                break;
        }
    }

    private void cancelStatus(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int orderId = Integer.parseInt(req.getParameter("orderId"));
        orderService.update(orderId, "cancelled");
        showOrder(req, resp);
    }

    private void updateStatus(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int orderId = Integer.parseInt(req.getParameter("orderId"));
        String status = req.getParameter("status").toString();
        if (status.equals("confirmed")) {
            orderService.update(orderId, "preparing");
        } else if (status.equals("preparing")) {
            orderService.update(orderId, "ready");
        } else if (status.equals("ready")) {
            orderService.update(orderId, "delivering");
        }
        showOrder(req, resp);
    }

    private void showOrder(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        int userId = user.getId();
        RestaurantDto restaurant = restaurantService.show(userId);

        List<OrderDto> orders = orderService.getOrdersByRestaurantId(restaurant.getId());
        req.setAttribute("orders", orders);

        req.getRequestDispatcher("/view/owner/order.jsp").forward(req, resp);
    }

    private void deleteOrder(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int orderId = Integer.parseInt(req.getParameter("orderId"));
        orderService.delete(orderId);
        showOrder(req, resp);
    }
}
