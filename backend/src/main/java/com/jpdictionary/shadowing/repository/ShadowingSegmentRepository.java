package com.jpdictionary.shadowing.repository;

import com.jpdictionary.shadowing.entity.ShadowingSegment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

public interface ShadowingSegmentRepository extends JpaRepository<ShadowingSegment, Long> {

    List<ShadowingSegment> findByVideoIdOrderBySeqIndexAsc(Long videoId);

    Optional<ShadowingSegment> findByIdAndVideoId(Long id, Long videoId);

    @Query("""
            SELECT s.videoId AS videoId, COUNT(s) AS segmentCount
            FROM ShadowingSegment s
            WHERE s.videoId IN :videoIds
            GROUP BY s.videoId
            """)
    List<VideoSegmentCountProjection> countByVideoIdIn(@Param("videoIds") Collection<Long> videoIds);

    void deleteByVideoId(Long videoId);
}

