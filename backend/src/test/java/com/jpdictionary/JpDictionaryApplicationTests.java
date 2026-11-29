package com.jpdictionary;

import com.jpdictionary.auth.repository.PendingRegistrationRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;

@SpringBootTest
@ActiveProfiles("test")
class JpDictionaryApplicationTests {

    @MockitoBean
    private UserRepository userRepository;

    @MockitoBean
    private PendingRegistrationRepository pendingRegistrationRepository;

    @MockitoBean
    private DictionaryEntryRepository dictionaryEntryRepository;

    @MockitoBean
    private DictionaryFormRepository dictionaryFormRepository;

    @MockitoBean
    private DictionarySearchIndexRepository dictionarySearchIndexRepository;

    @MockitoBean
    private KanjiEntryRepository kanjiEntryRepository;

    @MockitoBean
    private DeckRepository deckRepository;

    @MockitoBean
    private FlashcardRepository flashcardRepository;

    @Test
    void contextLoads() {
    }
}
