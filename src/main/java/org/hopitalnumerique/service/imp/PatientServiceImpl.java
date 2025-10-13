package org.hopitalnumerique.service.imp;

import org.hopitalnumerique.dto.PatientRegistrationDTO;
import org.hopitalnumerique.exceptions.EmailAlreadyExistsException;
import org.hopitalnumerique.exceptions.InvalidDataException;
import org.hopitalnumerique.mapper.PatientMapper;
import org.hopitalnumerique.model.Patient;
import org.hopitalnumerique.repository.PatientRepository;
import org.hopitalnumerique.repository.PersonneRepository;
import org.hopitalnumerique.repository.imp.PatientRepositoryImpl;
import org.hopitalnumerique.repository.imp.PersonneRepositoryImp;
import org.hopitalnumerique.service.PatientService;
import org.hopitalnumerique.util.PasswordUtil;

import java.util.List;
import java.util.Optional;

public class PatientServiceImpl implements PatientService {

    private final PatientRepository patientRepository = new PatientRepositoryImpl();
    private final PersonneRepository personneRepository = new PersonneRepositoryImp();
    private final PatientMapper patientMapper = PatientMapper.getInstance();

    @Override
    public Optional<Patient> findPatientById(Long id) {
        return Optional.empty();
    }

    @Override
    public List<Patient> findAllPatients() {
        return List.of();
    }

    @Override
    public Patient registerPatient(PatientRegistrationDTO registrationDTO) {
        if (!registrationDTO.isValid()) {
            throw new InvalidDataException("donnees d'inscription invalides");
        }

        if (registrationDTO.getPoids() <= 0 || registrationDTO.getTaille() <= 0) {
            throw new InvalidDataException("poids et taille doivent etre positifs");
        }

        if (personneRepository.emailExists(registrationDTO.getEmail())) {
            throw new EmailAlreadyExistsException(registrationDTO.getEmail());
        }

        Patient patient = patientMapper.toEntity(registrationDTO);

        return patientRepository.save(patient);
    }

    @Override
    public Patient updatePatient(Long patientId, PatientRegistrationDTO updateDTO) {
        if (updateDTO == null) {
            throw new InvalidDataException("Données de mise à jour manquantes");
        }

        if (!updateDTO.isValid()) {
            throw new InvalidDataException("Données de mise à jour invalides");
        }

        Optional<Patient> patientOpt = patientRepository.findById(patientId);
        if (patientOpt.isEmpty()) {
            throw new InvalidDataException("Patient non trouvé");
        }

        Patient existingPatient = patientOpt.get();

        if (!existingPatient.getEmail().equals(updateDTO.getEmail())) {
            if (personneRepository.emailExists(updateDTO.getEmail())) {
                throw new EmailAlreadyExistsException(updateDTO.getEmail());
            }
        }

        Patient updatedPatient = patientMapper.updateEntityFromDTO(existingPatient, updateDTO);

        return patientRepository.save(updatedPatient);
    }

    @Override
    public void deletePatient(Long id) {

    }
}
