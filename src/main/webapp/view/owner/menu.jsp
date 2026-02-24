<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 3/26/2025
  Time: 12:06 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>My Menu</title>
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
            --accent: #ffb800;
            --accent-foreground: #111111;
            --background: #ffffff;
            --foreground: #111111;
            --card: #ffffff;
            --card-foreground: #111111;
            --border: #e5e5e5;
            --input: #e5e5e5;
            --ring: #0070f3;
            --radius: 0.5rem;
            --shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1);
        }

        body {
            background-color: var(--background);
            color: var(--foreground);
        }

        .menu-item-img {
            width: 200px;
            height: 200px;
            object-fit: cover;
            border-radius: var(--radius);
        }

        .menu-item-title {
            margin-bottom: 0.25rem;
            color: var(--card-foreground);
        }

        .menu-item-description {
            font-size: 0.875rem;
            color: var(--secondary-foreground);
            margin-bottom: 0.25rem;
        }

        .menu-item-price {
            font-weight: bold;
            color: var(--primary);
            margin-bottom: 0;
        }

        .dish-detail-img {
            width: 100%;
            max-width: 00px;
            height: auto;
            border-radius: var(--radius);
            margin-bottom: 1rem;
        }

        .dish-stats p {
            margin-bottom: 0.5rem;
        }

        .option-list .card {
            border-color: var(--border);
            transition: all 0.2s ease;
        }

        .option-list .card:hover {
            border-color: var(--primary);
            background-color: var(--secondary);
        }

        .form-check-input:checked {
            background-color: var(--primary);
            border-color: var(--primary);
        }

        .form-switch .form-check-input {
            cursor: pointer;
        }

        @media (max-width: 768px) {
            .menu-item-img {
                width: 60px;
                height: 60px;
            }

            .menu-item-title {
                font-size: 1rem;
            }

            .menu-item-description {
                font-size: 0.8rem;
            }
        }
    </style>
</head>
<body>
<c:import url="../../view/layout/owner_header.jsp"/>
<div class="card shadow-sm">
    <div class="card-body">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="card-title">Menu Management</h3>
            <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addDishModal">
                <i class="bi bi-plus-circle"></i> Add New Dish
            </button>
        </div>

        <div class="menu-list">
            <c:forEach items="${dishList}" var="dish">
                <div class="menu-item card mb-3">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-auto">
                                <img src="resources/images/food/${dish.getDishImg()}"
                                     class="menu-item-img"
                                     alt="Menu Item">
                            </div>
                            <div class="col">
                                <h5 class="menu-item-title">${dish.getDishName()}</h5>
                                <p class="menu-item-description">${dish.getDescription()}</p>
                                <p class="menu-item-price">${dish.getDishPrice()} vnd</p>
                                <c:choose>
                                    <c:when test="${dish.isAvailable()}">
                                        <span class="badge bg-success">Available</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger">Out Of Order</span>
                                    </c:otherwise>
                                </c:choose>
                                <div class="dish-options mt-4">
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <h6 class="mb-0">Dish Options</h6>
                                        <button class="btn btn-primary btn-sm" data-bs-toggle="modal"
                                                data-bs-target="#addOptionModal" onclick="detailAddDishOptionInfo(`${dish.getId()}`)">
                                            <i class="bi bi-plus-circle"></i> Add Option
                                        </button>
                                    </div>
                                    <div class="option-list">
                                        <c:forEach items="${dish.getDishOptionList()}" var="dishOption">
                                            <div class="card mb-2">
                                                <div class="card-body p-2">
                                                    <div class="row align-items-center">
                                                        <div class="col">
                                                            <h6 class="mb-0">${dishOption.getOptionName()}</h6>
                                                            <small class="text-muted">
                                                                    ${dishOption.getOptionPrice()}<span> vnđ</span>
                                                            </small>
                                                        </div>
                                                        <div class="col-auto">
                                                            <form action="/menus" method="get">
                                                                <input type="hidden" name="action"
                                                                       value="deleteDishOption">
                                                                <input type="hidden" name="dishOptionId"
                                                                       value="${dishOption.getId()}">
                                                                <button type="submit" class="btn btn-sm btn-danger">
                                                                    <i class="bi bi-trash">Delete</i>
                                                                </button>
                                                            </form>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </div>
                            <div class="col-auto">
                                <button class="btn btn-sm btn-info me-2" data-bs-toggle="modal"
                                        data-bs-target="#dishEditModal"
                                        onclick="detailInfo(`${dish.getId()}`, `${dish.getDishImg()}`,
                                                `${dish.isAvailable()}`, `${dish.getDishName()}`,
                                                `${dish.getDishPrice()}`, `${dish.getDescription()}`)">
                                    <i class="bi bi-info-circle">Edit</i>
                                </button>
                                <button class="btn btn-sm btn-danger" data-bs-toggle="modal"
                                        data-bs-target="#deleteConfirmModal" onclick="deleteInfo(`${dish.getId()}`)">
                                    <i class="bi bi-trash">Delete</i>
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>

