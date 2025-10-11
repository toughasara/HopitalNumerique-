package org.hopitalnumerique.model;
import jakarta.persistence.*;
import org.hopitalnumerique.model.enums.Role;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "docteurs")
@PrimaryKeyJoinColumn(name = "personne_id")
public class Docteur extends Personne {

    @Column(name = "specialite", nullable = false)
    private String specialite;

    @OneToMany(mappedBy = "docteur", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Consultation> consultations = new ArrayList<>();

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "departement_id")
    private Departement departement;

    public Docteur() {
        super.setRole(Role.DOCTEUR);
    }

    public Docteur(String nom, String prenom, String email, String motDePasse, String specialite) {
        super(nom, prenom, email, motDePasse, Role.DOCTEUR);
        this.specialite = specialite;
    }

    public String getSpecialite() {
        return specialite;
    }
    public void setSpecialite(String specialite) {
        this.specialite = specialite;
    }

    public Departement getDepartement() { return departement; }
    public void setDepartement(Departement departement) { this.departement = departement; }

    public List<Consultation> getConsultations() { return consultations; }
    public void setConsultations(List<Consultation> consultations) { this.consultations = consultations; }

    public void addConsultation(Consultation consultation) {
        consultations.add(consultation);
        consultation.setDocteur(this);
    }
}
