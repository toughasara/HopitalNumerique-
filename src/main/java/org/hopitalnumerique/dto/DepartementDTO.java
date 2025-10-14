package org.hopitalnumerique.dto;

import java.util.ArrayList;
import java.util.List;

public class DepartementDTO {
    private Long id;
    private String nom;
    private String description;
    private List<String> docteursNoms = new ArrayList<>();
    private int nombreDocteurs;

    public DepartementDTO() {
    }

    public DepartementDTO(String nom, String description) {
        this.nom = nom;
        this.description = description;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public List<String> getDocteursNoms() { return docteursNoms; }
    public void setDocteursNoms(List<String> docteursNoms) { this.docteursNoms = docteursNoms; }

    public int getNombreDocteurs() { return nombreDocteurs; }
    public void setNombreDocteurs(int nombreDocteurs) { this.nombreDocteurs = nombreDocteurs; }
}