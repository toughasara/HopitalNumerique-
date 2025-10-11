package org.hopitalnumerique.model;
import jakarta.persistence.*;
import org.hopitalnumerique.model.enums.Role;

@Entity
@Inheritance(strategy = InheritanceType.JOINED)
@Table(name = "personnes")
public class Personne {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    protected Long id;

    @Column(name = "nom", nullable = false, length = 100)
    protected String nom;

    @Column(name = "prenom", nullable = false, length = 100)
    protected String prenom;

    @Column(name = "email", unique = true, nullable = false)
    protected String email;

    @Column(name = "mot_de_passe", nullable = false)
    protected String motDePasse;

    @Enumerated(EnumType.STRING)
    @Column(name = "role", nullable = false)
    protected Role role;

    public Personne(){}

    public Personne(String nom, String prenom, String email, String motDePasse, Role role) {
        this.nom = nom;
        this.prenom = prenom;
        this.email = email;
        this.motDePasse = motDePasse;
        this.role = role;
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

    public String getPrenom() {
        return prenom;
    }
    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }

    public String getMotDePasse() {
        return motDePasse;
    }
    public void setMotDePasse(String motDePasse) {
        this.motDePasse = motDePasse;
    }

    public Role getRole() { return role; }
    public void setRole(Role role) { this.role = role; }

    public boolean estAdmin() {
        return this.role == Role.ADMIN;
    }

    public boolean estDocteur() {
        return this.role == Role.DOCTEUR;
    }

    public boolean estPatient() {
        return this.role == Role.PATIENT;
    }
}
