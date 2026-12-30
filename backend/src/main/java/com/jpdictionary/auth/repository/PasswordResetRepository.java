package com.jpdictionary.auth.repository;

import com.jpdictionary.auth.entity.PasswordReset;
import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDateTime;
import java.util.Optional;

public interface PasswordResetRepository extends JpaRepository<PasswordReset, Long> {

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("SELECT p FROM PasswordReset p WHERE p.email = :email")
    Optional<PasswordReset> findByEmailForUpdate(@Param("email") String email);

    @Modifying
    @Query("DELETE FROM PasswordReset p WHERE p.userId = :userId")
    void deleteByUserId(@Param("userId") Long userId);

    @Modifying
    @Query("DELETE FROM PasswordReset p WHERE p.expiresAt < :cutoff "
            + "AND (p.resetTokenExpiresAt IS NULL OR p.resetTokenExpiresAt < :cutoff)")
    void deleteExpired(@Param("cutoff") LocalDateTime cutoff);
}

