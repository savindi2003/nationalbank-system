<%@ page import="javax.naming.NamingException" %>
<%@ page import="javax.naming.InitialContext" %>

<%@ page import="java.util.List" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>National Bank - Core Banking System</title>
    <script
            src="https://unpkg.com/@lottiefiles/dotlottie-wc@0.6.2/dist/dotlottie-wc.js"
            type="module"
    ></script>
    <link rel="stylesheet" href="css/style.css"/>
    <style>
        .main-div{
            width: 100%;
            height: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;

        }
        .lottie-container {
            width: 600px;
            display: flex;
            justify-content: center;
            align-items: start;
        }
        h1 {
            margin-top: 20px;
            font-size: 32px;
            color: #0b5394;
            letter-spacing: 2px;
        }

        .button-group {
            margin-top: 30px;
            display: flex;
            gap: 20px;
        }

        a {
            display: inline-block;
            padding: 12px 24px;
            text-decoration: none;
            background: #0b5394;
            color: #fff;
            border-radius: 4px;
            transition: background 0.3s ease, transform 0.2s ease;
        }

        a:hover {
            background: #073763;
            transform: translateY(-2px);
        }

    </style>
</head>
<body>

<div class="main-div">
    <div class="lottie-container">
        <dotlottie-wc
                src="https://lottie.host/e8284980-19f3-41da-adde-5ddaa779e286/DZV9WsG484.lottie"
                style="width: 300px;height: 300px"
                speed="1"
                autoplay
                loop
        ></dotlottie-wc>
    </div>

    <h1>NATION BANK</h1>

    <div class="button-group">
        <c:if test="${empty pageContext.request.userPrincipal}">
            <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
        </c:if>
        <c:if test="${not empty pageContext.request.userPrincipal}">
            <a href="${pageContext.request.contextPath}/logout">Log out</a>
        </c:if>
    </div>
</div>

</body>
</html>
