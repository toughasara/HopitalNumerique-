package org.hopitalnumerique.model;

import jakarta.persistence.*;
import org.hopitalnumerique.model.enums.Role;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "patients")
@PrimaryKeyJoinColumn(name = "personne_id")
public class Patient extends Personne {

    @Column(name = "poids")
    private Double poids;

    @Column(name = "taille")
    private Double taille;

    @OneToMany(mappedBy = "patient", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Consultation> consultations = new ArrayList<>();

    public Patient() {
        super();
        super.setRole(Role.PATIENT);
    }

    public Patient(String nom, String prenom, String email, String motDePasse, Double poids, Double taille) {
        super(nom, prenom, email, motDePasse, Role.PATIENT);
        this.poids = poids;
        this.taille = taille;
    }

    public Double getPoids() {
        return poids;
    }
    public void setPoids(Double poids) {
        this.poids = poids;
    }

    public Double getTaille() {
        return taille;
    }
    public void setTaille(Double taille) {
        this.taille = taille;
    }

    public List<Consultation> getConsultations() {
        return consultations;
    }
    public void setConsultations(List<Consultation> consultations) {
        this.consultations = consultations;
    }

    public void addConsultation(Consultation consultation) {
        consultations.add(consultation);
        consultation.setPatient(this);
    }
}
