package com.gestionstock.entities;

import jakarta.persistence.*;
import java.io.Serializable;
import java.time.LocalDateTime;

@Entity
@Table(name = "mouvement_stock")
public class MouvementStock implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 10)
    private String type; // "ENTREE" ou "SORTIE"

    @Column(nullable = false)
    private int quantite;

    @Column(name = "date_mouvement", updatable = false)
    private LocalDateTime dateMouvement;

    @ManyToOne
    @JoinColumn(name = "produit_id", nullable = false)
    private Produit produit;

    // Appelé automatiquement avant chaque persist()
    @PrePersist
    public void avantPersistance() {
        dateMouvement = LocalDateTime.now();
    }

    // Constructeur vide obligatoire pour JPA
    public MouvementStock() {}

    public MouvementStock(String type, int quantite, Produit produit) {
        this.type = type;
        this.quantite = quantite;
        this.produit = produit;
    }

    // Getters et Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public int getQuantite() { return quantite; }
    public void setQuantite(int quantite) { this.quantite = quantite; }

    public LocalDateTime getDateMouvement() { return dateMouvement; }
    public void setDateMouvement(LocalDateTime dateMouvement) {
        this.dateMouvement = dateMouvement;
    }

    public Produit getProduit() { return produit; }
    public void setProduit(Produit produit) { this.produit = produit; }

    @Override
    public String toString() {
        return "MouvementStock{id=" + id + ", type='" + type +
                "', quantite=" + quantite + "}";
    }
}