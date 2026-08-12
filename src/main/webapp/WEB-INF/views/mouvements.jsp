<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mouvement de Stock</title>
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
        .erreur {
            background: #ffebee;
            border: 2px solid #B71C1C;
            border-radius: 10px;
            padding: 15px 20px;
            margin-bottom: 20px;
            color: #B71C1C;
            font-weight: bold;
            text-align: center;
        }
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
            width: 50%;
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
            width: 180px;
            text-align: right;
            padding-right: 15px;
        }
        .form-table select,
        .form-table input[type="number"] {
            width: 100%;
            padding: 8px 12px;
            border: 2px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.3s;
        }
        .form-table select:focus,
        .form-table input[type="number"]:focus {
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
            margin-top: 10px;
        }
        .btn-submit:hover {
            background: #0d2444;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }
    </style>
</head>
<body>
<div class="container">

    <h1>NOUVEAU MOUVEMENT DE STOCK</h1>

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

    <c:if test="${not empty erreur}">
        <div class="erreur">
            Erreur : ${erreur}
        </div>
    </c:if>

    <div class="form-section">
        <h2>Enregistrer un mouvement</h2>
        <form method="post"
              action="${pageContext.request.contextPath}/mouvements">
            <table class="form-table">
                <tr>
                    <td>Produit :</td>
                    <td>
                        <select name="produitId" required>
                            <c:forEach var="p" items="${produits}">
                                <option value="${p.id}"
                                    ${p.id == produitId ? 'selected' : ''}>
                                    ${p.nom} (stock : ${p.quantiteEnStock})
                                </option>
                            </c:forEach>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Type de mouvement :</td>
                    <td>
                        <select name="type" required>
                            <option value="ENTREE"
                                ${'ENTREE' == type ? 'selected' : ''}>
                                ENTREE
                            </option>
                            <option value="SORTIE"
                                ${'SORTIE' == type ? 'selected' : ''}>
                                SORTIE
                            </option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Quantite :</td>
                    <td>
                        <input type="number" name="quantite" min="1"
                               value="${not empty quantite ? quantite : ''}"
                               required/>
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <input type="submit" class="btn-submit"
                               value="Enregistrer"/>
                    </td>
                </tr>
            </table>
        </form>
    </div>

</div>
</body>
</html>