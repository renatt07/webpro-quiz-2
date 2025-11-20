<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>My To-Do List</title>
        <link rel="icon" href="favicon.png" type="image/png">
        <script src="https://cdn.tailwindcss.com"></script>
    </head>
    <body class="bg-gray-900 text-white font-sans antialiased">
        
        <div class="min-h-screen flex flex-col items-center justify-center p-6">
            <div class="text-center">
                
                <div class="mb-8">
                    <span class="font-bold text-5xl text-indigo-500">
                        My ToDo
                    </span>
                </div>

                <h1 class="text-4xl font-bold text-white">
                    Welcome to My To-Do List Website
                </h1>

                <p class="mt-4 text-lg text-gray-400">
                    Organize all your task here.
                </p>

                <div class="mt-10 flex items-center justify-center space-x-6">
                    <a href="login.jsp" 
                       class="px-8 py-3 bg-indigo-600 rounded-md font-semibold text-white uppercase tracking-widest hover:bg-indigo-500 transition duration-150">
                        Login
                    </a>
                    
                    <a href="register.jsp" 
                       class="px-8 py-3 bg-gray-700 rounded-md font-semibold text-white uppercase tracking-widest hover:bg-gray-600 transition duration-150">
                        Register
                    </a>
                </div>
                
            </div>
        </div>
        
    </body>
</html>