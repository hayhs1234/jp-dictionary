package com.jpdictionary.dictionary.service.deinflect;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class JapaneseDeinflectorTest {

    private JapaneseDeinflector deinflector;

    @BeforeEach
    void setUp() {
        deinflector = new JapaneseDeinflector();
    }

    @Test
    @DisplayName("Deinflects ichidan verbs past and te-form")
    void testDeinflectIchidan() {
        List<String> rootsPast = deinflector.deinflect("食べた");
        assertTrue(rootsPast.contains("食べる"));

        List<String> rootsTe = deinflector.deinflect("食べて");
        assertTrue(rootsTe.contains("食べる"));

        List<String> rootsNeg = deinflector.deinflect("食べない");
        assertTrue(rootsNeg.contains("食べる"));

        List<String> rootsPolite = deinflector.deinflect("食べます");
        assertTrue(rootsPolite.contains("食べる"));
    }

    @Test
    @DisplayName("Deinflects godan verbs past, te-form, and polite")
    void testDeinflectGodan() {
        // iku
        List<String> rootsIku = deinflector.deinflect("行った");
        assertTrue(rootsIku.contains("行く"));

        List<String> rootsIkanai = deinflector.deinflect("行かない");
        assertTrue(rootsIkanai.contains("行く"));

        // nomu
        List<String> rootsNomu = deinflector.deinflect("飲んだ");
        assertTrue(rootsNomu.contains("飲む"));

        List<String> rootsNonde = deinflector.deinflect("飲んで");
        assertTrue(rootsNonde.contains("飲む"));

        // hanasu
        List<String> rootsHanasu = deinflector.deinflect("話しました");
        assertTrue(rootsHanasu.contains("話す"));
    }

    @Test
    @DisplayName("Deinflects irregular verbs kuru and suru")
    void testDeinflectIrregular() {
        List<String> rootsKuru = deinflector.deinflect("来た");
        assertTrue(rootsKuru.contains("来る"));

        List<String> rootsKite = deinflector.deinflect("きて");
        assertTrue(rootsKite.contains("くる"));

        List<String> rootsSuru = deinflector.deinflect("勉強した");
        assertTrue(rootsSuru.contains("勉強する"));
    }

    @Test
    @DisplayName("Deinflects i-adjectives and na-adjectives")
    void testDeinflectAdjectives() {
        List<String> rootsAdjI = deinflector.deinflect("新しかった");
        assertTrue(rootsAdjI.contains("新しい"));

        List<String> rootsAdjINeg = deinflector.deinflect("新しくない");
        assertTrue(rootsAdjINeg.contains("新しい"));

        List<String> rootsAdjNa = deinflector.deinflect("親切な");
        assertTrue(rootsAdjNa.contains("親切"));

        List<String> rootsAdjNaNi = deinflector.deinflect("便利に");
        assertTrue(rootsAdjNaNi.contains("便利"));
    }

    @Test
    @DisplayName("Deinflects progressive, contracted, and auxiliary te-forms")
    void testDeinflectProgressiveAndTeAuxiliaries() {
        assertTrue(deinflector.deinflect("食べている").contains("食べる"));
        assertTrue(deinflector.deinflect("食べていた").contains("食べる"));
        assertTrue(deinflector.deinflect("食べてる").contains("食べる"));
        assertTrue(deinflector.deinflect("食べてた").contains("食べる"));
        assertTrue(deinflector.deinflect("食べています").contains("食べる"));
        assertTrue(deinflector.deinflect("飲んでる").contains("飲む"));
        assertTrue(deinflector.deinflect("飲んでいます").contains("飲む"));

        assertTrue(deinflector.deinflect("食べちゃう").contains("食べる"));
        assertTrue(deinflector.deinflect("食べちゃった").contains("食べる"));
        assertTrue(deinflector.deinflect("飲んじゃう").contains("飲む"));
        assertTrue(deinflector.deinflect("飲んじゃった").contains("飲む"));

        assertTrue(deinflector.deinflect("食べてみる").contains("食べる"));
        assertTrue(deinflector.deinflect("食べてみた").contains("食べる"));
        assertTrue(deinflector.deinflect("食べておく").contains("食べる"));
        assertTrue(deinflector.deinflect("書いといた").contains("書く"));
        assertTrue(deinflector.deinflect("書いてある").contains("書く"));
    }

    @Test
    @DisplayName("Deinflects Godan and Ichidan potential, passive, and causative forms")
    void testDeinflectPotentialPassiveCausative() {
        assertTrue(deinflector.deinflect("読める").contains("読む"));
        assertTrue(deinflector.deinflect("書ける").contains("書く"));
        assertTrue(deinflector.deinflect("話せる").contains("話す"));
        assertTrue(deinflector.deinflect("買える").contains("買う"));

        assertTrue(deinflector.deinflect("書かれる").contains("書く"));
        assertTrue(deinflector.deinflect("待たれる").contains("待つ"));
        assertTrue(deinflector.deinflect("買われる").contains("買う"));

        assertTrue(deinflector.deinflect("読ませる").contains("読む"));
        assertTrue(deinflector.deinflect("書かせる").contains("書く"));
        assertTrue(deinflector.deinflect("買わせる").contains("買う"));

        assertTrue(deinflector.deinflect("飲まされる").contains("飲む"));
        assertTrue(deinflector.deinflect("書かされる").contains("書く"));

        assertTrue(deinflector.deinflect("食べられる").contains("食べる"));
        assertTrue(deinflector.deinflect("食べれる").contains("食べる"));
        assertTrue(deinflector.deinflect("食べさせる").contains("食べる"));
    }

    @Test
    @DisplayName("Deinflects conditional, volitional, and imperative forms")
    void testDeinflectConditionalVolitionalImperative() {
        assertTrue(deinflector.deinflect("食べたら").contains("食べる"));
        assertTrue(deinflector.deinflect("飲んだら").contains("飲む"));
        assertTrue(deinflector.deinflect("高かったら").contains("高い"));
        assertTrue(deinflector.deinflect("飲めば").contains("飲む"));
        assertTrue(deinflector.deinflect("高ければ").contains("高い"));

        assertTrue(deinflector.deinflect("飲もう").contains("飲む"));
        assertTrue(deinflector.deinflect("行こう").contains("行く"));
        assertTrue(deinflector.deinflect("買おう").contains("買う"));

        assertTrue(deinflector.deinflect("飲め").contains("飲む"));
        assertTrue(deinflector.deinflect("食べろ").contains("食べる"));
        assertTrue(deinflector.deinflect("しろ").contains("する"));
        assertTrue(deinflector.deinflect("こい").contains("くる"));
        assertTrue(deinflector.deinflect("来い").contains("来る"));
    }

    @Test
    @DisplayName("Deinflects multi-step conjugated chains via BFS")
    void testDeinflectMultiStepChains() {
        assertTrue(deinflector.deinflect("食べさせられた").contains("食べる"));
        assertTrue(deinflector.deinflect("食べさせられなかった").contains("食べる"));
        assertTrue(deinflector.deinflect("飲みたくなかった").contains("飲む"));
        assertTrue(deinflector.deinflect("話せなかった").contains("話す"));
        assertTrue(deinflector.deinflect("読めませんでした").contains("読む"));
        assertTrue(deinflector.deinflect("書かれなかった").contains("書く"));
        assertTrue(deinflector.deinflect("勉強できなかった").contains("勉強する"));
        assertTrue(deinflector.deinflect("勉強していました").contains("勉強する"));
        assertTrue(deinflector.deinflect("来られなかった").contains("来る"));
        assertTrue(deinflector.deinflect("こられませんでした").contains("くる"));
    }

    @Test
    @DisplayName("Deinflects Katakana inputs and preserves Katakana loanword stems")
    void testDeinflectKatakanaAndLoanwords() {
        assertTrue(deinflector.deinflect("タベマシタ").contains("たべる"));
        assertTrue(deinflector.deinflect("ノンダ").contains("のむ"));
        assertTrue(deinflector.deinflect("サボった").contains("サボる"));
        assertTrue(deinflector.deinflect("ググってる").contains("ググる"));
        assertTrue(deinflector.deinflect("コピーした").contains("コピーする"));
    }

    @Test
    @DisplayName("Handles short inputs and avoids duplicates or self-inclusion")
    void testDeinflectGuards() {
        assertTrue(deinflector.deinflect(null).isEmpty());
        assertTrue(deinflector.deinflect("").isEmpty());
        assertTrue(deinflector.deinflect("あ").isEmpty());

        List<String> results = deinflector.deinflect("食べた");
        assertFalse(results.contains("食べた"));
        assertTrue(results.size() == results.stream().distinct().count());
    }
}

