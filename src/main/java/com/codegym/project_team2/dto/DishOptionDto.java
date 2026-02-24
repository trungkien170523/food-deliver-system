package com.codegym.project_team2.dto;

public class DishOptionDto {
    private int id;
    private int dishId;
    private String optionName;
    private float optionPrice;

    public DishOptionDto() {
    }

    public DishOptionDto(int id, int dishId, String optionName, float optionPrice) {
        this.id = id;
        this.dishId = dishId;
        this.optionName = optionName;
        this.optionPrice = optionPrice;
    }

    public DishOptionDto(int dishId, String optionName, float optionPrice) {
        this.dishId = dishId;
        this.optionName = optionName;
        this.optionPrice = optionPrice;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getDishId() {
        return dishId;
    }

    public void setDishId(int dishId) {
        this.dishId = dishId;
    }

    public String getOptionName() {
        return optionName;
    }

    public void setOptionName(String optionName) {
        this.optionName = optionName;
    }

    public float getOptionPrice() {
        return optionPrice;
    }

    public void setOptionPrice(float optionPrice) {
        this.optionPrice = optionPrice;
    }
}
