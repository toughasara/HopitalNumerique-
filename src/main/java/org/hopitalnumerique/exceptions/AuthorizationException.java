package org.hopitalnumerique.exceptions;

public class AuthorizationException extends RuntimeException {
    public AuthorizationException() {
        super("Accès non autorisé");
    }

    public AuthorizationException(String message) {
        super(message);
    }
}