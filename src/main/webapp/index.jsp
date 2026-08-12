<%@ page contentType="text/html;charset=UTF-8" %>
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
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px;
        }
        .container {
            max-width: 600px;
            width: 100%;
            background: rgba(255,255,255,0.97);
            border-radius: 20px;
            padding: 50px 40px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.4),
                        0 0 0 1px rgba(255,255,255,0.1);
            border-top: 5px solid #1a3a6b;
            text-align: center;
        }
        h1 {
            color: #0a1628;
            font-size: 2em;
            margin-bottom: 10px;
            letter-spacing: 2px;
            text-transform: uppercase;
        }
        p {
            color: #555;
            font-size: 15px;
            margin-bottom: 35px;
            letter-spacing: 1px;
        }
        .ligne {
            width: 60px;
            height: 4px;
            background: linear-gradient(135deg, #0a1628, #1a3a6b);
            margin: 15px auto 25px auto;
            border-radius: 2px;
        }
        .nav {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }
        .btn {
            padding: 14px 30px;
            text-decoration: none;
            border-radius: 10px;
            font-weight: bold;
            font-size: 15px;
            letter-spacing: 1px;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }
        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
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
    </style>
</head>
<body>
    <div class="container">
        <h1>Gestion de Stock</h1>
        <div class="ligne"></div>
        <p>Bienvenue dans l'application de gestion de stock</p>
        <div class="nav">
            <a class="btn btn-vert"
               href="${pageContext.request.contextPath}/produits">
                Voir les produits
            </a>
            <a class="btn btn-bleu"
               href="${pageContext.request.contextPath}/mouvements">
                Nouveau mouvement
            </a>
        </div>
    </div>
</body>
</html>