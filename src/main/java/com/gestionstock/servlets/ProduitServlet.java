package com.gestionstock.servlets;

import com.gestionstock.entities.Categorie;
import com.gestionstock.entities.Produit;
import com.gestionstock.services.ProduitService;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/produits")
public class ProduitServlet extends HttpServlet {

    @EJB
    private ProduitService produitService;

    // Afficher la liste des produits
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Produit> produits = produitService.listerProduits();
        List<Categorie> categories = produitService.listerCategories();

        req.setAttribute("produits", produits);
        req.setAttribute("categories", categories);

        req.getRequestDispatcher("/WEB-INF/views/produits.jsp")
                .forward(req, resp);
    }

    // Ajouter un nouveau produit
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String nom = req.getParameter("nom");
        double prix = Double.parseDouble(req.getParameter("prixUnitaire"));
        int quantite = Integer.parseInt(req.getParameter("quantiteEnStock"));
        int seuil = Integer.parseInt(req.getParameter("seuilAlerte"));
        Long categorieId = Long.parseLong(req.getParameter("categorieId"));

        Categorie categorie = produitService.trouverCategorie(categorieId);

        Produit produit = new Produit(nom, prix, quantite, seuil, categorie);
        produitService.ajouterProduit(produit);

        // Redirect-After-Post
        resp.sendRedirect(req.getContextPath() + "/produits");
    }
}