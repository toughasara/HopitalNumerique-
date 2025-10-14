package org.hopitalnumerique.service.imp;

import jakarta.persistence.EntityNotFoundException;
import org.hopitalnumerique.dto.DepartementDTO;
import org.hopitalnumerique.mapper.DepartementMapper;
import org.hopitalnumerique.model.Departement;
import org.hopitalnumerique.repository.DepartementRepository;
import org.hopitalnumerique.repository.DocteurRepository;
import org.hopitalnumerique.repository.imp.DepartementRepositoryImp;
import org.hopitalnumerique.repository.imp.DocteurRepositoryImp;
import org.hopitalnumerique.service.DepartementService;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

public class DepartementServiceImp implements DepartementService {

    private final DepartementRepository departementRepository = new DepartementRepositoryImp();

    @Override
    public Optional<DepartementDTO> findById(Long id) {
        return departementRepository.findById(id)
                .map(DepartementMapper::toDto);
    }

    @Override
    public List<DepartementDTO> findAll() {
        return departementRepository.findAll().stream()
                .map(DepartementMapper::toDto)
                .collect(Collectors.toList());
    }

    @Override
    public void save(DepartementDTO dto) {
        Departement departement = DepartementMapper.toEntity(dto);
        departementRepository.save(departement);
    }

    @Override
    public void delete(Long id) {
        departementRepository.delete(id);
    }
}
