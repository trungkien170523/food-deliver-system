package com.codegym.project_team2.service;

import com.codegym.project_team2.dto.DishOptionDto;

import java.util.List;

public interface IDishOptionService {
    List<DishOptionDto> showByRestaurantId(int restaurantId);

    List<DishOptionDto> showByDishId(int restaurantId);

    boolean delete(int dishOptionId);

    boolean add(DishOptionDto dishOption);
}
