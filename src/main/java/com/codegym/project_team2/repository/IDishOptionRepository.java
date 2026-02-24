package com.codegym.project_team2.repository;

import com.codegym.project_team2.dto.DishOptionDto;

import java.util.List;

public interface IDishOptionRepository {
    List<DishOptionDto> showByRestaurantId(int restaurantId);

    List<DishOptionDto> showByDishId(int dishId);

    boolean delete(int dishOptionId);

    boolean add(DishOptionDto dishOption);
}
