<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>National Bank | Login</title>
    <script
            src="https://unpkg.com/@lottiefiles/dotlottie-wc@0.6.2/dist/dotlottie-wc.js"
            type="module"
    ></script>
    <style>
        /* Custom styles for the Inter font */
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f3f4f6; /* bg-gray-100 */
            min-height: 100vh; /* min-h-screen */
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 1rem; /* p-4 */
        }

        /* Header Section */
        .header {
            width: 100%; /* w-full */
            background-color: #1d4ed8; /* bg-blue-700 */
            color: white; /* text-white */
            padding-top: 1rem; /* py-4 */
            padding-bottom: 1rem; /* py-4 */
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06); /* shadow-md */
            margin-bottom: 2rem; /* mb-8 */
        }

        .header .container {
            max-width: 1280px; /* mx-auto equivalent for larger screens, but text-center is key here */
            margin-left: auto;
            margin-right: auto;
            text-align: center;
        }

        .header h1 {
            font-size: 1.875rem; /* text-3xl */
            font-weight: 700; /* font-bold */
        }

        .lottie-container {
            width: 400px;
            display: flex;
            justify-content: center;
            align-items: start;
        }

        /* Login Form Container */
        .login-container {
            background-color: white; /* bg-white */
            padding: 2rem; /* p-8 */
            border-radius: 0.5rem; /* rounded-lg */
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04); /* shadow-xl */
            width: 100%; /* w-full */
            max-width: 28rem; /* max-w-md */
        }

        .login-container h2 {
            font-size: 1.5rem; /* text-2xl */
            font-weight: 600; /* font-semibold */
            text-align: center; /* text-center */
            margin-bottom: 1.5rem; /* mb-6 */
            color: #1f2937; /* text-gray-800 */
        }

        .form-group {
            margin-bottom: 1.5rem; /* space-y-6 equivalent for direct children divs */
        }

        .form-group label {
            display: block; /* block */
            font-size: 0.875rem; /* text-sm */
            font-weight: 500; /* font-medium */
            color: #374151; /* text-gray-700 */
            margin-bottom: 0.25rem; /* mb-1 */
        }

        .form-group input[type="text"],
        .form-group input[type="password"] {
            margin-top: 0.25rem; /* mt-1 */
            display: block; /* block */
            width: 92%; /* w-full */
            padding: 0.5rem 1rem; /* px-4 py-2 */
            border: 1px solid #d1d5db; /* border border-gray-300 */
            border-radius: 0.375rem; /* rounded-md */
            box-shadow: 0 1px 2px 0 rgba(0, 0, 0, 0.05); /* shadow-sm */
            font-size: 0.875rem; /* sm:text-sm */
        }

        .form-group input[type="email"]:focus,
        .form-group input[type="password"]:focus {
            outline: 2px solid transparent; /* focus:outline-none */
            outline-offset: 2px; /* focus:ring-offset-2 */
            box-shadow: 0 0 0 2px #bfdbfe, 0 0 0 2px #3b82f6; /* focus:ring-blue-500 focus:border-blue-500 */
            border-color: #3b82f6; /* focus:border-blue-500 */
        }

        .submit-button {
            width: 100%; /* w-full */
            display: flex;
            justify-content: center; /* justify-center */
            padding-top: 0.5rem; /* py-2 */
            padding-bottom: 0.5rem; /* py-2 */
            padding-left: 1rem; /* px-4 */
            padding-right: 1rem; /* px-4 */
            border: 1px solid transparent; /* border border-transparent */
            border-radius: 0.375rem; /* rounded-md */
            box-shadow: 0 1px 2px 0 rgba(0, 0, 0, 0.05); /* shadow-sm */
            font-size: 1.125rem; /* text-lg */
            font-weight: 500; /* font-medium */
            color: white; /* text-white */
            background-color: #16a34a; /* bg-green-600 */
            transition-property: background-color, border-color, color, fill, stroke, opacity, box-shadow, transform, filter, backdrop-filter; /* transition */
            transition-duration: 150ms; /* duration-150 */
            transition-timing-function: cubic-bezier(0.4, 0, 0.2, 1); /* ease-in-out */
        }

        .submit-button:hover {
            background-color: #15803d; /* hover:bg-green-700 */
        }

        .submit-button:focus {
            outline: 2px solid transparent; /* focus:outline-none */
            outline-offset: 2px; /* focus:ring-offset-2 */
            box-shadow: 0 0 0 2px #bfdbfe, 0 0 0 2px #22c55e; /* focus:ring-green-500 */
        }
    </style>
</head>
<body>
<!-- Header Section (Mimicking the dashboard header) -->


<!-- Login Form Container -->
<div class="login-container">

    <div class="lottie-container">
    <dotlottie-wc
            src="https://lottie.host/7c60b36c-4452-441b-a282-82aa681457ff/EvyiGHcP7B.lottie"
            style="width: 300px;height: 300px;"
            speed="1"
            autoplay
            loop
    ></dotlottie-wc>
    </div>


    <h2>Log In</h2>
    <form method="POST" action="${pageContext.request.contextPath}/login">
        <div class="form-group">
            <label for="username">Username</label>
            <input
                    type="text"
                    id="username"
                    name="username"
                    required
                    placeholder="Enter your username"
            />
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input
                    type="password"
                    id="password"
                    name="password"
                    required
                    placeholder="Enter your password"
            />
        </div>
        <div class="form-group">
            <button type="submit" class="submit-button">
                Login
            </button>
        </div>
    </form>
</div>
</body>
</html>