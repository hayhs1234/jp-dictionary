package com.jpdictionary.dictionary.service.deinflect;

import com.jpdictionary.dictionary.service.util.JapaneseKanaNormalizer;
import org.springframework.stereotype.Component;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Japanese morphological de-inflector using bounded breadth-first search (BFS)
 * with grammatical state bitmasks to resolve multi-layer verb/adjective inflections
 * back to their dictionary forms (辞書形).
 */
@Component
public class JapaneseDeinflector {

    private static final int ST_GODAN = 1;
    private static final int ST_ICHIDAN = 1 << 1;
    private static final int ST_I_ADJ = 1 << 2;
    private static final int ST_NA_ADJ = 1 << 3;
    private static final int ST_SURU = 1 << 4;
    private static final int ST_KURU = 1 << 5;
    private static final int ST_TE = 1 << 6;
    private static final int ST_TA = 1 << 7;
    private static final int ST_MASU_STEM = 1 << 8;

    private static final int ST_VERB = ST_GODAN | ST_ICHIDAN | ST_SURU | ST_KURU;
    private static final int ST_DICTIONARY_FINAL = ST_VERB | ST_I_ADJ | ST_NA_ADJ;
    private static final int ST_ALL_INITIAL = ST_DICTIONARY_FINAL;

    private static final int MAX_DEPTH = 4;
    private static final int MAX_VISITED = 64;

    private record Node(String term, int mask, int depth) {
    }

    private record DeinflectRule(
            String suffix,
            String replacement,
            int minStemLength,
            int requiredMask,
            int nextMask
    ) {
    }

    private static final Map<String, String> KURU_KANJI_FORMS = Map.ofEntries(
            Map.entry("来ない", "来る"), Map.entry("来ます", "来る"),
            Map.entry("来ました", "来る"), Map.entry("来ません", "来る"),
            Map.entry("来ませんでした", "来る"), Map.entry("来た", "来る"),
            Map.entry("来て", "来る"), Map.entry("来れば", "来る"),
            Map.entry("来られる", "来る"), Map.entry("来させる", "来る"),
            Map.entry("来よう", "来る"), Map.entry("来い", "来る")
    );

    private static final Map<String, String> KURU_KANA_FORMS = Map.ofEntries(
            Map.entry("こない", "くる"), Map.entry("きます", "くる"),
            Map.entry("きました", "くる"), Map.entry("きません", "くる"),
            Map.entry("きませんでした", "くる"), Map.entry("きた", "くる"),
            Map.entry("きて", "くる"), Map.entry("くれば", "くる"),
            Map.entry("こられる", "くる"), Map.entry("こさせる", "くる"),
            Map.entry("こよう", "くる"), Map.entry("こい", "くる")
    );

