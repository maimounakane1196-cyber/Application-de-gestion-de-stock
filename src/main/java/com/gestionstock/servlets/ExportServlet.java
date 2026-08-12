package com.gestionstock.servlets;

import com.gestionstock.entities.Produit;
import com.gestionstock.services.ProduitService;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/export")
public class ExportServlet extends HttpServlet {

    @EJB
    private ProduitService produitService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Dire au navigateur que c'est un fichier CSV à télécharger
        resp.setContentType("text/csv;charset=UTF-8");
        resp.setHeader("Content-Disposition",
                "attachment; filename=\"inventaire.csv\"");

        List<Produit> produits = produitService.listerProduits();

        PrintWriter writer = resp.getWriter();

        // En-tête du CSV
        writer.println("Nom;Categorie;Prix Unitaire;Quantite en Stock;Seuil Alerte;Statut");

        // Données
        for (Produit p : produits) {
            String statut = p.getQuantiteEnStock() <= p.getSeuilAlerte()
                    ? "ALERTE" : "OK";
            writer.println(
                    p.getNom() + ";" +
                            p.getCategorie().getNom() + ";" +
                            p.getPrixUnitaire() + ";" +
                            p.getQuantiteEnStock() + ";" +
                            p.getSeuilAlerte() + ";" +
                            statut
            );
        }

        writer.flush();
    }
}