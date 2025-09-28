<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 7/2/2025
  Time: 12:18 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Login Error</title>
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
        .text1{
            font-family: "Segoe UI";
        }

        .text2{
            font-family: "Segoe UI";
            color: green;
        }

    </style>
</head>
<body>

<div class="main-div">
    <div class="lottie-container">
        <dotlottie-wc
                src="https://lottie.host/5dd6f72d-a2a3-4e23-966f-6b60b6a9d3d8/SsrD7FrrAK.lottie"
                style="width: 500px;height: 500px"
                speed="1"
                autoplay
                loop
        ></dotlottie-wc>
    </div>

    <h2 class="text1">${requestScope['jakarta.servlet.error.message']}</h2>

    <a href="${pageContext.request.contextPath}/login.jsp" class="back-to-login text2">Back to Login</a>
</div>




</body>
</html>
