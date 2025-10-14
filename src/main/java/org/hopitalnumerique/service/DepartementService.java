package org.hopitalnumerique.service;

import org.hopitalnumerique.dto.DepartementDTO;

import java.util.List;
import java.util.Optional;

public interface DepartementService {

    Optional<DepartementDTO> findById(Long id);
    List<DepartementDTO> findAll();
    void save(DepartementDTO entity);
    void delete(Long id);

}
