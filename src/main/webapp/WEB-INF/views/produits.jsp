<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion de Stock</title>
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
            box-shadow: 0 20px 60px rgba(0,0,0,0.4),
                        0 0 0 1px rgba(255,255,255,0.1);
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

        /* Navigation */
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
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .btn-vert {
            background: #1a3a6b;
            color: white;
            border-color: #0d2444;
        }
        .btn-bleu {
            background: #1565C0;
            color: white;
            border-color: #0d47a1;
        }
        .btn-orange {
            background: #E65100;
            color: white;
            border-color: #BF360C;
        }
        .btn-rouge {
            background: #B71C1C;
            color: white;
            border-color: #7f0000;
        }
        .btn-violet {
            background: #4A148C;
            color: white;
            border-color: #2D0048;
        }

        /* Formulaire */
        .form-section {
            background: #f0f4ff;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 30px;
            border-left: 5px solid #1a3a6b;
            text-align: center;
        }

        h2 {
            color: #0a1628;
            font-size: 1.3em;
            margin-bottom: 15px;
            letter-spacing: 1px;
        }

        .form-table {
            width: 60%;
            border-collapse: collapse;
            margin: 0 auto;
        }

        .form-table td {
            padding: 10px;
            border: none;
        }

        .form-table td:first-child {
            font-weight: bold;
            color: #1a3a6b;
            width: 200px;
        }

        .form-table input[type="text"],
        .form-table input[type="number"],
        .form-table select {
            width: 100%;
            padding: 8px 12px;
            border: 2px solid #1a3a6b;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.3s;
        }

        .form-table input:focus,
        .form-table select:focus {
            border-color: #1565C0;
            box-shadow: 0 0 5px rgba(21,101,192,0.3);
        }

        .btn-submit {
            background: #1a3a6b;
            color: white;
            padding: 10px 25px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            letter-spacing: 1px;
            transition: all 0.3s;
        }

        .btn-submit:hover {
            background: #0d2444;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        /* Tableau produits */
        .table-section {
            margin-top: 20px;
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

        .alerte {
            background-color: #ffebee !important;
            border-left: 4px solid #B71C1C;
        }

        .alerte:hover { background-color: #ffcdd2 !important; }

        .btn-historique {
            padding: 6px 14px;
            background: #1565C0;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
            transition: all 0.3s;
        }

        .btn-historique:hover {
            background: #0d47a1;
            transform: translateY(-1px);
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

    <h1>GESTION DE STOCK</h1>

    <!-- Navigation -->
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

    <!-- Formulaire ajout produit -->
    <div class="form-section">
        <h2>Ajouter un produit</h2>
        <form method="post" action="${pageContext.request.contextPath}/produits">
            <table class="form-table">
                <tr>
                    <td>Nom :</td>
                    <td><input type="text" name="nom" required/></td>
                </tr>
                <tr>
                    <td>Prix unitaire :</td>
                    <td><input type="number" name="prixUnitaire"
                               step="0.01" min="0" required/></td>
                </tr>
                <tr>
                    <td>Quantite en stock :</td>
                    <td><input type="number" name="quantiteEnStock"
                               min="0" required/></td>
                </tr>
                <tr>
                    <td>Seuil d'alerte :</td>
                    <td><input type="number" name="seuilAlerte"
                               min="0" required/></td>
                </tr>
                <tr>
                    <td>Categorie :</td>
                    <td>
                        <select name="categorieId" required>
                            <c:forEach var="cat" items="${categories}">
                                <option value="${cat.id}">${cat.nom}</option>
                            </c:forEach>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <input type="submit" class="btn-submit" value="Ajouter"/>
                    </td>
                </tr>
            </table>
        </form>
    </div>

    <!-- Liste des produits -->
    <div class="table-section">
        <h2>Liste des produits</h2>
        <table>
            <tr>
                <th>Nom</th>
                <th>Categorie</th>
                <th>Prix unitaire</th>
                <th>Quantite en stock</th>
                <th>Seuil d'alerte</th>
                <th>Actions</th>
            </tr>
            <c:forEach var="p" items="${produits}">
                <tr class="${p.quantiteEnStock <= p.seuilAlerte ? 'alerte' : ''}">
                    <td><strong>${p.nom}</strong></td>
                    <td>${p.categorie.nom}</td>
                    <td><fmt:formatNumber value="${p.prixUnitaire}"
                                          pattern="#,##0.00"/> FCFA</td>
                    <td>${p.quantiteEnStock}</td>
                    <td>${p.seuilAlerte}</td>
                    <td>
                        <a class="btn-historique"
                           href="${pageContext.request.contextPath}/mouvements?produitId=${p.id}">
                            Historique
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </table>
        <c:if test="${empty produits}">
            <p class="aucun">Aucun produit enregistre.</p>
        </c:if>
    </div>

</div>
</body>
</html>