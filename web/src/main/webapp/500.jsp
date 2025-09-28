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
                src="https://lottie.host/3b7c2913-cec7-4ecd-8241-652b28748408/qGEAuaQtpj.lottie"
                style="width: 300px;height: 300px"
                speed="1"
                autoplay
                loop
        ></dotlottie-wc>

    </div>

    <h2 class="text1">Internal Server Error</h2>
    <p>Oops! Something went wrong on our side. Please try again later.</p>

</div>

</body>
</html>