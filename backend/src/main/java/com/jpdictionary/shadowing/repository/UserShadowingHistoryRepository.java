package com.jpdictionary.shadowing.repository;

import com.jpdictionary.shadowing.entity.UserShadowingHistory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

public interface UserShadowingHistoryRepository extends JpaRepository<UserShadowingHistory, Long> {

    Optional<UserShadowingHistory> findByUserIdAndVideoId(Long userId, Long videoId);

    List<UserShadowingHistory> findByUserIdAndVideoIdIn(Long userId, Collection<Long> videoIds);

    @Query(
            value = """
                    SELECT new com.jpdictionary.shadowing.repository.VisibleHistoryRow(h, v)
                    FROM UserShadowingHistory h
                    JOIN ShadowingVideo v ON v.id = h.videoId
                    WHERE h.userId = :userId
                      AND v.hidden = false
                    ORDER BY h.lastPracticedAt DESC, h.id DESC
                    """,
            countQuery = """
                    SELECT COUNT(h)
                    FROM UserShadowingHistory h
                    JOIN ShadowingVideo v ON v.id = h.videoId
                    WHERE h.userId = :userId
                      AND v.hidden = false
                    """
    )
    Page<VisibleHistoryRow> findVisibleHistoryByUserId(
            @Param("userId") Long userId,
            Pageable pageable
    );
}

