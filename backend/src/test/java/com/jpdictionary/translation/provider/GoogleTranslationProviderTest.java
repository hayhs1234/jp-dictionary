package com.jpdictionary.translation.provider;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.translation.config.TranslationProperties;
import com.jpdictionary.translation.nlp.SentenceSplitter;
import com.jpdictionary.translation.provider.TranslationProvider.ProviderTranslationResult;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.test.web.client.MockRestServiceServer;
import org.springframework.web.client.RestClient;

import static org.hamcrest.Matchers.containsString;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.method;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.requestTo;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withServerError;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withSuccess;

class GoogleTranslationProviderTest {

    private MockRestServiceServer freeMockServer;
    private GoogleTranslationProvider provider;

    @BeforeEach
    void setUp() {
        TranslationProperties properties = new TranslationProperties();
        properties.getGoogle().setFreeBaseUrl("https://translate.googleapis.com");
        properties.getGoogle().setCloudBaseUrl("https://translation.googleapis.com");
        properties.getGoogle().setApiKey("");

        RestClient.Builder freeBuilder = RestClient.builder().baseUrl("https://translate.googleapis.com");
        freeMockServer = MockRestServiceServer.bindTo(freeBuilder).build();

        RestClient.Builder cloudBuilder = RestClient.builder().baseUrl("https://translation.googleapis.com");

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
}

