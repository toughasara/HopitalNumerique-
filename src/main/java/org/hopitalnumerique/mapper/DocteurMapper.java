package org.hopitalnumerique.mapper;

import org.hopitalnumerique.dto.DocteurDTO;
import org.hopitalnumerique.model.Docteur;

public class DocteurMapper {

    public static DocteurDTO toDto(Docteur entity) {
        if (entity == null) {
            return null;
        }

        DocteurDTO dto = new DocteurDTO();
        dto.setId(entity.getId());
        dto.setNom(entity.getNom());
        dto.setPrenom(entity.getPrenom());
        dto.setEmail(entity.getEmail());
        dto.setSpecialite(entity.getSpecialite());

        if (entity.getDepartement() != null) {
            dto.setDepartementId(entity.getDepartement().getId());
            dto.setDepartementNom(entity.getDepartement().getNom());
        }

        return dto;
    }

    public static Docteur toEntity(DocteurDTO dto) {
        if (dto == null) {
            return null;
        }

        Docteur entity = new Docteur();
        entity.setId(dto.getId());
        entity.setNom(dto.getNom());
        entity.setPrenom(dto.getPrenom());
        entity.setEmail(dto.getEmail());
        entity.setSpecialite(dto.getSpecialite());

        return entity;
    }
}