package com.codegym.project_team2.service;

import com.codegym.project_team2.dto.DishOptionDto;
import com.codegym.project_team2.repository.DishOptionRepository;

import java.util.List;

public class DishOptionService implements IDishOptionService {
    private DishOptionRepository dishOptionRepository = new DishOptionRepository();
    @Override
    public List<DishOptionDto> showByRestaurantId(int restaurantId) {
        return dishOptionRepository.showByRestaurantId(restaurantId);
    }

    @Override
    public List<DishOptionDto> showByDishId(int restaurantId) {
        return dishOptionRepository.showByDishId(restaurantId);
    }

    @Override
    public boolean delete(int dishOptionId) {
        return dishOptionRepository.delete(dishOptionId);
    }

    @Override
    public boolean add(DishOptionDto dishOption) {
        return dishOptionRepository.add(dishOption);
    }
}
