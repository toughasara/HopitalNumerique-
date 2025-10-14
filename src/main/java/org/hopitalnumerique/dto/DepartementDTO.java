package org.hopitalnumerique.dto;

import java.util.ArrayList;
import java.util.List;

public class DepartementDTO {
    private Long id;
    private String nom;

    public DepartementDTO() {
    }

    public DepartementDTO(String nom) {
        this.nom = nom;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

}