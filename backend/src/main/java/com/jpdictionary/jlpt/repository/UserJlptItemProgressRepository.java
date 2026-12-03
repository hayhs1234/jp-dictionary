package com.jpdictionary.jlpt.repository;

import com.jpdictionary.jlpt.entity.UserJlptItemProgress;
import com.jpdictionary.jlpt.enums.JlptSkillType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserJlptItemProgressRepository extends JpaRepository<UserJlptItemProgress, Long> {

    List<UserJlptItemProgress> findAllByUserId(Long userId);

    List<UserJlptItemProgress> findAllByUserIdAndItemType(Long userId, JlptSkillType itemType);

    Optional<UserJlptItemProgress> findByUserIdAndItemTypeAndItemId(
            Long userId,
            JlptSkillType itemType,
            Long itemId
    );
}

