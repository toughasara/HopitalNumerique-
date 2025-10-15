package org.hopitalnumerique.mapper;

import org.hibernate.Hibernate;
import org.hopitalnumerique.dto.DocteurDTO;
import org.hopitalnumerique.model.Docteur;
import org.hopitalnumerique.util.PasswordUtil;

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

        try {
            if (entity.getDepartement() != null && Hibernate.isInitialized(entity.getDepartement())) {
                dto.setDepartementId(entity.getDepartement().getId());
                dto.setDepartementNom(entity.getDepartement().getNom());
            }
        } catch (Exception e) {
            System.err.println("Département non accessible pour le docteur " + entity.getId());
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
        entity.setMotDePasse(PasswordUtil.hashPassword(dto.getMotDePasse()));
        entity.setSpecialite(dto.getSpecialite());

        return entity;
    }
}