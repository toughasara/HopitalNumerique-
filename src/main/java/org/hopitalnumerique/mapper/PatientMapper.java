package org.hopitalnumerique.mapper;

import org.hopitalnumerique.dto.PatientRegistrationDTO;
import org.hopitalnumerique.model.Patient;
import org.hopitalnumerique.util.PasswordUtil;

public class PatientMapper {

    private static PatientMapper instance;

    private PatientMapper() {
    }

    public static PatientMapper getInstance() {
        if (instance == null) {
            instance = new PatientMapper();
        }
        return instance;
    }

    public Patient toEntity(PatientRegistrationDTO dto) {
        if (dto == null) {
            return null;
        }

        Patient patient = new Patient();
        patient.setNom(dto.getNom().trim());
        patient.setPrenom(dto.getPrenom().trim());
        patient.setEmail(dto.getEmail().toLowerCase().trim());
        patient.setMotDePasse(PasswordUtil.hashPassword(dto.getMotDePasse()));
        patient.setPoids(dto.getPoids());
        patient.setTaille(dto.getTaille());

        return patient;
    }

    public Patient updateEntityFromDTO(Patient existingPatient, PatientRegistrationDTO dto) {
        if (existingPatient == null || dto == null) {
            return existingPatient;
        }

        if (dto.getNom() != null && !dto.getNom().trim().isEmpty()) {
            existingPatient.setNom(dto.getNom().trim());
        }

        if (dto.getPrenom() != null && !dto.getPrenom().trim().isEmpty()) {
            existingPatient.setPrenom(dto.getPrenom().trim());
        }

        if (dto.getEmail() != null && !dto.getEmail().trim().isEmpty()) {
            existingPatient.setEmail(dto.getEmail().toLowerCase().trim());
        }

        if (dto.getPoids() > 0) {
            existingPatient.setPoids(dto.getPoids());
        }

        if (dto.getTaille() > 0) {
            existingPatient.setTaille(dto.getTaille());
        }

        if (dto.getMotDePasse() != null && !dto.getMotDePasse().trim().isEmpty()) {
            if (dto.getMotDePasse().length() < 6) {
                throw new IllegalArgumentException("Le mot de passe doit contenir au moins 6 caractères");
            }
            existingPatient.setMotDePasse(PasswordUtil.hashPassword(dto.getMotDePasse()));
        }

        return existingPatient;
    }

    public PatientRegistrationDTO toUpdateDTO(Patient patient) {
        if (patient == null) {
            return null;
        }

        PatientRegistrationDTO dto = new PatientRegistrationDTO();
        dto.setNom(patient.getNom());
        dto.setPrenom(patient.getPrenom());
        dto.setEmail(patient.getEmail());
        dto.setPoids(patient.getPoids());
        dto.setTaille(patient.getTaille());

        return dto;
    }

}
