package com.jpdictionary.notification.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NotificationPageDto {

    private List<NotificationDto> items;
    private int page;
    private int size;
    private long totalItems;
    private int totalPages;
    private long unreadCount;
}

