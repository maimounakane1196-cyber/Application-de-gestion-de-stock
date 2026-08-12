package com.gestionstock.services;

import com.gestionstock.entities.MouvementStock;
import com.gestionstock.entities.Produit;
import com.gestionstock.exceptions.StockInsuffisantException;
import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

import java.util.List;

@Stateless
public class StockService {

    @PersistenceContext(unitName = "gestionStockPU")
    private EntityManager em;

    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    public void enregistrerMouvement(Long produitId,
                                     String type,
                                     int quantite)
            throws StockInsuffisantException {

        Produit produit = em.find(Produit.class, produitId);

        if ("SORTIE".equals(type)) {
            if (produit.getQuantiteEnStock() < quantite) {
                throw new StockInsuffisantException(
                        "Stock insuffisant ! Stock disponible : "
                                + produit.getQuantiteEnStock()
                                + ", quantité demandée : " + quantite
                );
            }
            produit.setQuantiteEnStock(
                    produit.getQuantiteEnStock() - quantite
            );
        } else {
            produit.setQuantiteEnStock(
                    produit.getQuantiteEnStock() + quantite
            );
        }

        em.merge(produit);

        MouvementStock mouvement = new MouvementStock(
                type, quantite, produit
        );
        em.persist(mouvement);
    }

    // Lister les mouvements avec pagination et filtrage
    @TransactionAttribute(TransactionAttributeType.NOT_SUPPORTED)
    public List<MouvementStock> listerMouvements(Long produitId,
                                                 int page,
                                                 int taillePage,
                                                 String filtre) {
        String jpql = "SELECT m FROM MouvementStock m " +
                "WHERE m.produit.id = :produitId ";

        if (filtre != null && !filtre.isEmpty() &&
                (filtre.equals("ENTREE") || filtre.equals("SORTIE"))) {
            jpql += "AND m.type = :filtre ";
        }

        jpql += "ORDER BY m.dateMouvement DESC";

        var query = em.createQuery(jpql, MouvementStock.class)
                .setParameter("produitId", produitId)
                .setFirstResult((page - 1) * taillePage)
                .setMaxResults(taillePage);

        if (filtre != null && !filtre.isEmpty() &&
                (filtre.equals("ENTREE") || filtre.equals("SORTIE"))) {
            query.setParameter("filtre", filtre);
        }

        return query.getResultList();
    }

    // Compter les mouvements avec filtrage
    @TransactionAttribute(TransactionAttributeType.NOT_SUPPORTED)
    public long compterMouvements(Long produitId, String filtre) {
        String jpql = "SELECT COUNT(m) FROM MouvementStock m " +
                "WHERE m.produit.id = :produitId ";

        if (filtre != null && !filtre.isEmpty() &&
                (filtre.equals("ENTREE") || filtre.equals("SORTIE"))) {
            jpql += "AND m.type = :filtre ";
        }

        var query = em.createQuery(jpql, Long.class)
                .setParameter("produitId", produitId);

        if (filtre != null && !filtre.isEmpty() &&
                (filtre.equals("ENTREE") || filtre.equals("SORTIE"))) {
            query.setParameter("filtre", filtre);
        }

        return query.getSingleResult();
    }
}