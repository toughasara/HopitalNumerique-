package org.hopitalnumerique.mapper;

import org.hopitalnumerique.dto.DepartementDTO;
import org.hopitalnumerique.model.Departement;
import org.hopitalnumerique.model.Docteur;

import java.util.stream.Collectors;

public class DepartementMapper {

    public static DepartementDTO toDto(Departement entity) {
        if (entity == null) {
            return null;
        }

        DepartementDTO dto = new DepartementDTO();
        dto.setId(entity.getId());
        dto.setNom(entity.getNom());

        return dto;
    }

    public static Departement toEntity(DepartementDTO dto) {
        if (dto == null) {
            return null;
        }

        Departement entity = new Departement();
        entity.setId(dto.getId());
        entity.setNom(dto.getNom());
        return entity;
    }
}