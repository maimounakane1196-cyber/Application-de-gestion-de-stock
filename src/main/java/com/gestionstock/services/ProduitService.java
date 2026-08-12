package com.gestionstock.services;

import com.gestionstock.entities.Categorie;
import com.gestionstock.entities.Produit;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

import java.util.List;

@Stateless
public class ProduitService {

    @PersistenceContext(unitName = "gestionStockPU")
    private EntityManager em;

    // Ajouter un produit
    public void ajouterProduit(Produit produit) {
        em.persist(produit);
    }

    // Modifier un produit
    public void modifierProduit(Produit produit) {
        em.merge(produit);
    }

    // Supprimer un produit
    public void supprimerProduit(Long id) {
        Produit produit = em.find(Produit.class, id);
        if (produit != null) {
            em.remove(produit);
        }
    }

    // Trouver un produit par id
    public Produit trouverProduit(Long id) {
        return em.find(Produit.class, id);
    }

    // Lister tous les produits
    public List<Produit> listerProduits() {
        return em.createQuery(
                "SELECT p FROM Produit p ORDER BY p.nom",
                Produit.class
        ).getResultList();
    }

    // Lister toutes les catégories
    public List<Categorie> listerCategories() {
        return em.createQuery(
                "SELECT c FROM Categorie c ORDER BY c.nom",
                Categorie.class
        ).getResultList();
    }

    // Trouver une catégorie par id
    public Categorie trouverCategorie(Long id) {
        return em.find(Categorie.class, id);
    }

    // Ajouter une catégorie
    public void ajouterCategorie(Categorie categorie) {
        em.persist(categorie);
    }

    // Lister les produits sous leur seuil d'alerte
    public List<Produit> listerProduitsEnAlerte() {
        return em.createQuery(
                "SELECT p FROM Produit p WHERE p.quantiteEnStock <= p.seuilAlerte ORDER BY p.nom",
                Produit.class
        ).getResultList();
    }
}