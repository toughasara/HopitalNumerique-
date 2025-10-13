package org.hopitalnumerique.service;

import org.hopitalnumerique.dto.PatientRegistrationDTO;
import org.hopitalnumerique.model.Patient;

import java.util.List;
import java.util.Optional;

public interface PatientService {
    Optional<Patient> findPatientById(Long id);
    List<Patient> findAllPatients();
    Patient registerPatient(PatientRegistrationDTO registrationDTO);
    Patient updatePatient(Long patientId, PatientRegistrationDTO updateDTO);
    void deletePatient(Long id);
}
