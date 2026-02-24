<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 3/30/2025
  Time: 7:48 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>My Orders</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
            crossorigin="anonymous"></script>
    <style>
        :root {
            --primary: #0070f3;
            --primary-foreground: #ffffff;
            --secondary: #f5f5f5;
            --secondary-foreground: #111111;
            --accent: #00a8ff;
            --accent-foreground: #ffffff;
            --background: #ffffff;
            --foreground: #111111;
            --card: #ffffff;
            --card-foreground: #111111;
            --popover: #ffffff;
            --popover-foreground: #111111;
            --muted: #f5f5f5;
            --muted-foreground: #666666;
            --destructive: #ff0000;
            --destructive-foreground: #ffffff;
            --border: #e5e5e5;
            --input: #e5e5e5;
            --ring: #0070f3;
        }

        body {
            background-color: var(--secondary);
            color: var(--foreground);
        }

        .card {
            border: 1px solid var(--border);
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .status-card {
            border-radius: 10px;
        }

        .status-card.received {
            background-color: #e3f2fd;
            border-color: #90caf9;
        }

        .status-card.preparing {
            background-color: #fff3e0;
            border-color: #ffe0b2;
        }

        .status-card.ready {
            background-color: #e8f5e9;
            border-color: #a5d6a7;
        }

        .status-card.completed {
            background-color: #e0f2f1;
            border-color: #80cbc4;
        }

        .badge {
            padding: 8px 12px;
            border-radius: 6px;
            font-weight: 500;
        }

        .status-received {
            background-color: #e3f2fd;
            color: #1976d2;
        }

        .status-preparing {
            background-color: #fff3e0;
            color: #f57c00;
        }

        .status-ready {
            background-color: #e8f5e9;
            color: #388e3c;
        }

        .status-completed {
            background-color: #e0f2f1;
            color: #00796b;
        }

        .status-cancelled {
            background-color: #ffebee;
            color: #c62828;
        }

        .btn-group .btn {
            border-color: var(--border);
        }

        .dropdown-menu {
            border-color: var(--border);
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .table th {
            background-color: var(--secondary);
            border-bottom-width: 1px;
        }

        .modal-content {
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        @media (max-width: 768px) {
            .status-card {
                margin-bottom: 1rem;
            }

            .table-responsive {
                margin: 0 -1rem;
            }
        }
    </style>
</head>
<body>
<c:import url="../../view/layout/owner_header.jsp"/>

<div class="container-fluid py-4">
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <h2 class="mb-0">Order Management</h2>
            </div>
        </div>
    </div>
    <div class="card">
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead>
                    <tr>
                        <th>Order</th>
                        <th>Customer</th>
                        <th>Order Details</th>
                        <th>Time</th>
                        <th>Status</th>
                        <th>Actions</th>
                        <th>Cancel</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${orders}" var="order">
                        <tr>
                            <td>${order.getId()}</td>
                            <td>${order.getCustomerName()}</td>
                            <td>
                                <c:forEach items="${order.getOrderDetails()}" var="orderDetail">
                                    <p>${orderDetail.getDishName()} x ${orderDetail.getDishQuantity()}</p>
                                </c:forEach>
                            </td>
                            <td>${order.getCreatedAtAsString()}</td>
                            <td><span>${order.getStatus()}</span></td>
                            <td>
                                <div class="btn-group">
                                    <c:if test="${(order.getStatus() == 'confirmed') ||
                                    (order.getStatus() == 'preparing') || (order.getStatus() == 'ready')}">
                                        <form action="/orders" method="get">
                                            <input type="hidden" name="action" value="updateOrder">
                                            <input type="hidden" name="orderId" value="${order.getId()}">
                                            <input type="hidden" name="status" value="${order.getStatus()}">
                                            <button type="submit" class="btn btn-sm btn-outline-primary">Update Status</button>
                                        </form>
                                    </c:if>
                                </div>
                            </td>
                            <td>
                                <form action="/orders" method="get">
                                    <input type="hidden" name="action" value="cancelOrder">
                                    <input type="hidden" name="orderId" value="${order.getId()}">
                                    <button type="submit" class="btn btn-sm btn-outline-danger">Cancel Order</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>
