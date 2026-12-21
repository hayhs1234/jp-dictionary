package com.jpdictionary.shadowing.repository;

import com.jpdictionary.shadowing.entity.ShadowingVideo;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

public interface ShadowingVideoRepository extends JpaRepository<ShadowingVideo, Long> {

    Optional<ShadowingVideo> findByYoutubeVideoId(String youtubeVideoId);

    Optional<ShadowingVideo> findByIdAndHiddenFalse(Long id);

    @Query("""
            SELECT v FROM ShadowingVideo v
            WHERE v.hidden = false
              AND (:featured IS NULL OR v.featured = :featured)
              AND (:jlptLevel IS NULL OR v.jlptLevel = :jlptLevel)
              AND (:query IS NULL OR LOWER(v.title) LIKE LOWER(CONCAT('%', :query, '%'))
                   OR LOWER(COALESCE(v.channelName, '')) LIKE LOWER(CONCAT('%', :query, '%')))
            ORDER BY v.featured DESC, v.createdAt DESC
            """)
    Page<ShadowingVideo> searchVisibleVideos(
            @Param("featured") Boolean featured,
            @Param("jlptLevel") String jlptLevel,
            @Param("query") String query,
            Pageable pageable
    );

    Page<ShadowingVideo> findAllByOrderByFeaturedDescCreatedAtDesc(Pageable pageable);
}

