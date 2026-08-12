<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Historique du stock</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #0a1628 0%, #1a3a6b 50%, #0d2444 100%);
            min-height: 100vh;
            padding: 30px;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: rgba(255,255,255,0.97);
            border-radius: 20px;
            padding: 35px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.4);
            border-top: 5px solid #1a3a6b;
        }
        h1 {
            color: #0a1628;
            font-size: 2em;
            text-align: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 3px solid #1a3a6b;
            letter-spacing: 2px;
        }
        .nav {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            justify-content: center;
            margin-bottom: 30px;
        }
        .btn {
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            font-size: 14px;
            letter-spacing: 1px;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            cursor: pointer;
            display: inline-block;
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }
        .btn-vert { background: #1a3a6b; color: white; border-color: #0d2444; }
        .btn-bleu { background: #1565C0; color: white; border-color: #0d47a1; }
        .btn-orange { background: #E65100; color: white; border-color: #BF360C; }
        .btn-rouge { background: #B71C1C; color: white; border-color: #7f0000; }
        .btn-violet { background: #4A148C; color: white; border-color: #2D0048; }
        .btn-gris { background: #9E9E9E; color: white; border-color: #757575; cursor: not-allowed; display: inline-block; }
        .info-produit {
            background: #f0f4ff;
            border-radius: 12px;
            padding: 20px 25px;
            margin-bottom: 25px;
            border-left: 5px solid #1a3a6b;
        }
        .info-produit h2 {
            color: #0a1628;
            margin-bottom: 10px;
            letter-spacing: 1px;
        }
        .info-produit p {
            color: #333;
            font-size: 14px;
        }
        .alerte-text { color: #B71C1C; font-weight: bold; }
        .filtre {
            background: #fff;
            border: 2px solid #1a3a6b;
            border-radius: 10px;
            padding: 15px 20px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }
        .filtre strong { color: #1a3a6b; }
        .filtre select {
            padding: 8px 12px;
            border: 2px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.3s;
        }
        .filtre select:focus {
            border-color: #1565C0;
            box-shadow: 0 0 5px rgba(21,101,192,0.3);
        }
        .btn-filtrer {
            background: #1565C0;
            color: white;
            padding: 8px 18px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
        }
        .btn-filtrer:hover {
            background: #0d47a1;
            transform: translateY(-1px);
        }
        h3 {
            color: #0a1628;
            margin-bottom: 15px;
            letter-spacing: 1px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        th {
            background: linear-gradient(135deg, #0a1628, #1a3a6b);
            color: white;
            padding: 14px 12px;
            text-align: left;
            font-size: 13px;
            letter-spacing: 1px;
            text-transform: uppercase;
        }
        td {
            padding: 12px;
            border-bottom: 1px solid #e0e8f0;
            color: #333;
        }
        tr:nth-child(even) { background-color: #f5f8ff; }
        tr:hover { background-color: #e8f0fe; transition: 0.2s; }
        .entree { color: #1a6b1a; font-weight: bold; }
        .sortie { color: #B71C1C; font-weight: bold; }
        .pagination {
            margin-top: 20px;
            display: flex;
            align-items: center;
            gap: 15px;
            justify-content: center;
        }
        .aucun {
            text-align: center;
            color: #666;
            padding: 20px;
            font-style: italic;
        }
    </style>
</head>
<body>
<div class="container">

    <h1>HISTORIQUE DES MOUVEMENTS</h1>

    <div class="nav">
        <a class="btn btn-vert"
           href="${pageContext.request.contextPath}/produits">
            Liste Produits
        </a>
        <a class="btn btn-bleu"
           href="${pageContext.request.contextPath}/mouvements">
            Nouveau Mouvement
        </a>
        <a class="btn btn-orange"
           href="${pageContext.request.contextPath}/categories">
            Gerer Categories
        </a>
        <a class="btn btn-rouge"
           href="${pageContext.request.contextPath}/alertes">
            Alertes
        </a>
        <a class="btn btn-violet"
           href="${pageContext.request.contextPath}/export">
            Export CSV
        </a>
    </div>

    <div class="info-produit">
        <h2>Produit : ${produit.nom}</h2>
        <p>
            <strong>Categorie :</strong> ${produit.categorie.nom} |
            <strong>Prix unitaire :</strong>
            <fmt:formatNumber value="${produit.prixUnitaire}"
                              pattern="#,##0.00"/> FCFA |
            <strong>Quantite en stock :</strong> ${produit.quantiteEnStock}
            <c:if test="${produit.quantiteEnStock <= produit.seuilAlerte}">
                <span class="alerte-text"> Sous le seuil d'alerte !</span>
            </c:if>
        </p>
    </div>

    <div class="filtre">
        <form method="get"
              action="${pageContext.request.contextPath}/mouvements"
              style="display:flex; align-items:center; gap:15px; flex-wrap:wrap;">
            <input type="hidden" name="produitId" value="${produitId}"/>
            <strong>Filtrer par type :</strong>
            <select name="filtre">
                <option value="" ${empty filtre || filtre == '' ? 'selected' : ''}>
                    Tous les mouvements
                </option>
                <option value="ENTREE" ${filtre == 'ENTREE' ? 'selected' : ''}>
                    ENTREE seulement
                </option>
                <option value="SORTIE" ${filtre == 'SORTIE' ? 'selected' : ''}>
                    SORTIE seulement
                </option>
            </select>
            <input type="submit" class="btn-filtrer" value="Filtrer"/>
            <c:if test="${not empty filtre}">
                <a class="btn btn-orange"
                   href="${pageContext.request.contextPath}/mouvements?produitId=${produitId}">
                    Reinitialiser
                </a>
            </c:if>
        </form>
    </div>

    <h3>Historique — Page ${pageActuelle} / ${totalPages}</h3>

    <c:if test="${empty mouvements}">
        <p class="aucun">Aucun mouvement trouve.</p>
    </c:if>

    <c:if test="${not empty mouvements}">
        <table>
            <tr>
                <th>Date</th>
                <th>Type</th>
                <th>Quantite</th>
            </tr>
            <c:forEach var="m" items="${mouvements}">
                <tr>
                    <td>${m.dateMouvement}</td>
                    <td>
                        <c:choose>
                            <c:when test="${m.type == 'ENTREE'}">
                                <span class="entree">ENTREE</span>
                            </c:when>
                            <c:otherwise>
                                <span class="sortie">SORTIE</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>${m.quantite}</td>
                </tr>
            </c:forEach>
        </table>

        <!-- Pagination visible seulement si plus d'une page -->
        <c:if test="${totalPages > 1}">
            <div class="pagination">
                <c:choose>
                    <c:when test="${pageActuelle > 1}">
                        <a class="btn btn-vert"
                           href="${pageContext.request.contextPath}/mouvements?produitId=${produitId}&page=${pageActuelle - 1}&filtre=${filtre}">
                            Precedent
                        </a>
                    </c:when>
                    <c:otherwise>
                        <span class="btn btn-gris">Precedent</span>
                    </c:otherwise>
                </c:choose>

                <strong>Page ${pageActuelle} / ${totalPages}</strong>

                <c:choose>
                    <c:when test="${pageActuelle < totalPages}">
                        <a class="btn btn-vert"
                           href="${pageContext.request.contextPath}/mouvements?produitId=${produitId}&page=${pageActuelle + 1}&filtre=${filtre}">
                            Suivant
                        </a>
                    </c:when>
                    <c:otherwise>
                        <span class="btn btn-gris">Suivant</span>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:if>
    </c:if>

</div>
</body>
</html>