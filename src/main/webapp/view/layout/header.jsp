<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Thêm JSTL nếu chưa có -->
<%--<link rel="stylesheet" href="/resources/css/customer/header.css" type="text/css" />--%>
<style>
    body {
        font-family: 'Arial', sans-serif;
        background-color: #f1f1f1;
        color: #343a40;
        line-height: 1.6;
    }

    /* Navbar Styling */
    .navbar {
        padding: 15px;
        background-color: #343a40;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }

    .navbar-brand {
        margin-right: 20px;
        font-weight: bold;
        font-size: 1.2em;
    }

    .navbar-nav {
        display: flex;
        flex-direction: row;
        justify-content: flex-start;
        margin-left: 20px;
    }

    .navbar-nav .nav-item {
        margin-right: 20px;
    }

    .navbar-nav .nav-item:last-child {
        margin-right: 0;
    }

    .navbar-nav .nav-link {
        color: #fff !important;
        font-weight: bold;
        text-transform: uppercase;
        padding: 10px 20px;
        text-align: left;
    }

    .navbar-nav .nav-link:hover {
        color: #689ff2 !important;
        background-color: #444;
    }
</style>

<header class="bg-dark text-white p-3">
    <nav class="navbar navbar-expand-lg navbar-dark">
        <!-- Xóa logo "Hệ thống Đặt Món Ăn" -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <!-- Menu Navbar (các mục đều nằm bên trái) -->
            <ul class="navbar-nav ml-0"> <!-- Không cần margin-left ở đây -->
                <li class="nav-item"><a class="nav-link" href="/customer">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="/customer?action=cart">Carts</a></li>
                <li class="nav-item"><a class="nav-link" href="/customer?action=order_history">Order History</a></li>
                <li class="nav-item"><a class="nav-link" href="/customer?action=profile">My Profile</a></li>
                <li class="nav-item"><a class="nav-link" href="/customer?action=order_recent">Recent Order</a></li>
                <li class="nav-item"><a class="nav-link" href="/customer?action=list_restaurant">List Restaurant</a>
                </li>
            </ul>

            <!-- Form tìm kiếm -->
            <form action="/customer" method="get" class="d-flex align-items-center" style="margin-left: 20px;">
                <input hidden="hidden" name="action" value="search_dishes">
                <input value="${searchName}" class="form-control form-control-sm w-50" name="searchName"
                       placeholder="Enter the food name" aria-label="Search"
                       style="height: 38px; vertical-align: middle; margin-right: 10px;">
                <button class="btn btn-primary btn-sm ml-2"
                        style="height: 38px; vertical-align: middle; line-height: 1.5;">
                    Search
                </button>
            </form>

            <!-- Kiểm tra trạng thái đăng nhập -->
            <div class="ml-3 d-flex align-items-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <!-- Nếu đã đăng nhập, hiển thị tên người dùng -->
                        <span class="text-white" style="padding-left: 10px; padding-right: 15px; font-size: 1em;">
                            Xin chào, ${sessionScope.user.fullName}
                        </span>
                        <a class="nav-link text-white" href="/customer?action=logout"
                           style="padding-left: 10px; padding-right: 10px; font-size: 1em; font-weight: normal;">Logout</a>
                    </c:when>
                    <c:otherwise>
                        <!-- Nếu chưa đăng nhập, hiển thị Login và Register -->
                        <a class="nav-link text-white" href="/login"
                           style="padding-left: 10px; padding-right: 15px; font-size: 1em; font-weight: normal;">Login</a>
                        <span class="text-white">|</span>
                        <a class="nav-link text-white" href="/register"
                           style="padding-left: 10px; padding-right: 10px; font-size: 1em; font-weight: normal;">Register</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </nav>
</header>