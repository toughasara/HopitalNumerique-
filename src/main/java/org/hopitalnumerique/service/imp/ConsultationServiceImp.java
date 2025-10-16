package org.hopitalnumerique.service.imp;

import jakarta.persistence.EntityNotFoundException;
import org.hopitalnumerique.model.Consultation;
import org.hopitalnumerique.model.Docteur;
import org.hopitalnumerique.model.Salle;
import org.hopitalnumerique.repository.ConsultationRepository;
import org.hopitalnumerique.repository.DocteurRepository;
import org.hopitalnumerique.repository.PatientRepository;
import org.hopitalnumerique.repository.SalleRepository;
import org.hopitalnumerique.repository.imp.ConsultationRepositoryImp;
import org.hopitalnumerique.repository.imp.DocteurRepositoryImp;
import org.hopitalnumerique.repository.imp.PatientRepositoryImpl;
import org.hopitalnumerique.repository.imp.SalleRepositoryImp;
import org.hopitalnumerique.service.ConsultationService;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.TextStyle;
import java.util.*;

public class ConsultationServiceImp implements ConsultationService {

    public final ConsultationRepository consultationRepository = new ConsultationRepositoryImp();
    public final DocteurRepository docteurRepository = new DocteurRepositoryImp();
    public final PatientRepository patientRepository = new PatientRepositoryImpl();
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
                List<LocalTime> creneauxDisponiblesDocteur = consultationRepository.getCreneauxDisponiblesDocteur(docteurId, date);
                for (LocalTime creneau : creneauxDisponiblesDocteur){
                    List<Salle> sallesDisponibles = salleRepository.findSallesDisponibles(date, creneau);
                    if (!sallesDisponibles.isEmpty()){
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

        }catch (Exception e){
            throw new RuntimeException("erreur lorsque de chargement de calendrier : "+e.getMessage(), e);
        }
        return result;
    }

    @Override
    public Consultation creerConsultation(Long docteurId, Long patientId, LocalDate date, LocalTime heure, String motif) throws Exception {
        return null;
    }

    private Map<String, String> getProchainsJours() {
        Map<String, String> jours = new LinkedHashMap<>();
        LocalDate aujourdhui = LocalDate.now();

        for (int i = 0; i < 7; i++) {
            LocalDate jour = aujourdhui.plusDays(i);
            String affichage = jour.getDayOfMonth() + " " + jour.getMonthValue();
            if (jour.getDayOfWeek() == DayOfWeek.SUNDAY) {
                affichage += " ❌";
            }
            jours.put(jour.toString(), affichage);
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
