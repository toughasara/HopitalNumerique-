package org.hopitalnumerique.service.imp;

import jakarta.persistence.EntityNotFoundException;
import org.hopitalnumerique.model.Consultation;
import org.hopitalnumerique.model.Docteur;
import org.hopitalnumerique.repository.ConsultationRepository;
import org.hopitalnumerique.repository.DocteurRepository;
import org.hopitalnumerique.repository.imp.ConsultationRepositoryImp;
import org.hopitalnumerique.repository.imp.DocteurRepositoryImp;
import org.hopitalnumerique.service.ConsultationService;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.TextStyle;
import java.util.*;

public class ConsultationServiceImp implements ConsultationService {

    public final ConsultationRepository consultationRepository = new ConsultationRepositoryImp();
    public final DocteurRepository docteurRepository = new DocteurRepositoryImp();

    @Override
    public boolean isCreneauOccupe(Long docteurId, LocalDate date, LocalTime heure) {
        return false;
    }

    @Override
    public Map<String, Object> getCreneauxDisponiblesDocteur(Long docteurId, LocalDate date) {
        Map<String, Object> result = new HashMap<>();
        try {
            Docteur docteur = docteurRepository.findById(docteurId)
                    .orElseThrow(() -> new EntityNotFoundException("Docteur non trouvé avec l'ID : " + docteurId));

            List<LocalTime> creneauxDisponibles = consultationRepository.getCreneauxDisponiblesDocteur(docteurId, date);

            Map<LocalDate, String> prochainsJours = getProchainsJours();

            Date dateUtil = java.sql.Date.valueOf(date);
            Date aujourdhuiUtil = java.sql.Date.valueOf(LocalDate.now());

            result.put("docteur", docteur);
            result.put("creneauxDisponibles", creneauxDisponibles);
            result.put("prochainsJours", prochainsJours);
            result.put("dateSelected", dateUtil);
            result.put("aujourdhui", aujourdhuiUtil);
            
        }catch (Exception e){
            throw new RuntimeException("erreur lorsque de chargement de calendrier : "+e.getMessage(), e);
        }
        return result;
    }

    private Map<LocalDate, String> getProchainsJours() {
        Map<LocalDate, String> jours = new LinkedHashMap<>();
        LocalDate aujourdhui = LocalDate.now();

        for (int i = 0; i < 7; i++) {
            LocalDate jour = aujourdhui.plusDays(i);
            String affichage = jour.getDayOfMonth() + " " + jour.getMonthValue();
            jours.put(jour, affichage);
        }

        return jours;
    }

    @Override
    public Optional<Consultation> findById(Long id) {
        return Optional.empty();
    }

    @Override
    public List<LocalTime> findAll() {
        return List.of();
    }

    @Override
    public Consultation save(Consultation consultation) {
        return null;
    }

    @Override
    public void delete(Object o) {

    }
}
