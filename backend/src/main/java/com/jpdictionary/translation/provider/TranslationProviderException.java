package com.jpdictionary.translation.provider;

public class TranslationProviderException extends RuntimeException {

    public TranslationProviderException(String message) {
        super(message);
    }

    public TranslationProviderException(String message, Throwable cause) {
        super(message, cause);
    }
}

