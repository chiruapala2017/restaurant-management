package com.restaurant.management.dto;

import com.restaurant.management.enums.Category;
import lombok.Builder;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Data
@Builder
public class MenuItemResponse {

    private UUID menuId;
    private String name;
    private String description;
    private BigDecimal price;
    private String currency;
    private Category category;
    private boolean isAvailable;
    private LocalDateTime createdAt;
}
