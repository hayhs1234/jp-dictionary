package com.jpdictionary.shadowing.repository;

import com.jpdictionary.shadowing.entity.ShadowingVideo;
import com.jpdictionary.shadowing.entity.UserShadowingHistory;

public record VisibleHistoryRow(UserShadowingHistory history, ShadowingVideo video) {
}

