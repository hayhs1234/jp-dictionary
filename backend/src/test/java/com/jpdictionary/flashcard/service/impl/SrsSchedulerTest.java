package com.jpdictionary.flashcard.service.impl;

import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.enums.ReviewRating;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;

class SrsSchedulerTest {

    private static final LocalDateTime NOW = LocalDateTime.of(2026, 12, 8, 9, 30, 0);

    @Test
    void newCardSchedulesExpectedIntervalsForAllRatings() {
        Flashcard newCard = card(0, 0, "2.50");

        SrsScheduler.ScheduleOutcome again = SrsScheduler.calculateNextSchedule(newCard, ReviewRating.AGAIN, NOW);
        assertEquals(0, again.previousIntervalDays());
        assertEquals(0, again.nextIntervalDays());
        assertEquals(0, again.nextRepetitions());
        assertEquals(new BigDecimal("2.30"), again.nextEaseFactor());
        assertEquals(NOW, again.nextReviewAt());

        SrsScheduler.ScheduleOutcome hard = SrsScheduler.calculateNextSchedule(newCard, ReviewRating.HARD, NOW);
        assertEquals(1, hard.nextIntervalDays());
        assertEquals(1, hard.nextRepetitions());
        assertEquals(new BigDecimal("2.35"), hard.nextEaseFactor());
        assertEquals(NOW.plusDays(1), hard.nextReviewAt());

        SrsScheduler.ScheduleOutcome good = SrsScheduler.calculateNextSchedule(newCard, ReviewRating.GOOD, NOW);
        assertEquals(1, good.nextIntervalDays());
        assertEquals(1, good.nextRepetitions());
        assertEquals(new BigDecimal("2.50"), good.nextEaseFactor());
        assertEquals(NOW.plusDays(1), good.nextReviewAt());

        SrsScheduler.ScheduleOutcome easy = SrsScheduler.calculateNextSchedule(newCard, ReviewRating.EASY, NOW);
        assertEquals(4, easy.nextIntervalDays());
        assertEquals(1, easy.nextRepetitions());
        assertEquals(new BigDecimal("2.65"), easy.nextEaseFactor());
        assertEquals(NOW.plusDays(4), easy.nextReviewAt());
    }

    @Test
    void secondAndSubsequentRepetitionsGrowByEaseFactor() {
        Flashcard afterFirstReview = card(1, 1, "2.50");
        SrsScheduler.ScheduleOutcome secondGood =
                SrsScheduler.calculateNextSchedule(afterFirstReview, ReviewRating.GOOD, NOW);
        assertEquals(6, secondGood.nextIntervalDays());
        assertEquals(2, secondGood.nextRepetitions());
        assertEquals(NOW.plusDays(6), secondGood.nextReviewAt());

        Flashcard matureCard = card(6, 2, "2.50");
        SrsScheduler.ScheduleOutcome thirdGood =
                SrsScheduler.calculateNextSchedule(matureCard, ReviewRating.GOOD, NOW);
        assertEquals(15, thirdGood.nextIntervalDays());
        assertEquals(3, thirdGood.nextRepetitions());
        assertEquals(NOW.plusDays(15), thirdGood.nextReviewAt());

        SrsScheduler.ScheduleOutcome thirdEasy =
                SrsScheduler.calculateNextSchedule(matureCard, ReviewRating.EASY, NOW);
        assertEquals(20, thirdEasy.nextIntervalDays());
        assertEquals(3, thirdEasy.nextRepetitions());
        assertEquals(new BigDecimal("2.65"), thirdEasy.nextEaseFactor());
    }

    @Test
    void easeFactorNeverDropsBelowMinimumFloorAndAgainResetsProgress() {
        Flashcard lowEaseCard = card(10, 4, "1.35");

        SrsScheduler.ScheduleOutcome outcome =
                SrsScheduler.calculateNextSchedule(lowEaseCard, ReviewRating.AGAIN, NOW);
        assertEquals(10, outcome.previousIntervalDays());
        assertEquals(0, outcome.nextIntervalDays());
        assertEquals(0, outcome.nextRepetitions());
        assertEquals(new BigDecimal("1.30"), outcome.nextEaseFactor());
        assertEquals(NOW, outcome.nextReviewAt());
    }

    @Test
    void previewIntervalLabelsFormatsVietnameseHumanReadableDurations() {
        Flashcard newCard = card(0, 0, "2.50");
        Map<ReviewRating, String> previews = SrsScheduler.previewIntervalLabels(newCard, NOW);

        assertEquals("Trong phiên", previews.get(ReviewRating.AGAIN));
        assertEquals("1 ngày", previews.get(ReviewRating.HARD));
        assertEquals("1 ngày", previews.get(ReviewRating.GOOD));
        assertEquals("4 ngày", previews.get(ReviewRating.EASY));

        Flashcard longCard = card(25, 4, "2.50");
        Map<ReviewRating, String> longPreviews = SrsScheduler.previewIntervalLabels(longCard, NOW);
        assertEquals("1 tháng", longPreviews.get(ReviewRating.HARD));
        assertEquals("2 tháng", longPreviews.get(ReviewRating.GOOD));
        assertEquals("3 tháng", longPreviews.get(ReviewRating.EASY));
    }

    private Flashcard card(int intervalDays, int repetitions, String easeFactor) {
        return Flashcard.builder()
                .intervalDays(intervalDays)
                .repetitions(repetitions)
                .easeFactor(new BigDecimal(easeFactor))
                .build();
    }
}

