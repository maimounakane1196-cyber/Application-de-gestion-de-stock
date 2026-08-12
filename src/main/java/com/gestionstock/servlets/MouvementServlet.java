package com.gestionstock.servlets;

import com.gestionstock.entities.Produit;
import com.gestionstock.exceptions.StockInsuffisantException;
import com.gestionstock.services.ProduitService;
import com.gestionstock.services.StockService;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/mouvements")
public class MouvementServlet extends HttpServlet {

    @EJB
    private StockService stockService;

    @EJB
    private ProduitService produitService;

    private static final int TAILLE_PAGE = 2;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String produitIdParam = req.getParameter("produitId");

        List<Produit> produits = produitService.listerProduits();
        req.setAttribute("produits", produits);

        if (produitIdParam != null && !produitIdParam.isEmpty()) {
            Long produitId = Long.parseLong(produitIdParam);
            Produit produit = produitService.trouverProduit(produitId);

            // Pagination
            int page = 1;
            String pageParam = req.getParameter("page");
            if (pageParam != null && !pageParam.isEmpty()) {
                page = Integer.parseInt(pageParam);
            }

            // Filtrage
            String filtre = req.getParameter("filtre");
            if (filtre == null) filtre = "";

            long totalMouvements = stockService.compterMouvements(produitId, filtre);
            int totalPages = (int) Math.ceil((double) totalMouvements / TAILLE_PAGE);
            if (totalPages == 0) totalPages = 1;

            req.setAttribute("produit", produit);
            req.setAttribute("mouvements",
                    stockService.listerMouvements(produitId, page, TAILLE_PAGE, filtre));
            req.setAttribute("pageActuelle", page);
            req.setAttribute("totalPages", totalPages);
            req.setAttribute("produitId", produitId);
            req.setAttribute("filtre", filtre);

            req.getRequestDispatcher("/WEB-INF/views/historiqueStock.jsp")
                    .forward(req, resp);
        } else {
            req.getRequestDispatcher("/WEB-INF/views/mouvements.jsp")
                    .forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        Long produitId = Long.parseLong(req.getParameter("produitId"));
        String type = req.getParameter("type");
        int quantite = Integer.parseInt(req.getParameter("quantite"));

        try {
            stockService.enregistrerMouvement(produitId, type, quantite);
            resp.sendRedirect(req.getContextPath() + "/produits");

        } catch (StockInsuffisantException e) {
            List<Produit> produits = produitService.listerProduits();
            req.setAttribute("produits", produits);
            req.setAttribute("erreur", e.getMessage());
            req.setAttribute("produitId", produitId);
            req.setAttribute("type", type);
            req.setAttribute("quantite", quantite);

            req.getRequestDispatcher("/WEB-INF/views/mouvements.jsp")
                    .forward(req, resp);
        }
    }
}