    private static final List<DeinflectRule> RULES = List.of(
            // Polite & desiderative stems -> MASU_STEM
            new DeinflectRule("ませんでした", "", 1, ST_VERB, ST_MASU_STEM),
            new DeinflectRule("ました", "", 1, ST_VERB, ST_MASU_STEM),
            new DeinflectRule("ません", "", 1, ST_VERB, ST_MASU_STEM),
            new DeinflectRule("ます", "", 1, ST_VERB, ST_MASU_STEM),
            new DeinflectRule("たい", "", 1, ST_I_ADJ, ST_MASU_STEM),
            new DeinflectRule("", "る", 1, ST_MASU_STEM, ST_ICHIDAN),

            // Progressive, contracted & auxiliary te-forms -> ST_TE
            new DeinflectRule("ていませんでした", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ていました", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ていません", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ていなかった", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ていない", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ています", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ている", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ていた", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("てます", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("てました", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("てない", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("てなかった", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("てる", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("てた", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ちゃいました", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ちゃいます", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ちゃわない", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ちゃった", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ちゃう", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("てみる", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ておく", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("てある", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("てくる", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("ていく", "て", 1, ST_VERB, ST_TE),
            new DeinflectRule("とく", "て", 1, ST_GODAN, ST_TE),

            new DeinflectRule("でいませんでした", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でいました", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でいません", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でいなかった", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でいない", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でいます", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でいる", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でいた", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でます", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でました", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でる", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でた", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("じゃいました", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("じゃいます", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("じゃった", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("じゃう", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でみる", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でおく", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("である", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でくる", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("でいく", "で", 1, ST_VERB, ST_TE),
            new DeinflectRule("どく", "で", 1, ST_GODAN, ST_TE),

            // Conditional -> ST_TA / adjectives
            new DeinflectRule("たら", "た", 1, ST_VERB | ST_I_ADJ | ST_NA_ADJ, ST_TA),
            new DeinflectRule("だら", "だ", 1, ST_VERB | ST_NA_ADJ, ST_TA),

            // Ichidan verb rules
            new DeinflectRule("なかった", "る", 1, ST_ICHIDAN, ST_ICHIDAN),
            new DeinflectRule("ない", "る", 1, ST_ICHIDAN, ST_ICHIDAN),
            new DeinflectRule("た", "る", 1, ST_ICHIDAN | ST_TA, ST_ICHIDAN),
            new DeinflectRule("て", "る", 1, ST_ICHIDAN | ST_TE, ST_ICHIDAN),
            new DeinflectRule("れば", "る", 1, ST_ICHIDAN, ST_ICHIDAN),
            new DeinflectRule("よう", "る", 1, ST_ICHIDAN, ST_ICHIDAN),
            new DeinflectRule("られる", "る", 1, ST_ICHIDAN, ST_ICHIDAN),
            new DeinflectRule("させる", "る", 1, ST_ICHIDAN, ST_ICHIDAN),
            new DeinflectRule("れる", "る", 1, ST_ICHIDAN, ST_ICHIDAN),
            new DeinflectRule("ろ", "る", 1, ST_ICHIDAN, ST_ICHIDAN),
            new DeinflectRule("よ", "る", 1, ST_ICHIDAN, ST_ICHIDAN),

            // Suru irregular rules
            new DeinflectRule("しませんでした", "する", 0, ST_SURU, ST_SURU),
            new DeinflectRule("しました", "する", 0, ST_SURU, ST_SURU),
            new DeinflectRule("しません", "する", 0, ST_SURU, ST_SURU),
            new DeinflectRule("させる", "する", 0, ST_SURU, ST_SURU),
            new DeinflectRule("される", "する", 0, ST_SURU, ST_SURU),
            new DeinflectRule("できる", "する", 0, ST_SURU | ST_ICHIDAN, ST_SURU),
            new DeinflectRule("しない", "する", 0, ST_SURU, ST_SURU),
            new DeinflectRule("します", "する", 0, ST_SURU, ST_SURU),
            new DeinflectRule("すれば", "する", 0, ST_SURU, ST_SURU),
            new DeinflectRule("しよう", "する", 0, ST_SURU, ST_SURU),
            new DeinflectRule("した", "する", 0, ST_SURU | ST_TA, ST_SURU),
            new DeinflectRule("して", "する", 0, ST_SURU | ST_TE, ST_SURU),
            new DeinflectRule("しろ", "する", 0, ST_SURU, ST_SURU),
            new DeinflectRule("せよ", "する", 0, ST_SURU, ST_SURU),

            // I-adjective rules (also folds -なかった back to -ない for multi-step verbs)
            new DeinflectRule("くなかった", "い", 1, ST_I_ADJ, ST_I_ADJ),
            new DeinflectRule("かった", "い", 1, ST_I_ADJ | ST_TA, ST_I_ADJ),
            new DeinflectRule("くない", "い", 1, ST_I_ADJ, ST_I_ADJ),
            new DeinflectRule("ければ", "い", 1, ST_I_ADJ, ST_I_ADJ),
            new DeinflectRule("くて", "い", 1, ST_I_ADJ, ST_I_ADJ),
            new DeinflectRule("く", "い", 1, ST_I_ADJ, ST_I_ADJ),
            new DeinflectRule("なかった", "ない", 1, ST_I_ADJ | ST_TA, ST_I_ADJ | ST_VERB),

            // Na-adjective rules
            new DeinflectRule("ではない", "", 1, ST_NA_ADJ, ST_NA_ADJ),
            new DeinflectRule("じゃない", "", 1, ST_NA_ADJ, ST_NA_ADJ),
            new DeinflectRule("だった", "", 1, ST_NA_ADJ | ST_TA, ST_NA_ADJ),
            new DeinflectRule("な", "", 1, ST_NA_ADJ, ST_NA_ADJ),
            new DeinflectRule("に", "", 1, ST_NA_ADJ, ST_NA_ADJ),
            new DeinflectRule("だ", "", 1, ST_NA_ADJ, ST_NA_ADJ)
    );

    private static final Map<Character, String> NEGATIVE_A_LINE_MAP = Map.of(
            'わ', "う", 'か', "く", 'が', "ぐ", 'さ', "す", 'た', "つ",
            'な', "ぬ", 'ば', "ぶ", 'ま', "む", 'ら', "る"
    );

    private static final Map<Character, String> POLITE_I_LINE_MAP = Map.of(
            'い', "う", 'き', "く", 'ぎ', "ぐ", 'し', "す", 'ち', "つ",
            'に', "ぬ", 'び', "ぶ", 'み', "む", 'り', "る"
    );

    private static final Map<Character, String> E_LINE_MAP = Map.of(
            'え', "う", 'け', "く", 'げ', "ぐ", 'せ', "す", 'て', "つ",
            'ね', "ぬ", 'べ', "ぶ", 'め', "む", 'れ', "る"
    );

    private static final Map<Character, String> O_LINE_MAP = Map.of(
            'お', "う", 'こ', "く", 'ご', "ぐ", 'そ', "す", 'と', "つ",
            'の', "ぬ", 'ぼ', "ぶ", 'も', "む", 'ろ', "る"
    );

    public List<String> deinflect(String term) {
        if (term == null || term.trim().length() < 2) {
            return List.of();
        }

        String word = term.trim();
        Deque<Node> queue = new ArrayDeque<>();
        Map<String, Integer> seenMasks = new HashMap<>();
        Set<String> candidates = new LinkedHashSet<>();

        enqueueInitial(queue, seenMasks, word);

        while (!queue.isEmpty() && seenMasks.size() < MAX_VISITED) {
            Node current = queue.poll();
            if (current.depth() >= MAX_DEPTH) {
                continue;
            }
            expandNode(current, queue, seenMasks, candidates);
        }

        candidates.remove(word);
        return new ArrayList<>(candidates);
    }

    private void enqueueInitial(Deque<Node> queue, Map<String, Integer> seenMasks, String word) {
        enqueue(queue, seenMasks, null, word, ST_ALL_INITIAL, 0);
        if (JapaneseKanaNormalizer.containsKatakana(word)) {
            String hira = JapaneseKanaNormalizer.toHiragana(word);
            if (!hira.equals(word)) {
                enqueue(queue, seenMasks, null, hira, ST_ALL_INITIAL, 0);
            }
        }
    }

    private void enqueue(
            Deque<Node> queue,
            Map<String, Integer> seenMasks,
            Set<String> candidates,
            String term,
            int nextMask,
            int nextDepth
    ) {
        if (term == null || term.isEmpty() || nextMask == 0) {
            return;
        }
        if (candidates != null && (nextMask & ST_DICTIONARY_FINAL) != 0) {
            candidates.add(term);
        }
        int prevMask = seenMasks.getOrDefault(term, 0);
        if ((prevMask & nextMask) == nextMask || seenMasks.size() >= MAX_VISITED) {
            return;
        }
        seenMasks.put(term, prevMask | nextMask);
        queue.add(new Node(term, nextMask, nextDepth));
    }

    private void expandNode(
            Node node,
            Deque<Node> queue,
            Map<String, Integer> seenMasks,
            Set<String> candidates
    ) {
        int nextDepth = node.depth() + 1;
        expandKuru(node, nextDepth, queue, seenMasks, candidates);
        expandRuleTable(node, nextDepth, queue, seenMasks, candidates);
        expandGodan(node, nextDepth, queue, seenMasks, candidates);
    }

    private void expandKuru(
            Node node,
            int nextDepth,
            Deque<Node> queue,
            Map<String, Integer> seenMasks,
            Set<String> candidates
    ) {
        if ((node.mask() & (ST_KURU | ST_TE | ST_TA | ST_ICHIDAN | ST_I_ADJ)) == 0) {
            return;
        }
        String kanjiTarget = KURU_KANJI_FORMS.get(node.term());
        if (kanjiTarget != null) {
            enqueue(queue, seenMasks, candidates, kanjiTarget, ST_KURU, nextDepth);
        }
        String kanaTarget = KURU_KANA_FORMS.get(node.term());
        if (kanaTarget != null) {
            enqueue(queue, seenMasks, candidates, kanaTarget, ST_KURU, nextDepth);
        }
    }

    private void expandRuleTable(
            Node node,
            int nextDepth,
            Deque<Node> queue,
            Map<String, Integer> seenMasks,
            Set<String> candidates
    ) {
        String term = node.term();
        for (DeinflectRule rule : RULES) {
            if ((node.mask() & rule.requiredMask()) == 0) {
                continue;
            }
            if (term.endsWith(rule.suffix())
                    && term.length() - rule.suffix().length() >= rule.minStemLength()) {
                String stem = term.substring(0, term.length() - rule.suffix().length());
                enqueue(queue, seenMasks, candidates, stem + rule.replacement(), rule.nextMask(), nextDepth);
            }
        }
    }

    private void expandGodan(
            Node node,
            int nextDepth,
            Deque<Node> queue,
            Map<String, Integer> seenMasks,
            Set<String> candidates
    ) {
        if ((node.mask() & (ST_GODAN | ST_TE | ST_TA)) != 0) {
            handleGodanTeAndPast(node, nextDepth, queue, seenMasks, candidates);
        }
        if ((node.mask() & ST_GODAN) != 0) {
            applyMappedSuffix(node, "ない", NEGATIVE_A_LINE_MAP, ST_GODAN, nextDepth, queue, seenMasks, candidates);
            applyMappedSuffix(node, "ば", E_LINE_MAP, ST_GODAN, nextDepth, queue, seenMasks, candidates);
            applyMappedSuffix(node, "う", O_LINE_MAP, ST_GODAN, nextDepth, queue, seenMasks, candidates);
        }
        if ((node.mask() & ST_ICHIDAN) != 0) {
            applyMappedSuffix(node, "れる", NEGATIVE_A_LINE_MAP, ST_GODAN, nextDepth, queue, seenMasks, candidates);
            applyMappedSuffix(node, "せる", NEGATIVE_A_LINE_MAP, ST_GODAN, nextDepth, queue, seenMasks, candidates);
            applyMappedSuffix(node, "される", NEGATIVE_A_LINE_MAP, ST_GODAN, nextDepth, queue, seenMasks, candidates);
            applyMappedSuffix(node, "る", E_LINE_MAP, ST_GODAN, nextDepth, queue, seenMasks, candidates);
        }
        if (node.depth() == 0) {
            applyMappedSuffix(node, "", E_LINE_MAP, ST_GODAN, nextDepth, queue, seenMasks, candidates);
        }
        if ((node.mask() & ST_MASU_STEM) != 0) {
            applyMappedSuffix(node, "", POLITE_I_LINE_MAP, ST_GODAN, nextDepth, queue, seenMasks, candidates);
        }
    }

    private void applyMappedSuffix(
            Node node,
            String suffix,
            Map<Character, String> lineMap,
            int nextMask,
            int nextDepth,
            Deque<Node> queue,
            Map<String, Integer> seenMasks,
            Set<String> candidates
    ) {
        String term = node.term();
        if (!term.endsWith(suffix) || term.length() <= suffix.length()) {
            return;
        }
        int stemEnd = term.length() - suffix.length();
        if (stemEnd < 2 && suffix.isEmpty()) {
            return;
        }
        char lineChar = term.charAt(stemEnd - 1);
        String replacement = lineMap.get(lineChar);
        if (replacement != null) {
            String base = term.substring(0, stemEnd - 1) + replacement;
            enqueue(queue, seenMasks, candidates, base, nextMask, nextDepth);
        }
    }

    private void handleGodanTeAndPast(
            Node node,
            int nextDepth,
            Deque<Node> queue,
            Map<String, Integer> seenMasks,
            Set<String> candidates
    ) {
        String word = node.term();
        if (word.length() < 3) {
            return;
        }
        String suffix = word.substring(word.length() - 2);
        String stem = word.substring(0, word.length() - 2);

        switch (suffix) {
            case "って", "った" -> handleTteStem(stem, nextDepth, queue, seenMasks, candidates);
            case "いて", "いた" -> enqueue(queue, seenMasks, candidates, stem + "く", ST_GODAN, nextDepth);
            case "いで", "いだ" -> enqueue(queue, seenMasks, candidates, stem + "ぐ", ST_GODAN, nextDepth);
            case "して", "した" -> enqueue(queue, seenMasks, candidates, stem + "す", ST_GODAN, nextDepth);
            case "んで", "んだ" -> {
                enqueue(queue, seenMasks, candidates, stem + "む", ST_GODAN, nextDepth);
                enqueue(queue, seenMasks, candidates, stem + "ぶ", ST_GODAN, nextDepth);
                enqueue(queue, seenMasks, candidates, stem + "ぬ", ST_GODAN, nextDepth);
            }
            default -> { }
        }
    }

    private void handleTteStem(
            String stem,
            int nextDepth,
            Deque<Node> queue,
            Map<String, Integer> seenMasks,
            Set<String> candidates
    ) {
        enqueue(queue, seenMasks, candidates, stem + "う", ST_GODAN, nextDepth);
        enqueue(queue, seenMasks, candidates, stem + "つ", ST_GODAN, nextDepth);
        enqueue(queue, seenMasks, candidates, stem + "る", ST_GODAN, nextDepth);
        if (stem.equals("行")) {
            enqueue(queue, seenMasks, candidates, "行く", ST_GODAN, nextDepth);
        } else if (stem.equals("い")) {
            enqueue(queue, seenMasks, candidates, "いく", ST_GODAN, nextDepth);
        }
    }
}
