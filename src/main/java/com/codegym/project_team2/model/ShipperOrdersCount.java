package com.codegym.project_team2.model;

public class ShipperOrdersCount {
    private int id;
    private int ordersCount;
    public ShipperOrdersCount(int id, int ordersCount) {
        this.id = id;
        this.ordersCount = ordersCount;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getOrdersCount() {
        return ordersCount;
    }

    public void setOrdersCount(int ordersCount) {
        this.ordersCount = ordersCount;
    }
}
