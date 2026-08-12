<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Categories</title>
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

        .form-table input[type="text"] {
            width: 100%;
            padding: 8px 12px;
            border: 2px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.3s;
        }

        .form-table input[type="text"]:focus {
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

    <h1>GESTION DES CATEGORIES</h1>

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

    <div class="form-section">
        <h2>Ajouter une categorie</h2>
        <form method="post"
              action="${pageContext.request.contextPath}/categories">
            <table class="form-table">
                <tr>
                    <td>Nom :</td>
                    <td><input type="text" name="nom" required/></td>
                </tr>
                <tr>
                    <td>Description :</td>
                    <td><input type="text" name="description"/></td>
                </tr>
                <tr>
                    <td colspan="2">
                        <input type="submit" class="btn-submit" value="Ajouter"/>
                    </td>
                </tr>
            </table>
        </form>
    </div>

    <h2>Liste des categories</h2>

    <c:if test="${empty categories}">
        <p class="aucun">Aucune categorie enregistree.</p>
    </c:if>

    <c:if test="${not empty categories}">
        <table>
            <tr>
                <th>Nom</th>
                <th>Description</th>
            </tr>
            <c:forEach var="cat" items="${categories}">
                <tr>
                    <td><strong>${cat.nom}</strong></td>
                    <td>${cat.description}</td>
                </tr>
            </c:forEach>
        </table>
    </c:if>

</div>
</body>
</html>