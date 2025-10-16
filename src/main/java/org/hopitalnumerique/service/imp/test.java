package org.hopitalnumerique.service.imp;

import jakarta.persistence.EntityNotFoundException;
import org.hopitalnumerique.model.*;
import org.hopitalnumerique.model.enums.Statut;
import org.hopitalnumerique.repository.*;
import org.hopitalnumerique.repository.imp.*;
import org.hopitalnumerique.service.ConsultationService;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.*;

public class ConsultatiServiceImp implements ConsultationService {

    public final ConsultationRepository consultationRepository = new ConsultationRepositoryImp();
    public final DocteurRepository docteurRepository = new DocteurRepositoryImp();
    public final PatientRepository patientRepository = new PatientRepositoryImp();
    public final SalleRepository salleRepository = new SalleRepositoryImp();

    @Override
    public boolean isCreneauOccupe(Long docteurId, LocalDate date, LocalTime heure) {
        return consultationRepository.isCreneauOccupe(docteurId, date, heure);
    }

    @Override
    public Map<String, Object> getCreneauxDisponiblesDocteur(Long docteurId, LocalDate date) {
        Map<String, Object> result = new HashMap<>();
        try {
            Docteur docteur = docteurRepository.findById(docteurId)
                    .orElseThrow(() -> new EntityNotFoundException("Docteur non trouvé avec l'ID : " + docteurId));

            boolean estDimanche = date.getDayOfWeek() == DayOfWeek.SUNDAY;
            List<LocalTime> creneauxDisponibles = new ArrayList<>();

            if (!estDimanche) {
                // Récupérer créneaux où docteur est disponible
                List<LocalTime> creneauxDocteurDisponibles = consultationRepository.getCreneauxDisponiblesDocteur(docteurId, date);

                // Filtrer pour garder seulement les créneaux avec salle disponible
                for (LocalTime creneau : creneauxDocteurDisponibles) {
                    List<Salle> sallesDisponibles = salleRepository.findSallesDisponibles(date, creneau);
                    if (!sallesDisponibles.isEmpty()) {
                        creneauxDisponibles.add(creneau);
                    }
                }
            }

            Map<String, String> prochainsJours = getProchainsJours();

            result.put("docteur", docteur);
            result.put("creneauxDisponibles", creneauxDisponibles);
            result.put("prochainsJours", prochainsJours);
            result.put("dateSelected", date.toString());
            result.put("aujourdhui", LocalDate.now().toString());

        } catch (Exception e) {
            throw new RuntimeException("erreur lors du chargement de calendrier : " + e.getMessage(), e);
        }
        return result;
    }

    // NOUVELLE MÉTHODE : Créer une consultation avec vérifications
    @Override
    public Consultation creerConsultation(Long docteurId, Long patientId, LocalDate date,
                                          LocalTime heure, String motif) throws Exception {

        // Vérifier que le docteur existe
        Docteur docteur = docteurRepository.findById(docteurId)
                .orElseThrow(() -> new Exception("Docteur non trouvé"));

        // Vérifier que le patient existe
        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new Exception("Patient non trouvé"));

        // Vérifier disponibilité docteur
        if (consultationRepository.isCreneauOccupe(docteurId, date, heure)) {
            throw new Exception("Le docteur n'est plus disponible à ce créneau");
        }

        // Trouver une salle disponible
        List<Salle> sallesDisponibles = salleRepository.findSallesDisponibles(date, heure);
        if (sallesDisponibles.isEmpty()) {
            throw new Exception("Aucune salle disponible pour ce créneau");
        }

        // Prendre la première salle disponible
        Salle salle = sallesDisponibles.get(0);

        // Créer la consultation
        Consultation consultation = new Consultation();
        consultation.setDate(date);
        consultation.setHeure(heure);
        consultation.setMotif(motif);
        consultation.setDocteur(docteur);
        consultation.setPatient(patient);
        consultation.setSalle(salle);
        consultation.setStatut(Statut.RESERVEE);

        // Sauvegarder
        return consultationRepository.save(consultation);
    }

    private Map<String, String> getProchainsJours() {
        Map<String, String> jours = new LinkedHashMap<>();
        LocalDate aujourdhui = LocalDate.now();

        for (int i = 0; i < 7; i++) {
            LocalDate jour = aujourdhui.plusDays(i);
            String nomJour = jour.getDayOfWeek().getDisplayName(java.time.format.TextStyle.FULL, java.util.Locale.FRENCH);
            String affichage = nomJour + " " + jour.getDayOfMonth() + "/" + jour.getMonthValue();

            if (jour.getDayOfWeek() == DayOfWeek.SUNDAY) {
                affichage += " ❌";
            }
            jours.put(jour.toString(), affichage);
        }
        return jours;
    }

    @Override
    public Optional<Consultation> findById(Long id) {
        return consultationRepository.findById(id);
    }

    @Override
    public List<Consultation> findAll() {
        return consultationRepository.findAll();
    }

    @Override
    public Consultation save(Consultation consultation) {
        return consultationRepository.save(consultation);
    }

    @Override
    public void delete(Long id) {
        consultationRepository.delete(id);
    }
}