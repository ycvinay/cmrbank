<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bank</title>
    <link rel="stylesheet" href="style.css">
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #ECF0F1;
            margin: 0;
            padding: 0;
            color: #333;
            
            height: 100vh; /* Full viewport height */
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .container {
            width: 90%;
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        header {
            background: #2C3E50;
            color: #ecf0f1;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        header h1 {
            margin: 0;
            font-size: 32px;
        }

        blockquote.quote {
            font-style: italic;
            color: #7f8c8d;
            padding: 20px;
            border-left: 5px solid #2C3E50;
            margin: 20px 0;
            font-size: 24px;
            line-height: 1.5;
        }

        .button-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 15px; /* Space between buttons */
        }

        .button {
            background: #2C3E50;
            color: #fff;
            border: none;
            padding: 15px 30px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 18px;
            text-decoration: none;
            transition: background 0.3s ease, transform 0.3s ease;
            display: inline-block;
        }

        .button:hover {
            background: #34495E;
            transform: scale(1.05);
        }

        .button:active {
            background: #1a252f;
        }

        @media (max-width: 600px) {
            .button-container {
                flex-direction: column;
                align-items: center;
            }
            .button {
                width: 100%;
                padding: 15px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>CMR Bank</h1>
        </header>
        <main>
            <blockquote class="quote">
                "Your partner in financial success and security..."
            </blockquote>
            <div class="button-container">
                <a href="register.jsp" class="button">Create a New Account</a>
                <a href="login.jsp" class="button">Login</a>
            </div>
        </main>
    </div>
</body>
</html>
