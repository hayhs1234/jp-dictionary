package com.jpdictionary.auth;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.auth.entity.PasswordReset;
import com.jpdictionary.auth.entity.PendingRegistration;
import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.PasswordResetRepository;
import com.jpdictionary.auth.repository.PendingRegistrationRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.auth.service.OtpEmailService;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.DictionaryService;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.flashcard.repository.ReviewLogRepository;
import com.jpdictionary.jlpt.repository.JlptGrammarPointRepository;
import com.jpdictionary.jlpt.repository.JlptQuizQuestionRepository;
import com.jpdictionary.jlpt.repository.JlptTopicKanjiItemRepository;
import com.jpdictionary.jlpt.repository.JlptTopicRepository;
import com.jpdictionary.jlpt.repository.JlptTopicVocabItemRepository;
import com.jpdictionary.jlpt.repository.UserJlptItemProgressRepository;
import com.jpdictionary.jlpt.repository.UserJlptTopicQuizResultRepository;
import com.jpdictionary.shadowing.repository.ShadowingSegmentRepository;
import com.jpdictionary.shadowing.repository.ShadowingVideoRepository;
import com.jpdictionary.feedback.repository.FeedbackRepository;
import com.jpdictionary.notification.repository.NotificationRepository;
import com.jpdictionary.shadowing.repository.UserShadowingHistoryRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

import org.mockito.ArgumentCaptor;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicReference;

import static org.hamcrest.Matchers.containsString;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.doNothing;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.options;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest(properties = {
                "app.search-index.sync-on-startup=false"
})
@AutoConfigureMockMvc
@ActiveProfiles("test")
class AuthSecurityIntegrationTest {

        @Autowired
        private MockMvc mockMvc;

        @Autowired
        private ObjectMapper objectMapper;

        @Autowired
        private PasswordEncoder passwordEncoder;

        @MockitoBean
        private UserRepository userRepository;

        @MockitoBean
        private PendingRegistrationRepository pendingRegistrationRepository;

        @MockitoBean
        private PasswordResetRepository passwordResetRepository;

        @MockitoBean
        private OtpEmailService otpEmailService;

        @MockitoBean
        private DictionaryService dictionaryService;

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

        @MockitoBean
        private ReviewLogRepository reviewLogRepository;

        @MockitoBean
        private JlptTopicRepository jlptTopicRepository;

        @MockitoBean
        private JlptTopicVocabItemRepository jlptTopicVocabItemRepository;

        @MockitoBean
        private JlptTopicKanjiItemRepository jlptTopicKanjiItemRepository;

        @MockitoBean
        private JlptGrammarPointRepository jlptGrammarPointRepository;

        @MockitoBean
        private JlptQuizQuestionRepository jlptQuizQuestionRepository;

        @MockitoBean
        private UserJlptItemProgressRepository userJlptItemProgressRepository;

        @MockitoBean
        private UserJlptTopicQuizResultRepository userJlptTopicQuizResultRepository;

        @MockitoBean
        private ShadowingVideoRepository shadowingVideoRepository;

        @MockitoBean
        private ShadowingSegmentRepository shadowingSegmentRepository;

        @MockitoBean
        private UserShadowingHistoryRepository userShadowingHistoryRepository;

        @MockitoBean
        private FeedbackRepository feedbackRepository;

        @MockitoBean
        private NotificationRepository notificationRepository;

        private User standardUser;
        private User adminUser;

