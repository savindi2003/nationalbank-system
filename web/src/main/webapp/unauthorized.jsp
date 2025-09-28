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
                src="https://lottie.host/ab468603-8aff-4c46-b927-fc402d1a3cb5/KBwxXzslZg.lottie"
                style="width: 300px;height: 300px"
                speed="1"
                autoplay
                loop
        ></dotlottie-wc>
    </div>

    <h2 class="text1">Unauthorized</h2>

    <p>You are not authorized to view this page. Please login with valid credentials.</p>

    <a href="javascript:history.back()" class="back-to-login text2">Back to Page</a>
</div>

</body>
</html>
