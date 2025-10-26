<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>

    <style>
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            display: flex;
            height: 100vh;
            justify-content: center;
            align-items: center;
            margin: 0;
        }
        .login-box {
            background: #ffffffaa;
            backdrop-filter: blur(8px);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0px 4px 30px rgba(0,0,0,0.2);
            width: 320px;
            text-align: center;
        }
        h2 {
            color: #1e3c72;
            margin-bottom: 20px;
        }
        input[type=text], input[type=password] {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #aaa;
            border-radius: 8px;
            outline: none;
            transition: 0.3s;
        }
        input[type=text]:focus, input[type=password]:focus {
            border-color: #1e3c72;
            box-shadow: 0 0 5px #1e3c72;
        }
        input[type=submit], input[type=reset] {
            width: 45%;
            padding: 10px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            color: white;
            transition: 0.3s;
        }
        input[type=submit] {
            background: #1e3c72;
        }
        input[type=reset] {
            background: #cc3333;
        }
        input[type=submit]:hover {
            background: #2a5298;
        }
        input[type=reset]:hover {
            background: #e44c4c;
        }
        .error {
            color: red;
            background: #fff3cd;
            border-radius: 6px;
            padding: 5px;
            margin-bottom: 10px;
            font-style: italic;
        }
        .signup {
            margin-top: 15px;
        }
        .signup a {
            color: #1e3c72;
            text-decoration: none;
            font-weight: bold;
        }
        .signup a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>
    <div class="login-box">
        <h2>Login</h2>
        <p class="error">
            <% Object error = request.getAttribute("loginError"); %>
            <%= (error == null) ? "" : error.toString() %>
        </p>

        <form method="post" action="./LoginServlet">
            <input type="text" name="email" placeholder="Enter Email" required><br>
            <input type="password" name="pass" placeholder="Enter Password" required><br>
            <input type="submit" value="Login">
            <input type="reset" value="Clear">
        </form>

        <div class="signup">
            New User? <a href="Register.html">Sign Up</a>
        </div>
    </div>
</body>
</html>
