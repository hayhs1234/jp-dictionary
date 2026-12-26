package com.jpdictionary.common.exception;

import com.jpdictionary.common.response.ApiResponse;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationServiceException;
import org.springframework.security.core.AuthenticationException;
import org.springframework.web.multipart.MaxUploadSizeExceededException;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;

class GlobalExceptionHandlerTest {

    private final GlobalExceptionHandler handler = new GlobalExceptionHandler();

    @Test
    void shouldMaskInternalDetailsOnGenericException() {
        Exception internalException = new RuntimeException(
                "FATAL: JDBC connection to jdbc:postgresql://db-internal:5432/jp_dict failed with password=secret");

        ResponseEntity<ApiResponse<Void>> response = handler.handleGenericException(internalException);

        assertEquals(HttpStatus.INTERNAL_SERVER_ERROR, response.getStatusCode());
        assertNotNull(response.getBody());
        assertFalse(response.getBody().isSuccess());
        assertEquals("Đã xảy ra lỗi hệ thống. Vui lòng thử lại sau.", response.getBody().getMessage());
    }

    @Test
    void shouldMaskInternalDetailsOnAuthenticationException() {
        AuthenticationException authException = new AuthenticationServiceException(
                "Internal JWT parser detail: key length invalid at stack frame 42");

        ResponseEntity<ApiResponse<Void>> response = handler.handleAuthenticationException(authException);

        assertEquals(HttpStatus.UNAUTHORIZED, response.getStatusCode());
        assertNotNull(response.getBody());
        assertFalse(response.getBody().isSuccess());
        assertEquals("Xác thực thất bại", response.getBody().getMessage());
    }

    @Test
    void shouldReturnPayloadTooLargeOnMaxUploadSizeExceeded() {
        MaxUploadSizeExceededException ex = new MaxUploadSizeExceededException(2_097_152L);

        ResponseEntity<ApiResponse<Void>> response = handler.handleMaxUploadSizeExceededException(ex);

        assertEquals(HttpStatus.PAYLOAD_TOO_LARGE, response.getStatusCode());
        assertNotNull(response.getBody());
        assertFalse(response.getBody().isSuccess());
        assertEquals(
                "Dung lượng file hoặc dữ liệu tải lên vượt quá giới hạn cho phép.",
                response.getBody().getMessage());
    }
}

