package com.jpdictionary.flashcard.service.impl;

import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.enums.ReviewRating;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.EnumMap;
import java.util.Map;

public final class SrsScheduler {

    public static final BigDecimal DEFAULT_EASE_FACTOR = new BigDecimal("2.50");
    public static final BigDecimal MIN_EASE_FACTOR = new BigDecimal("1.30");
    private static final BigDecimal AGAIN_EASE_DELTA = new BigDecimal("-0.20");
    private static final BigDecimal HARD_EASE_DELTA = new BigDecimal("-0.15");
    private static final BigDecimal EASY_EASE_DELTA = new BigDecimal("0.15");
    private static final int MAX_INTERVAL_DAYS = 3650;

    private SrsScheduler() {
    }

    public static ScheduleOutcome calculateNextSchedule(
            Flashcard card,
            ReviewRating rating,
            LocalDateTime reviewedAt
    ) {
        int prevInterval = card.getIntervalDays() != null ? Math.max(0, card.getIntervalDays()) : 0;
        int prevReps = card.getRepetitions() != null ? Math.max(0, card.getRepetitions()) : 0;
        BigDecimal prevEase = normalizeEase(card.getEaseFactor());

        return switch (rating) {
            case AGAIN -> scheduleAgain(prevInterval, prevEase, reviewedAt);
            case HARD -> scheduleHard(prevInterval, prevReps, prevEase, reviewedAt);
            case GOOD -> scheduleGood(prevInterval, prevReps, prevEase, reviewedAt);
            case EASY -> scheduleEasy(prevInterval, prevReps, prevEase, reviewedAt);
        };
    }

    public static void applySchedule(Flashcard card, ScheduleOutcome outcome) {
        card.setIntervalDays(outcome.nextIntervalDays());
        card.setRepetitions(outcome.nextRepetitions());
        card.setEaseFactor(outcome.nextEaseFactor());
        card.setNextReviewAt(outcome.nextReviewAt());
    }

    public static Map<ReviewRating, String> previewIntervalLabels(Flashcard card, LocalDateTime now) {
        Map<ReviewRating, String> labels = new EnumMap<>(ReviewRating.class);
        for (ReviewRating rating : ReviewRating.values()) {
            ScheduleOutcome outcome = calculateNextSchedule(card, rating, now);
            labels.put(rating, formatIntervalLabel(outcome.nextIntervalDays()));
        }
        return labels;
    }

    static String formatIntervalLabel(int days) {
        if (days <= 0) {
            return "Trong phiên";
        }
        if (days < 30) {
            return days + " ngày";
        }
        if (days < 365) {
            long months = Math.max(1L, Math.round(days / 30.0));
            return months + " tháng";
        }
        long years = Math.max(1L, Math.round(days / 365.0));
        return years + " năm";
    }

    private static ScheduleOutcome scheduleAgain(
            int prevInterval,
            BigDecimal prevEase,
            LocalDateTime reviewedAt
    ) {
        return new ScheduleOutcome(
                prevInterval,
                0,
                0,
                clampEase(prevEase.add(AGAIN_EASE_DELTA)),
                reviewedAt
        );
    }

    private static ScheduleOutcome scheduleHard(
            int prevInterval,
            int prevReps,
            BigDecimal prevEase,
            LocalDateTime reviewedAt
    ) {
        int nextInterval = prevReps == 0
                ? 1
                : clampInterval(Math.max(prevInterval + 1, Math.round(prevInterval * 1.2)));
        return new ScheduleOutcome(
                prevInterval,
                nextInterval,
                prevReps + 1,
                clampEase(prevEase.add(HARD_EASE_DELTA)),
                reviewedAt.plusDays(nextInterval)
        );
    }

    private static ScheduleOutcome scheduleGood(
            int prevInterval,
            int prevReps,
            BigDecimal prevEase,
            LocalDateTime reviewedAt
    ) {
        int nextInterval;
        if (prevReps == 0) {
            nextInterval = 1;
        } else if (prevReps == 1) {
            nextInterval = 6;
        } else {
            nextInterval = clampInterval(Math.max(prevInterval + 1, Math.round(prevInterval * prevEase.doubleValue())));
        }
        return new ScheduleOutcome(
                prevInterval,
                nextInterval,
                prevReps + 1,
                prevEase,
                reviewedAt.plusDays(nextInterval)
        );
    }

    private static ScheduleOutcome scheduleEasy(
            int prevInterval,
            int prevReps,
            BigDecimal prevEase,
            LocalDateTime reviewedAt
    ) {
        int nextInterval;
        if (prevReps == 0) {
            nextInterval = 4;
        } else if (prevReps == 1) {
            nextInterval = 8;
        } else {
            nextInterval = clampInterval(
                    Math.max(prevInterval + 2, Math.round(prevInterval * prevEase.doubleValue() * 1.3))
            );
        }
        return new ScheduleOutcome(
                prevInterval,
                nextInterval,
                prevReps + 1,
                clampEase(prevEase.add(EASY_EASE_DELTA)),
                reviewedAt.plusDays(nextInterval)
        );
    }

    private static BigDecimal normalizeEase(BigDecimal easeFactor) {
        if (easeFactor == null) {
            return DEFAULT_EASE_FACTOR;
        }
        return clampEase(easeFactor);
    }

    private static BigDecimal clampEase(BigDecimal ease) {
        BigDecimal scaled = ease.setScale(2, RoundingMode.HALF_UP);
        return scaled.compareTo(MIN_EASE_FACTOR) < 0 ? MIN_EASE_FACTOR : scaled;
    }

    private static int clampInterval(long days) {
        if (days <= 1L) {
            return 1;
        }
        return (int) Math.min(MAX_INTERVAL_DAYS, days);
    }

    public record ScheduleOutcome(
            int previousIntervalDays,
            int nextIntervalDays,
            int nextRepetitions,
            BigDecimal nextEaseFactor,
            LocalDateTime nextReviewAt
    ) {
    }
}

