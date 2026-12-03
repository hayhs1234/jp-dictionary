package com.jpdictionary.jlpt.service;

import com.jpdictionary.jlpt.dto.JlptItemProgressDto;
import com.jpdictionary.jlpt.dto.JlptLevelDetailDto;
import com.jpdictionary.jlpt.dto.JlptLevelOverviewDto;
import com.jpdictionary.jlpt.dto.JlptQuizResultDto;
import com.jpdictionary.jlpt.dto.JlptTopicDetailDto;
import com.jpdictionary.jlpt.dto.JlptTopicQuizDto;
import com.jpdictionary.jlpt.dto.SaveTopicToFlashcardRequest;
import com.jpdictionary.jlpt.dto.SaveTopicToFlashcardResponse;
import com.jpdictionary.jlpt.dto.SubmitJlptQuizRequest;
import com.jpdictionary.jlpt.dto.UpdateItemProgressRequest;

import java.util.List;

public interface JlptRoadmapService {

    List<JlptLevelOverviewDto> getRoadmapOverview(String userIdentifier);

    JlptLevelDetailDto getLevelDetail(String levelCode, String userIdentifier);

    JlptTopicDetailDto getTopicDetail(Long topicId, String userIdentifier);

    JlptTopicQuizDto getTopicQuiz(Long topicId);

    JlptQuizResultDto submitTopicQuiz(Long topicId, SubmitJlptQuizRequest request, String userIdentifier);

    JlptItemProgressDto updateItemProgress(String userIdentifier, UpdateItemProgressRequest request);

    SaveTopicToFlashcardResponse saveTopicToFlashcardDeck(
            String userIdentifier,
            Long topicId,
            SaveTopicToFlashcardRequest request
    );
}

