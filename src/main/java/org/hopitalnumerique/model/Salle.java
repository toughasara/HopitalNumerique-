package org.hopitalnumerique.model;
import jakarta.persistence.*;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "salles")
public class Salle {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nomSalle", nullable = false)
    private String nomSalle;

    @Column(name = "capacite")
    private int capacite;

    @ElementCollection
    @CollectionTable(name = "salle_creneaux", joinColumns = @JoinColumn(name = "salle_id"))
    @Column(name = "creneau_occupe")
    private List<LocalDateTime> creneauxOccupes = new ArrayList<>();

    @OneToMany(mappedBy = "salle", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Consultation> consultations = new ArrayList<>();

    public Salle() {
    }

    public Salle(String nomSalle, int capacite) {
        this.nomSalle = nomSalle;
        this.capacite = capacite;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNomSalle() {
        return nomSalle;
    }

    public void setNomSalle(String nomSalle) {
        this.nomSalle = nomSalle;
    }

    public int getCapacite() {
        return capacite;
    }

    public void setCapacite(int capacite) {
        this.capacite = capacite;
    }

    public List<LocalDateTime> getCreneauxOccupes() {
        return creneauxOccupes;
    }

    public void setCreneauxOccupes(List<LocalDateTime> creneauxOccupes) {
        this.creneauxOccupes = creneauxOccupes;
    }

    public List<Consultation> getConsultations() {
        return consultations;
    }

    public void setConsultations(List<Consultation> consultations) {
        this.consultations = consultations;
    }

    public void addCreneauOccupe(LocalDateTime creneau) {
        this.creneauxOccupes.add(creneau);
    }

    public boolean estDisponible(LocalDateTime creneau) {
        return !this.creneauxOccupes.contains(creneau);
    }

}
