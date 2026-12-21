package com.jpdictionary.shadowing.repository;

import com.jpdictionary.shadowing.entity.ShadowingSegment;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface ShadowingSegmentRepository extends JpaRepository<ShadowingSegment, Long> {

    List<ShadowingSegment> findByVideoIdOrderBySeqIndexAsc(Long videoId);

    Optional<ShadowingSegment> findByIdAndVideoId(Long id, Long videoId);

    long countByVideoId(Long videoId);

    void deleteByVideoId(Long videoId);
}

