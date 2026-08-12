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
import java.util.List;

@WebServlet("/alertes")
public class AlerteServlet extends HttpServlet {

    @EJB
    private ProduitService produitService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Produit> produitsEnAlerte = produitService.listerProduitsEnAlerte();
        req.setAttribute("produitsEnAlerte", produitsEnAlerte);

        req.getRequestDispatcher("/WEB-INF/views/alerte.jsp")
                .forward(req, resp);
    }
}