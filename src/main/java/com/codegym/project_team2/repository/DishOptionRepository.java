package com.codegym.project_team2.repository;

import com.codegym.project_team2.dto.DishOptionDto;
import com.codegym.project_team2.util.BaseRepository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DishOptionRepository implements IDishOptionRepository {
    final String FIND_BY_RESTAURANT_ID = "SELECT di_op.* FROM dish_options di_op join dishes d on di_op.dish_id = d.id where restaurant_id = ?";
    final String FIND_BY_DISH_ID = "SELECT * FROM dish_options where dish_id = ?";
    final String DELETE = "DELETE FROM dish_options WHERE id = ?";
    final String ADD = "INSERT INTO dish_options (`dish_id`, `option_name`, `option_price`) VALUES (?, ?, ?)";

    @Override
    public List<DishOptionDto> showByRestaurantId(int restaurantId) {
        List<DishOptionDto> dishOptionList = new ArrayList<>();
        try {
            Connection connection = BaseRepository.getConnectDB();
            PreparedStatement preparedStatement = connection.prepareStatement(FIND_BY_RESTAURANT_ID);
            preparedStatement.setInt(1, restaurantId);
            ResultSet resultSet = preparedStatement.executeQuery();
            while (resultSet.next()) {
                dishOptionList.add(mapToDishOption(resultSet));
            }
            return dishOptionList;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<DishOptionDto> showByDishId(int dishId) {
        List<DishOptionDto> dishOptionList = new ArrayList<>();
        try {
            Connection connection = BaseRepository.getConnectDB();
            PreparedStatement preparedStatement = connection.prepareStatement(FIND_BY_DISH_ID);
            preparedStatement.setInt(1, dishId);
            ResultSet resultSet = preparedStatement.executeQuery();
            while (resultSet.next()) {
                dishOptionList.add(mapToDishOption(resultSet));
            }
            return dishOptionList;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public boolean delete(int dishOptionId) {
        try {
            Connection connection = BaseRepository.getConnectDB();
            PreparedStatement preparedStatement = connection.prepareStatement(DELETE);
            preparedStatement.setInt(1, dishOptionId);
            int affectedRows = preparedStatement.executeUpdate();
            if (affectedRows == 1) {
                return true;
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return false;
    }

    @Override
    public boolean add(DishOptionDto dishOption) {
        try {
            Connection connection = BaseRepository.getConnectDB();
            PreparedStatement preparedStatement = connection.prepareStatement(ADD);
            preparedStatement.setInt(1, dishOption.getDishId());
            preparedStatement.setString(2, dishOption.getOptionName());
            preparedStatement.setFloat(3, dishOption.getOptionPrice());
            int affectedRows = preparedStatement.executeUpdate();
            if (affectedRows == 1) {
                return true;
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return false;
    }

    private DishOptionDto mapToDishOption(ResultSet resultSet) throws SQLException {
        int id = resultSet.getInt("id");
        int dishId = resultSet.getInt("dish_id");
        String optionName = resultSet.getString("option_name");
        float optionPrice = resultSet.getFloat("option_price");
        return new DishOptionDto(id, dishId, optionName, optionPrice);
    }
}