<div class="modal fade" id="addDishModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Add New Dish</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form action="/menus" method="post" enctype="multipart/form-data">
                    <div class="mb-3">
                        <input type="hidden" name="action" value="addDish">
                        <label class="form-label">Dish Name</label>
                        <input type="text" class="form-control" name="dishName">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Description</label>
                        <textarea class="form-control" rows="3" name="description"></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Price</label>
                        <input type="number" class="form-control" step="0.01" name="dishPrice">
                    </div>
                    <div class="mb-3 form-check">
                        <input type="checkbox" class="form-check-input" id="availabilityCheck" checked
                               name="isAvailable">
                        <label class="form-check-label" for="availabilityCheck">Available for Order</label>
                        <div class="mb-3">
                            <label class="form-label">Dish Image</label>
                            <input type="file" class="form-control" name="dishImg">
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                            <button type="submit" class="btn btn-primary">Add Dish</button>
                        </div>
                    </div>
                </form>
            </div>

        </div>
    </div>
</div>

<div class="modal fade" id="dishEditModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Dish Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="text-center mb-3">
                    <img class="dish-detail-img" id="detailDishImg"
                         alt="Dish">
                </div>
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h4 class="mb-0" id="detailDishName"></h4>
                    <span id="detailDishIsAvailable"></span>
                </div>
                <div>
                    <p><strong>Price:</strong><span id="detailDishPrice"></span></p>
                </div>
                <div class="dish-description mt-3">
                    <h5>Description</h5>
                    <p id="detailDescription"></p>
                </div>
                <form action="/menus" method="post">
                    <div class="mb-3">
                        <input type="hidden" name="action" value="editDish">
                        <input type="hidden" name="dishId" id="editDishId">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Description</label>
                        <textarea class="form-control" rows="3" name="description"></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Price</label>
                        <input type="number" class="form-control" step="0.01" name="dishPrice">
                    </div>
                    <div class="mb-3 form-check">
                        <input type="checkbox" class="form-check-input" id="editAvailabilityCheck" checked
                               name="isAvailable">
                        <label class="form-check-label" for="availabilityCheck">Available for Order</label>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                            <button type="submit" class="btn btn-primary">Edit Dish</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="deleteConfirmModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Confirm Delete</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete this dish? This action cannot be undone.</p>
            </div>
            <div class="modal-footer">
                <form action="/menus" method="get">
                    <input type="hidden" name="id" id="deleteId">
                    <input type="hidden" name="action" value="deleteDish">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-danger">Delete</button>
                </form>

            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="addOptionModal" tabindex="-1">
    <div class="modal-dialog modal-sm">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Add New Option</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form action="/menus" method="post">
                <div class="modal-body">
                    <input type="hidden" name="action" value="addDishOption">
                    <input type="hidden" name="dishId" id="dishIdToAddDishOption">
                    <div class="mb-3">
                        <label class="form-label">Option Name</label>
                        <input type="text" class="form-control" placeholder="e.g., Extra Cheese" name="optionName">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Price</label>
                        <input type="number" class="form-control" step="0.01" placeholder="0.00" name="optionPrice">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Add Option</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function deleteInfo(deleteId) {
        document.getElementById("deleteId").value = deleteId;
    }

    function detailInfo(editDishId, detailDishImg, detailDishIsAvailable, detailDishName, detailDishPrice,
                        detailDescription) {
        let detailDishImgScr = "resources/images/food/" + detailDishImg;
        document.getElementById("detailDishImg").src = detailDishImgScr;

        document.getElementById("detailDishName").innerText = detailDishName;

        if (detailDishIsAvailable === "true") {
            document.getElementById("detailDishIsAvailable").className = "badge bg-success";
            document.getElementById("detailDishIsAvailable").innerText = "Available";
        } else {
            document.getElementById("detailDishIsAvailable").className = "badge bg-danger";
            document.getElementById("detailDishIsAvailable").innerText = "Out Of Order";
        }

        document.getElementById("detailDishPrice").innerText = " " + detailDishPrice + " vnđ";

        document.getElementById("detailDescription").innerText = detailDescription;

        document.getElementById("editDishId").value = editDishId;
    }

    function detailAddDishOptionInfo(dishId) {
        document.getElementById("dishIdToAddDishOption").value = dishId;
    }
</script>
</body>
</html>
