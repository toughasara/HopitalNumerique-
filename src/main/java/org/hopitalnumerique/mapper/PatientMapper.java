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

}
