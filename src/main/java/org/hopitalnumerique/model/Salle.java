package org.hopitalnumerique.model;
import jakarta.persistence.*;
import org.hopitalnumerique.model.enums.Statut;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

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

    public List<Consultation> getConsultations() {
        return consultations;
    }

    public void setConsultations(List<Consultation> consultations) {
        this.consultations = consultations;
    }

    public boolean estDisponible(LocalDate date, LocalTime heure) {
        return consultations.stream()
                .noneMatch(consultation ->
                        consultation.getDate().equals(date) &&
                                consultation.getHeure().equals(heure) &&
                                consultation.getStatut() != Statut.ANNULEE
                );
    }

    public List<LocalDateTime> getCreneauxOccupes() {
        return consultations.stream()
                .filter(consultation -> consultation.getStatut() != Statut.ANNULEE)
                .map(consultation -> LocalDateTime.of(
                        consultation.getDate(),
                        consultation.getHeure()
                ))
                .collect(Collectors.toList());
    }

}
