package org.hopitalnumerique.service.imp;

import org.hopitalnumerique.dto.DocteurDTO;
import org.hopitalnumerique.mapper.DocteurMapper;
import org.hopitalnumerique.model.Departement;
import org.hopitalnumerique.model.Docteur;
import org.hopitalnumerique.repository.DepartementRepository;
import org.hopitalnumerique.repository.DocteurRepository;
import org.hopitalnumerique.repository.imp.DepartementRepositoryImp;
import org.hopitalnumerique.repository.imp.DocteurRepositoryImp;
import org.hopitalnumerique.service.DocteurService;

import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

public class DocteurServiceImp implements DocteurService {

    public final DocteurRepository docteurRepository = new DocteurRepositoryImp();
    public final DepartementRepository departementRepository = new DepartementRepositoryImp();

    @Override
    public Optional<DocteurDTO> findById(Long id) {
        return docteurRepository.findById(id)
                .map(DocteurMapper::toDto);
    }

    @Override
    public List<DocteurDTO> findAll() {
        try {
            return docteurRepository.findAll().stream()
                    .map(DocteurMapper::toDto)
                    .collect(Collectors.toList());
        } catch (Exception e) {
            System.err.println("Erreur lors du chargement des docteurs: " + e.getMessage());
            e.printStackTrace();
            return List.of();
        }
    }

    @Override
    public void save(DocteurDTO dto) {

        if (dto.getId() == null){
            String password = UUID.randomUUID().toString().substring(0, 8);
            dto.setMotDePasse(password);
        }

        Docteur docteur = DocteurMapper.toEntity(dto);

        if (dto.getDepartementId() != null) {
            Optional<Departement> departement = departementRepository.findById(dto.getDepartementId());
            departement.ifPresent(docteur::setDepartement);
        }

        docteurRepository.save(docteur);
    }

    @Override
    public void delete(Long id) {
        docteurRepository.delete(id);
    }

    @Override
    public Map<Departement, List<Docteur>> getDocteursGroupesParDepartement() {
        return docteurRepository.getDocteursGroupesParDepartement();
    }

    @Override
    public List<DocteurDTO> findByDepartement(Long departementId) {
        List<Docteur> allDocteurs = docteurRepository.findAll();
        return allDocteurs.stream()
                .filter(docteur -> docteur.getDepartement() != null &&
                        docteur.getDepartement().getId().equals(departementId))
                .map(DocteurMapper::toDto)
                .collect(Collectors.toList());
    }

}
