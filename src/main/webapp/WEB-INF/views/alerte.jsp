<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Alertes de reapprovisionnement</title>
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
            border-top: 5px solid #B71C1C;
        }
        h1 {
            color: #B71C1C;
            font-size: 2em;
            text-align: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 3px solid #B71C1C;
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
        .succes {
            background: #e8f5e9;
            border: 2px solid #2E7D32;
            border-radius: 10px;
            padding: 15px 20px;
            margin-bottom: 20px;
            color: #2E7D32;
            font-weight: bold;
            text-align: center;
            font-size: 16px;
        }
        .alerte-msg {
            background: #ffebee;
            border: 2px solid #B71C1C;
            border-radius: 10px;
            padding: 15px 20px;
            margin-bottom: 20px;
            color: #B71C1C;
            font-weight: bold;
            text-align: center;
            font-size: 16px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        th {
            background: linear-gradient(135deg, #7f0000, #B71C1C);
            color: white;
            padding: 14px 12px;
            text-align: left;
            font-size: 13px;
            letter-spacing: 1px;
            text-transform: uppercase;
        }
        td {
            padding: 12px;
            border-bottom: 1px solid #ffcdd2;
            color: #333;
        }
        tr { background-color: #fff8f8; }
        tr:nth-child(even) { background-color: #ffebee; }
        tr:hover { background-color: #ffcdd2; transition: 0.2s; }
        .stock-critique { color: #B71C1C; font-weight: bold; font-size: 16px; }
        .btn-action {
            padding: 6px 14px;
            text-decoration: none;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
            transition: all 0.3s;
            display: inline-block;
            margin: 2px;
        }
        .btn-action:hover {
            transform: translateY(-1px);
            box-shadow: 0 3px 10px rgba(0,0,0,0.2);
        }
        .btn-historique { background: #1565C0; color: white; }
        .btn-reappro { background: #1a3a6b; color: white; }
    </style>
</head>
<body>
<div class="container">

    <h1>ALERTES DE REAPPROVISIONNEMENT</h1>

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

    <c:if test="${empty produitsEnAlerte}">
        <div class="succes">
            Aucun produit en alerte — tous les stocks sont suffisants !
        </div>
    </c:if>

    <c:if test="${not empty produitsEnAlerte}">
        <div class="alerte-msg">
            Produits necessitant un reapprovisionnement !
        </div>
        <table>
            <tr>
                <th>Produit</th>
                <th>Categorie</th>
                <th>Stock actuel</th>
                <th>Seuil d'alerte</th>
                <th>Actions</th>
            </tr>
            <c:forEach var="p" items="${produitsEnAlerte}">
                <tr>
                    <td><strong>${p.nom}</strong></td>
                    <td>${p.categorie.nom}</td>
                    <td class="stock-critique">${p.quantiteEnStock}</td>
                    <td>${p.seuilAlerte}</td>
                    <td>
                        <a class="btn-action btn-historique"
                           href="${pageContext.request.contextPath}/mouvements?produitId=${p.id}">
                            Historique
                        </a>
                        <a class="btn-action btn-reappro"
                           href="${pageContext.request.contextPath}/mouvements">
                            Reapprovisionner
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:if>

</div>
</body>
</html>