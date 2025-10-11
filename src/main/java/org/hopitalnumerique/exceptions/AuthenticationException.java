package org.hopitalnumerique.exceptions;

public class AuthenticationException extends RuntimeException {
    public AuthenticationException() {
        super("Authentification requise");
    }

    public AuthenticationException(String message) {
        super(message);
    }
}