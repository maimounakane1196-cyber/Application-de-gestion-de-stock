package com.gestionstock.servlets;

import com.gestionstock.entities.Categorie;
import com.gestionstock.services.ProduitService;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/categories")
public class CategorieServlet extends HttpServlet {

    @EJB
    private ProduitService produitService;

    // Afficher la liste des catégories
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Categorie> categories = produitService.listerCategories();
        req.setAttribute("categories", categories);

        req.getRequestDispatcher("/WEB-INF/views/categories.jsp")
                .forward(req, resp);
    }

    // Ajouter une nouvelle catégorie
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String nom = req.getParameter("nom");
        String description = req.getParameter("description");

        Categorie categorie = new Categorie(nom, description);
        produitService.ajouterCategorie(categorie);

        // Redirect-After-Post
        resp.sendRedirect(req.getContextPath() + "/categories");
    }
}