package com.jpdictionary.auth.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PasswordResetTokenResponse {

    private String email;
    private String resetToken;
    private long expiresInSeconds;
}

