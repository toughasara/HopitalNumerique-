package org.hopitalnumerique.service.imp;

import jakarta.persistence.EntityNotFoundException;
import org.hopitalnumerique.model.Consultation;
import org.hopitalnumerique.model.Docteur;
import org.hopitalnumerique.model.Patient;
import org.hopitalnumerique.model.Salle;
import org.hopitalnumerique.model.enums.Statut;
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
    public void creerConsultation(Long docteurId, Long patientId, LocalDate date, LocalTime heure, String motif) throws Exception {
        Docteur docteur = docteurRepository.findById(docteurId)
                .orElseThrow(() -> new Exception("docteur non trouve"));

        if (consultationRepository.isCreneauOccupe(docteurId, date, heure)) {
            throw new Exception("Le docteur n'est plus disponible à ce créneau");
        }

        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new Exception("patient non trouve"));

        Salle salle = salleRepository.findSallesDisponibles(date, heure).get(0);

        Consultation consultation = new Consultation();
        consultation.setDate(date);
        consultation.setHeure(heure);
        consultation.setMotif(motif);
        consultation.setPatient(patient);
        consultation.setDocteur(docteur);
        consultation.setSalle(salle);

        consultationRepository.save(consultation);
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
        return consultationRepository.findById(id);
    }

    @Override
    public List<Consultation> findAll() {
        return consultationRepository.findAll();
    }

    @Override
    public List<Consultation> findAllByPatient(Long patientId) {
        return consultationRepository.findAllByPatient(patientId);
    }

    @Override
    public void annulerConsultation(Long consultationId, Long patientId) throws Exception {
        Consultation consultation = consultationRepository.findById(consultationId)
                .orElseThrow(() -> new Exception("Consultation non trouvée"));

        if (!consultation.getPatient().getId().equals(patientId)) {
            throw new Exception("Vous n'êtes pas autorisé à annuler cette consultation");
        }

        if (consultation.getStatut() != Statut.RESERVEE) {
            throw new Exception("Seules les consultations réservées peuvent être annulées");
        }

        consultation.setStatut(Statut.ANNULEE);
        consultationRepository.save(consultation);
    }

    @Override
    public List<Consultation> findConsultationsByDocteur(Long docteurId) {
        return consultationRepository.findByDocteurId(docteurId);
    }

    @Override
    public void accepterConsultation(Long consultationId, Long docteurId) throws Exception {
        Consultation consultation = consultationRepository.findById(consultationId)
                .orElseThrow(() -> new Exception("Consultation non trouvée"));

        if (!consultation.getDocteur().getId().equals(docteurId)) {
            throw new Exception("Vous n'êtes pas autorisé à annuler cette consultation");
        }

        if (consultation.getStatut() != Statut.RESERVEE) {
            throw new Exception("Seules les consultations réservées peuvent être annulées");
        }

        consultation.setStatut(Statut.VALIDEE);
        consultationRepository.save(consultation);
    }

    @Override
    public void refuserConsultation(Long consultationId, Long docteurId) throws Exception {
        Consultation consultation = consultationRepository.findById(consultationId)
                .orElseThrow(() -> new Exception("Consultation non trouvée"));

        if (!consultation.getDocteur().getId().equals(docteurId)) {
            throw new Exception("Vous n'êtes pas autorisé à annuler cette consultation");
        }

        if (consultation.getStatut() != Statut.RESERVEE) {
            throw new Exception("Seules les consultations réservées peuvent être annulées");
        }

        consultation.setStatut(Statut.ANNULEE);
        consultationRepository.save(consultation);
    }

    @Override
    public void terminerConsultation(Long consultationId, Long docteurId, String compteRendu) throws Exception {
        Consultation consultation = consultationRepository.findById(consultationId)
                .orElseThrow(() -> new Exception("Consultation non trouvée"));

        if (!consultation.getDocteur().getId().equals(docteurId)) {
            throw new Exception("Vous n'êtes pas autorisé à annuler cette consultation");
        }

        if (consultation.getStatut() != Statut.RESERVEE) {
            throw new Exception("Seules les consultations réservées peuvent être annulées");
        }

        consultation.setStatut(Statut.TERMINEE);
        consultation.setCompte_rendu(compteRendu);
        consultationRepository.save(consultation);
    }

    @Override
    public void save(Consultation consultation) {
        consultationRepository.save(consultation);
    }

    @Override
    public void delete(Long id) {
        consultationRepository.delete(id);
    }


}
