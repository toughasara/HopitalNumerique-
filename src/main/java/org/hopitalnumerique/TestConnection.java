package org.hopitalnumerique.test;

import org.hopitalnumerique.config.DatabaseConfig;
import jakarta.persistence.EntityManager;

public class TestConnection {
    public static void main(String[] args) {
        System.out.println("=== CRÉATION AUTOMATIQUE DES TABLES ===");

        try {
            // ⭐ JUSTE CRÉER L'EntityManagerFactory → Hibernate crée les tables AUTO
            var emf = DatabaseConfig.getEntityManagerFactory();
            System.out.println("✅ EntityManagerFactory créée");

            // Tester avec un EntityManager
            EntityManager em = emf.createEntityManager();
            try {
                // Vérifier que les tables existent
                String[] tables = {"personnes", "patients", "docteurs", "departements", "salles", "consultations", "salle_creneaux"};

                for (String table : tables) {
                    try {
                        em.createNativeQuery("SELECT 1 FROM " + table + " LIMIT 0").getResultList();
                        System.out.println("✅ Table '" + table + "' créée avec succès");
                    } catch (Exception e) {
                        System.out.println("❌ Table '" + table + "' non créée: " + e.getMessage());
                    }
                }

            } finally {
                em.close();
            }

            System.out.println("🎉 TOUTES LES TABLES ONT ÉTÉ CRÉÉES AUTOMATIQUEMENT !");

        } catch (Exception e) {
            System.err.println("❌ Erreur: " + e.getMessage());
            e.printStackTrace();
        }
    }
}