        @BeforeEach
        void setUpUsers() {
                standardUser = User.builder()
                                .id(1L)
                                .username("komorebi_user")
                                .email("user@komorebi.jp")
                                .passwordHash(passwordEncoder.encode("User@123"))
                                .displayName("Minh Anh")
                                .jlptTarget("N3")
                                .role(Role.USER)
                                .active(true)
                                .build();

                adminUser = User.builder()
                                .id(2L)
                                .username("komorebi_admin")
                                .email("admin@komorebi.jp")
                                .passwordHash(passwordEncoder.encode("Admin@123"))
                                .displayName("Admin Komorebi")
                                .jlptTarget("N1")
                                .role(Role.ADMIN)
                                .active(true)
                                .build();

                when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                                .thenReturn(Optional.of(standardUser));
                when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("user@komorebi.jp", "user@komorebi.jp"))
                                .thenReturn(Optional.of(standardUser));
                when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_admin", "komorebi_admin"))
                                .thenReturn(Optional.of(adminUser));
                when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("admin@komorebi.jp", "admin@komorebi.jp"))
                                .thenReturn(Optional.of(adminUser));
                when(userRepository.findAll(any(Pageable.class))).thenAnswer(inv -> {
                        Pageable pageable = inv.getArgument(0);
                        return new PageImpl<>(List.of(standardUser, adminUser), pageable, 2);
                });
                when(dictionaryService.getTrendingKanji()).thenReturn(List.of());
        }

        @Test
        @DisplayName("Public dictionary endpoints work without auth while /auth/me requires JWT")
        void testPublicAndProtectedBoundaries() throws Exception {
                mockMvc.perform(get("/dictionary/trending"))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true));

                mockMvc.perform(get("/auth/me"))
                                .andExpect(status().isUnauthorized())
                                .andExpect(jsonPath("$.success").value(false));
        }

        @Test
        @DisplayName("Users can login by username or email and wrong credentials return 401")
        void testLoginByUsernameOrEmail() throws Exception {
                mockMvc.perform(post("/auth/login")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"identifier\":\"komorebi_user\",\"password\":\"User@123\"}"))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true))
                                .andExpect(jsonPath("$.data.accessToken").isNotEmpty())
                                .andExpect(jsonPath("$.data.user.username").value("komorebi_user"))
                                .andExpect(jsonPath("$.data.user.role").value("USER"));

                mockMvc.perform(post("/auth/login")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"identifier\":\"user@komorebi.jp\",\"password\":\"User@123\"}"))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.data.user.email").value("user@komorebi.jp"));

                mockMvc.perform(post("/auth/login")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"identifier\":\"komorebi_user\",\"password\":\"WrongPass\"}"))
                                .andExpect(status().isUnauthorized())
                                .andExpect(jsonPath("$.success").value(false));
        }

        @Test
        @DisplayName("RBAC enforces USER vs ADMIN roles and revokes token on logout")
        void testRbacAndLogoutRevocation() throws Exception {
                String userToken = loginAndExtractToken("komorebi_user", "User@123");
                String adminToken = loginAndExtractToken("admin@komorebi.jp", "Admin@123");

                mockMvc.perform(get("/auth/me")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + userToken))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.data.role").value("USER"));

                mockMvc.perform(get("/admin/users")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + userToken))
                                .andExpect(status().isForbidden())
                                .andExpect(jsonPath("$.success").value(false));

                mockMvc.perform(get("/admin/users")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.data.items.length()").value(2))
                                .andExpect(jsonPath("$.data.page").value(0))
                                .andExpect(jsonPath("$.data.size").value(20))
                                .andExpect(jsonPath("$.data.totalItems").value(2))
                                .andExpect(jsonPath("$.data.totalPages").value(1));

                mockMvc.perform(get("/admin/users?page=-1&size=999")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.data.page").value(0))
                                .andExpect(jsonPath("$.data.size").value(50));

                mockMvc.perform(post("/auth/logout")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + userToken))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true));

                mockMvc.perform(get("/auth/me")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + userToken))
                                .andExpect(status().isUnauthorized());
        }

        @Test
        @DisplayName("Restricts /actuator/metrics and Swagger/OpenAPI endpoints to ADMIN outside dev")
        void testActuatorAndSwaggerAccessControl() throws Exception {
                String userToken = loginAndExtractToken("komorebi_user", "User@123");
                String adminToken = loginAndExtractToken("admin@komorebi.jp", "Admin@123");

                mockMvc.perform(get("/actuator/health")).andExpect(status().isOk());
                mockMvc.perform(get("/actuator/info")).andExpect(status().isOk());

                mockMvc.perform(get("/actuator/metrics")).andExpect(status().isUnauthorized());
                mockMvc.perform(get("/v3/api-docs")).andExpect(status().isUnauthorized());
                mockMvc.perform(get("/swagger-ui/index.html")).andExpect(status().isUnauthorized());

                mockMvc.perform(get("/actuator/metrics")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + userToken))
                                .andExpect(status().isForbidden());
                mockMvc.perform(get("/v3/api-docs")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + userToken))
                                .andExpect(status().isForbidden());
                mockMvc.perform(get("/swagger-ui/index.html")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + userToken))
                                .andExpect(status().isForbidden());

                mockMvc.perform(get("/actuator/metrics")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken))
                                .andExpect(status().isOk());
        }

        @Test
        @DisplayName("Users can register with email OTP verification and receive working USER JWT")
        void testRegistrationAndOtpVerificationFlow() throws Exception {
                AtomicReference<PendingRegistration> storedPending = new AtomicReference<>();
                AtomicReference<User> storedUser = new AtomicReference<>();

                when(userRepository.existsByEmailIgnoreCase("newuser@gmail.com"))
                                .thenAnswer(inv -> storedUser.get() != null);
                when(userRepository.existsByUsernameIgnoreCase("new_learner"))
                                .thenAnswer(inv -> storedUser.get() != null);
                when(pendingRegistrationRepository.findByEmailForUpdate("newuser@gmail.com"))
                                .thenAnswer(inv -> Optional.ofNullable(storedPending.get()));
                when(pendingRegistrationRepository.save(any(PendingRegistration.class))).thenAnswer(inv -> {
                        PendingRegistration pending = inv.getArgument(0);
                        if (pending.getId() == null) {
                                pending.setId(10L);
                        }
                        storedPending.set(pending);
                        return pending;
                });
                when(userRepository.save(any(User.class))).thenAnswer(inv -> {
                        User user = inv.getArgument(0);
                        user.setId(99L);
                        storedUser.set(user);
                        return user;
                });
                when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("new_learner", "new_learner"))
                                .thenAnswer(inv -> Optional.ofNullable(storedUser.get()));

                ArgumentCaptor<String> otpCaptor = ArgumentCaptor.forClass(String.class);
                doNothing().when(otpEmailService)
                                .sendRegistrationOtp(eq("newuser@gmail.com"), eq("Tanaka"), otpCaptor.capture(),
                                                anyLong());

                String registerPayload = objectMapper.writeValueAsString(java.util.Map.of(
                                "username", "new_learner",
                                "email", "NewUser@gmail.com",
                                "password", "SecurePass1",
                                "displayName", "Tanaka",
                                "jlptTarget", "N4"));

                mockMvc.perform(post("/auth/register")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content(registerPayload))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true))
                                .andExpect(jsonPath("$.data.email").value("newuser@gmail.com"));

                String verifyPayload = objectMapper.writeValueAsString(java.util.Map.of(
                                "email", "newuser@gmail.com",
                                "otp", otpCaptor.getValue()));

                MvcResult verifyResult = mockMvc.perform(post("/auth/register/verify-otp")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content(verifyPayload))
                                .andExpect(status().isCreated())
                                .andExpect(jsonPath("$.success").value(true))
                                .andExpect(jsonPath("$.data.accessToken").isNotEmpty())
                                .andExpect(jsonPath("$.data.user.username").value("new_learner"))
                                .andExpect(jsonPath("$.data.user.jlptTarget").value("N4"))
                                .andExpect(jsonPath("$.data.user.role").value("USER"))
                                .andReturn();

                JsonNode root = objectMapper.readTree(verifyResult.getResponse().getContentAsString());
                String newUserToken = root.path("data").path("accessToken").asText();

                mockMvc.perform(get("/auth/me")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + newUserToken))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.data.email").value("newuser@gmail.com"));

                mockMvc.perform(get("/admin/users")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + newUserToken))
                                .andExpect(status().isForbidden());
        }

        @Test
        @DisplayName("Registration rejects invalid password complexity and duplicate email")
        void testRegistrationValidationAndConflict() throws Exception {
                String weakPasswordPayload = objectMapper.writeValueAsString(java.util.Map.of(
                                "username", "valid_user",
                                "email", "valid@gmail.com",
                                "password", "weakpass",
                                "displayName", "Valid User"));

                mockMvc.perform(post("/auth/register")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content(weakPasswordPayload))
                                .andExpect(status().isBadRequest())
                                .andExpect(jsonPath("$.success").value(false))
                                .andExpect(jsonPath("$.data.password").isNotEmpty());

                when(userRepository.existsByEmailIgnoreCase("user@komorebi.jp")).thenReturn(true);
                String duplicateEmailPayload = objectMapper.writeValueAsString(java.util.Map.of(
                                "username", "another_user",
                                "email", "user@komorebi.jp",
                                "password", "ValidPass1",
                                "displayName", "Valid User"));

                mockMvc.perform(post("/auth/register")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content(duplicateEmailPayload))
                                .andExpect(status().isConflict())
                                .andExpect(jsonPath("$.success").value(false));
        }

        @Test
        @DisplayName("Resend OTP returns uniform 200 response for missing, registered, and pending emails")
        void testResendOtpPreventsAccountEnumeration() throws Exception {
                when(userRepository.existsByEmailIgnoreCase("unknown@gmail.com")).thenReturn(false);
                when(pendingRegistrationRepository.findByEmailForUpdate("unknown@gmail.com"))
                                .thenReturn(Optional.empty());

                when(userRepository.existsByEmailIgnoreCase("user@komorebi.jp")).thenReturn(true);

                PendingRegistration pending = PendingRegistration.builder()
                                .id(11L)
                                .email("pending@gmail.com")
                                .username("pending_user")
                                .passwordHash("hash")
                                .displayName("Pending User")
                                .jlptTarget("N5")
                                .otpHash("otpHash")
                                .expiresAt(LocalDateTime.now().plusMinutes(4))
                                .lastSentAt(LocalDateTime.now().minusSeconds(90))
                                .resendCount(0)
                                .build();
                when(userRepository.existsByEmailIgnoreCase("pending@gmail.com")).thenReturn(false);
                when(pendingRegistrationRepository.findByEmailForUpdate("pending@gmail.com"))
                                .thenReturn(Optional.of(pending));
                when(pendingRegistrationRepository.save(any(PendingRegistration.class)))
                                .thenAnswer(inv -> inv.getArgument(0));

                MvcResult unknownResult = mockMvc.perform(post("/auth/register/resend-otp")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"email\":\"unknown@gmail.com\"}"))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true))
                                .andExpect(jsonPath("$.data.email").value("unknown@gmail.com"))
                                .andExpect(jsonPath("$.data.expiresInSeconds").isNumber())
                                .andExpect(jsonPath("$.data.resendCooldownSeconds").isNumber())
                                .andReturn();

                MvcResult registeredResult = mockMvc.perform(post("/auth/register/resend-otp")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"email\":\"user@komorebi.jp\"}"))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true))
                                .andExpect(jsonPath("$.data.email").value("user@komorebi.jp"))
                                .andExpect(jsonPath("$.data.expiresInSeconds").isNumber())
                                .andExpect(jsonPath("$.data.resendCooldownSeconds").isNumber())
                                .andReturn();

                MvcResult pendingResult = mockMvc.perform(post("/auth/register/resend-otp")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"email\":\"pending@gmail.com\"}"))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true))
                                .andExpect(jsonPath("$.data.email").value("pending@gmail.com"))
                                .andExpect(jsonPath("$.data.expiresInSeconds").isNumber())
                                .andExpect(jsonPath("$.data.resendCooldownSeconds").isNumber())
                                .andReturn();

                String unknownMessage = objectMapper.readTree(unknownResult.getResponse().getContentAsString())
                                .path("message").asText();
                String registeredMessage = objectMapper.readTree(registeredResult.getResponse().getContentAsString())
                                .path("message").asText();
                String pendingMessage = objectMapper.readTree(pendingResult.getResponse().getContentAsString())
                                .path("message").asText();

                assertEquals(
                                "Nếu email hợp lệ và đang chờ xác thực, mã OTP mới đã được gửi đến email của bạn",
                                unknownMessage);
                assertEquals(unknownMessage, registeredMessage);
                assertEquals(registeredMessage, pendingMessage);

                verify(otpEmailService, never())
                                .sendRegistrationOtp(eq("unknown@gmail.com"), any(), any(), anyLong());
                verify(otpEmailService, never())
                                .sendRegistrationOtp(eq("user@komorebi.jp"), any(), any(), anyLong());
                verify(otpEmailService, times(1))
                                .sendRegistrationOtp(eq("pending@gmail.com"), eq("Pending User"), any(), anyLong());
        }

        @Test
        @DisplayName("CORS preflight allows configured origin & safe headers and rejects untrusted origins/headers")
        void testCorsPreflightRestrictions() throws Exception {
                mockMvc.perform(options("/auth/login")
                                .header(HttpHeaders.ORIGIN, "http://localhost:5173")
                                .header(HttpHeaders.ACCESS_CONTROL_REQUEST_METHOD, "POST")
                                .header(HttpHeaders.ACCESS_CONTROL_REQUEST_HEADERS, "Authorization,Content-Type"))
                                .andExpect(status().isOk())
                                .andExpect(header().string(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN,
                                                "http://localhost:5173"))
                                .andExpect(header().string(HttpHeaders.ACCESS_CONTROL_ALLOW_HEADERS,
                                                containsString("Authorization")));

                mockMvc.perform(options("/auth/login")
                                .header(HttpHeaders.ORIGIN, "https://evil.example.com")
                                .header(HttpHeaders.ACCESS_CONTROL_REQUEST_METHOD, "POST"))
                                .andExpect(status().isForbidden())
                                .andExpect(header().doesNotExist(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN));

                mockMvc.perform(options("/auth/login")
                                .header(HttpHeaders.ORIGIN, "http://localhost:5173")
                                .header(HttpHeaders.ACCESS_CONTROL_REQUEST_METHOD, "POST")
                                .header(HttpHeaders.ACCESS_CONTROL_REQUEST_HEADERS, "X-Custom-Unsafe-Header"))
                                .andExpect(status().isForbidden())
                                .andExpect(header().doesNotExist(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN));
        }

        @Test
        @DisplayName("Users can reset password via 3-step OTP flow, revoking old JWTs and preventing token reuse")
        void testForgotPasswordFullFlowAndJwtRevocation() throws Exception {
                AtomicReference<PasswordReset> storedReset = new AtomicReference<>();
                when(userRepository.findByEmailIgnoreCase("user@komorebi.jp"))
                                .thenReturn(Optional.of(standardUser));
                when(userRepository.findByEmailIgnoreCase("missing@komorebi.jp"))
                                .thenReturn(Optional.empty());
                when(passwordResetRepository.findByEmailForUpdate("user@komorebi.jp"))
                                .thenAnswer(inv -> Optional.ofNullable(storedReset.get()));
                when(passwordResetRepository.save(any(PasswordReset.class))).thenAnswer(inv -> {
                        PasswordReset row = inv.getArgument(0);
                        if (row.getId() == null) {
                                row.setId(50L);
                        }
                        storedReset.set(row);
                        return row;
                });
                org.mockito.Mockito.doAnswer(inv -> {
                        storedReset.set(null);
                        return null;
                }).when(passwordResetRepository).delete(any(PasswordReset.class));
                when(userRepository.save(any(User.class))).thenAnswer(inv -> inv.getArgument(0));

                // Unknown email returns explicit 404
                mockMvc.perform(post("/auth/forgot-password")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"email\":\"missing@komorebi.jp\"}"))
                                .andExpect(status().isNotFound())
                                .andExpect(jsonPath("$.success").value(false))
                                .andExpect(jsonPath("$.message").value("Tài khoản với email này không tồn tại."));

                // Inactive account is rejected
                User lockedUser = User.builder()
                                .id(3L)
                                .username("locked_user")
                                .email("locked@komorebi.jp")
                                .passwordHash(passwordEncoder.encode("Locked@123"))
                                .displayName("Locked")
                                .role(Role.USER)
                                .active(false)
                                .build();
                when(userRepository.findByEmailIgnoreCase("locked@komorebi.jp"))
                                .thenReturn(Optional.of(lockedUser));
                mockMvc.perform(post("/auth/forgot-password")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"email\":\"locked@komorebi.jp\"}"))
                                .andExpect(status().isBadRequest())
                                .andExpect(jsonPath("$.success").value(false));

                // Acquire old JWT before password reset
                String oldToken = loginAndExtractToken("user@komorebi.jp", "User@123");
                mockMvc.perform(get("/auth/me")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + oldToken))
                                .andExpect(status().isOk());

                // Step 1: Request OTP
                ArgumentCaptor<String> otpCaptor = ArgumentCaptor.forClass(String.class);
                doNothing().when(otpEmailService)
                                .sendPasswordResetOtp(
                                                eq("user@komorebi.jp"),
                                                eq("Minh Anh"),
                                                otpCaptor.capture(),
                                                anyLong());

                mockMvc.perform(post("/auth/forgot-password")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"email\":\"USER@komorebi.jp\"}"))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true))
                                .andExpect(jsonPath("$.data.email").value("user@komorebi.jp"));

                // Step 2: Verify OTP -> returns single-use resetToken
                String verifyPayload = objectMapper.writeValueAsString(java.util.Map.of(
                                "email", "user@komorebi.jp",
                                "otp", otpCaptor.getValue()));
                MvcResult verifyResult = mockMvc.perform(post("/auth/forgot-password/verify-otp")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content(verifyPayload))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true))
                                .andExpect(jsonPath("$.data.resetToken").isNotEmpty())
                                .andReturn();
                String resetToken = objectMapper.readTree(verifyResult.getResponse().getContentAsString())
                                .path("data").path("resetToken").asText();

                // Step 3: Reset password with valid resetToken
                String resetPayload = objectMapper.writeValueAsString(java.util.Map.of(
                                "email", "user@komorebi.jp",
                                "resetToken", resetToken,
                                "newPassword", "NewUser@456"));
                mockMvc.perform(post("/auth/forgot-password/reset")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content(resetPayload))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true));

                // Reusing resetToken fails
                mockMvc.perform(post("/auth/forgot-password/reset")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content(resetPayload))
                                .andExpect(status().isBadRequest())
                                .andExpect(jsonPath("$.success").value(false));

                // Old JWT is immediately revoked due to bumped token_version
                mockMvc.perform(get("/auth/me")
                                .header(HttpHeaders.AUTHORIZATION, "Bearer " + oldToken))
                                .andExpect(status().isUnauthorized());

                // Old password fails, new password succeeds
                mockMvc.perform(post("/auth/login")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"identifier\":\"user@komorebi.jp\",\"password\":\"User@123\"}"))
                                .andExpect(status().isUnauthorized());
                mockMvc.perform(post("/auth/login")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content("{\"identifier\":\"user@komorebi.jp\",\"password\":\"NewUser@456\"}"))
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.data.accessToken").isNotEmpty());
        }

        private String loginAndExtractToken(String identifier, String password) throws Exception {
                String body = objectMapper.writeValueAsString(
                                java.util.Map.of("identifier", identifier, "password", password));
                MvcResult result = mockMvc.perform(post("/auth/login")
                                .contentType(MediaType.APPLICATION_JSON)
                                .content(body))
                                .andExpect(status().isOk())
                                .andReturn();
                JsonNode root = objectMapper.readTree(result.getResponse().getContentAsString());
                return root.path("data").path("accessToken").asText();
        }
}
