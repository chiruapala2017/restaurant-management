package com.restaurant.management.service;

import com.restaurant.management.dto.CreateMenuItemRequest;
import com.restaurant.management.dto.MenuItemResponse;
import com.restaurant.management.entity.MenuItem;
import com.restaurant.management.exception.DuplicateMenuItemException;
import com.restaurant.management.repository.MenuItemRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class MenuItemService {

    private final MenuItemRepository menuItemRepository;

    public MenuItemResponse createMenuItem(CreateMenuItemRequest request) {
        if (menuItemRepository.existsByName(request.getName())) {
            throw new DuplicateMenuItemException("Menu item with this name already exists");
        }

        MenuItem menuItem = MenuItem.builder()
                .name(request.getName())
                .description(request.getDescription())
                .price(request.getPrice())
                .currency(request.getCurrency())
                .category(request.getCategory())
                .isAvailable(request.isAvailable())
                .build();

        return toResponse(menuItemRepository.save(menuItem));
    }

    public List<MenuItemResponse> getAllMenuItems() {
        return menuItemRepository.findAll().stream()
                .map(this::toResponse)
                .toList();
    }

    private MenuItemResponse toResponse(MenuItem item) {
        return MenuItemResponse.builder()
                .menuId(item.getMenuId())
                .name(item.getName())
                .description(item.getDescription())
                .price(item.getPrice())
                .currency(item.getCurrency())
                .category(item.getCategory())
                .isAvailable(item.isAvailable())
                .createdAt(item.getCreatedAt())
                .build();
    }
}
