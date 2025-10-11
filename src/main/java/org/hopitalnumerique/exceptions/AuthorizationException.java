package org.hopitalnumerique.exceptions;

public class AuthorizationException extends RuntimeException {
    public AuthorizationException() {
        super("Acces non autorise");
    }

    public AuthorizationException(String message) {
        super(message);
    }
}