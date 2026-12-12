package com.jpdictionary.translation.provider;

import ch.qos.logback.classic.Logger;
import ch.qos.logback.classic.spi.ILoggingEvent;
import ch.qos.logback.core.read.ListAppender;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.translation.config.TranslationProperties;
import com.jpdictionary.translation.nlp.SentenceSplitter;
import com.jpdictionary.translation.provider.TranslationProvider.ProviderTranslationResult;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.test.web.client.MockRestServiceServer;
import org.springframework.web.client.RestClient;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.not;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.header;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.method;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.requestTo;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withServerError;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withSuccess;

class GoogleTranslationProviderTest {

    private TranslationProperties properties;
    private MockRestServiceServer freeMockServer;
    private MockRestServiceServer cloudMockServer;
    private GoogleTranslationProvider provider;

    @BeforeEach
    void setUp() {
        properties = new TranslationProperties();
        properties.getGoogle().setFreeBaseUrl("https://translate.googleapis.com");
        properties.getGoogle().setCloudBaseUrl("https://translation.googleapis.com");
        properties.getGoogle().setApiKey("");

        RestClient.Builder freeBuilder = RestClient.builder().baseUrl("https://translate.googleapis.com");
        freeMockServer = MockRestServiceServer.bindTo(freeBuilder).build();

        RestClient.Builder cloudBuilder = RestClient.builder().baseUrl("https://translation.googleapis.com");
        cloudMockServer = MockRestServiceServer.bindTo(cloudBuilder).build();

        provider = new GoogleTranslationProvider(
                properties,
                new SentenceSplitter(),
                new ObjectMapper(),
                freeBuilder.build(),
                cloudBuilder.build()
        );
    }

    @Test
    void shouldTranslateParagraphUsingFreeEndpointAndAlignSentences() {
        String mockJson = "["
                + "["
                + "[\"Khi tản bộ trong rừng, ánh nắng xuyên qua kẽ lá rọi xuống. \", \"森を散策すると、木漏れ日が降り注ぐ。\", null, null, 1],"
                + "[\"Rất yên tĩnh.\", \"とても静かです。\", null, null, 1]"
                + "],"
                + "null, \"ja\""
                + "]";

        freeMockServer.expect(requestTo(containsString("/translate_a/single")))
                .andExpect(method(HttpMethod.POST))
                .andRespond(withSuccess(mockJson, MediaType.APPLICATION_JSON));

        ProviderTranslationResult result = provider.translate(
                "森を散策すると、木漏れ日が降り注ぐ。とても静かです。", "ja", "vi", "default");

        assertEquals(
                "Khi tản bộ trong rừng, ánh nắng xuyên qua kẽ lá rọi xuống. Rất yên tĩnh.",
                result.fullTranslatedText());
        assertEquals(2, result.sentences().size());
        assertEquals("森を散策すると、木漏れ日が降り注ぐ。", result.sentences().get(0).sourceText());
        assertEquals(
                "Khi tản bộ trong rừng, ánh nắng xuyên qua kẽ lá rọi xuống.",
                result.sentences().get(0).translatedText());
        assertEquals("とても静かです。", result.sentences().get(1).sourceText());
        assertEquals("Rất yên tĩnh.", result.sentences().get(1).translatedText());
        freeMockServer.verify();
    }

    @Test
    void shouldThrowTranslationProviderExceptionOnUpstreamError() {
        freeMockServer.expect(requestTo(containsString("/translate_a/single")))
                .andExpect(method(HttpMethod.POST))
                .andRespond(withServerError());

        assertThrows(
                TranslationProviderException.class,
                () -> provider.translate("こんにちは", "ja", "vi", "default")
        );
    }

    @Test
    void shouldSendCloudApiKeyViaHeaderInsteadOfQueryParam() {
        properties.getGoogle().setApiKey("AIzaTestSecretKey999");

        String responseBody = """
                {
                  "data": {
                    "translations": [
                      { "translatedText": "Xin chào" }
                    ]
                  }
                }
                """;

        cloudMockServer.expect(requestTo("https://translation.googleapis.com/language/translate/v2"))
                .andExpect(requestTo(not(containsString("key="))))
                .andExpect(method(HttpMethod.POST))
                .andExpect(header("X-goog-api-key", "AIzaTestSecretKey999"))
                .andRespond(withSuccess(responseBody, MediaType.APPLICATION_JSON));

        ProviderTranslationResult result = provider.translate("こんにちは", "ja", "vi", "default");

        assertEquals("Xin chào", result.fullTranslatedText());
        cloudMockServer.verify();
    }

    @Test
    void shouldRedactApiKeyFromLogsWhenCloudRequestFails() {
        String secretKey = "AIzaTestSecretKey999";
        properties.getGoogle().setApiKey(secretKey);

        Logger logger = (Logger) LoggerFactory.getLogger(GoogleTranslationProvider.class);
        ListAppender<ILoggingEvent> listAppender = new ListAppender<>();
        listAppender.start();
        logger.addAppender(listAppender);

        try {
            cloudMockServer.expect(requestTo("https://translation.googleapis.com/language/translate/v2"))
                    .andExpect(method(HttpMethod.POST))
                    .andRespond(withServerError()
                            .body("API key not valid: " + secretKey
                                    + " on https://translation.googleapis.com/language/translate/v2?key=" + secretKey)
                            .contentType(MediaType.APPLICATION_JSON));

            assertThrows(
                    TranslationProviderException.class,
                    () -> provider.translate("こんにちは", "ja", "vi", "default")
            );

            assertFalse(listAppender.list.isEmpty());
            for (ILoggingEvent event : listAppender.list) {
                assertFalse(event.getFormattedMessage().contains(secretKey));
            }
        } finally {
            logger.detachAppender(listAppender);
        }
    }
}

