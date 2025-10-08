package org.hopitalnumerique.hopitalnumerique;

import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class TestConnection {

    public static void main(String[] args) {
        System.out.println("--- DÉBUT DU TEST DE CONNEXION JPA ---");

        EntityManagerFactory emf = null;
        try {
            emf = Persistence.createEntityManagerFactory("hopital_pu");

            System.out.println("La connexion à la base de données a été établie.");

        } catch (Exception e) {
            System.err.println("Impossible de se connecter à la base de données.");

            e.printStackTrace();

        } finally {
            if (emf != null && emf.isOpen()) {
                emf.close();
                System.out.println("--- L'EntityManagerFactory a été fermée. FIN DU TEST. ---");
            }
        }
    }
}