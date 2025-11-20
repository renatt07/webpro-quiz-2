<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login - My ToDo</title>
        <link rel="icon" href="favicon.png" type="image/png">
        <script src="https://cdn.tailwindcss.com"></script>
    </head>
    <body class="bg-gray-900 text-gray-200 font-sans antialiased">
        
        <div class="min-h-screen flex flex-col sm:justify-center items-center pt-6 sm:pt-0">
            
            <div class="text-center mb-6">
                <h1 class="font-bold text-4xl text-indigo-500">
                    My ToDo
                </h1>
            </div>

            <div class="w-full sm:max-w-md px-6 py-8 bg-gray-800 shadow-lg overflow-hidden sm:rounded-lg border border-gray-700">
                
                <%-- Pesan Sukses/Gagal Register --%>
                <% 
                    String status = request.getParameter("status");
                    if (status != null) {
                        if (status.equals("sukses")) {
                %>
                            <div class="bg-green-500 text-white p-3 rounded-md mb-4">
                                Registration success! Please login.
                            </div>
                <%      } else if (status.equals("gagal")) { %>
                            <div class="bg-red-500 text-white p-3 rounded-md mb-4">
                                Registration failed! Try again.
                            </div>
                <%      } else if (status.equals("login_gagal")) { %>
                            <div class="bg-red-500 text-white p-3 rounded-md mb-4">
                                Wrong email or password!
                            </div>
                <%      } else if (status.equals("auth_required")) { %>
                            <div class="bg-yellow-500 text-white p-3 rounded-md mb-4">
                                Please login to access the page.
                            </div>
                <%      }
                    }
                %>
                
                <form method="POST" action="${pageContext.request.contextPath}/login">
                    
                    <div class="mb-4">
                        <label class="block font-medium text-sm text-gray-300 mb-1">Email</label>
                        <input type="email" name="email" required 
                               class="w-full rounded-md shadow-sm border-gray-600 bg-gray-700 text-gray-200 focus:border-indigo-500 focus:ring focus:ring-indigo-500 focus:ring-opacity-50 p-2">
                    </div>

                    <div class="mb-4">
                        <label class="block font-medium text-sm text-gray-300 mb-1">Password</label>
                        <input type="password" name="password" required 
                               class="w-full rounded-md shadow-sm border-gray-600 bg-gray-700 text-gray-200 focus:border-indigo-500 focus:ring focus:ring-indigo-500 focus:ring-opacity-50 p-2">
                    </div>

                    <div class="flex items-center justify-between mt-6">
                        <div class="flex items-center">
                            <input type="checkbox" name="remember" id="remember" 
                                   class="rounded border-gray-600 text-indigo-600 shadow-sm focus:border-indigo-300 focus:ring focus:ring-indigo-200 focus:ring-opacity-50 bg-gray-700">
                            <label for="remember" class="ml-2 text-sm text-gray-400">Remember me</label>
                        </div>
                        
                        <a href="#" class="underline text-sm text-gray-400 hover:text-gray-100">
                            Forgot your password?
                        </a>
                    </div>
                        
                    <div class="flex items-center justify-end mt-6">
                        <a href="register.jsp" class="underline text-sm text-gray-400 hover:text-gray-100 mr-4">
                            Don't have an account yet?
                        </a>
                        <button type="submit" class="inline-flex items-center px-4 py-2 bg-indigo-600 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-indigo-500 active:bg-indigo-700 focus:outline-none focus:border-indigo-700 focus:ring ring-indigo-300 disabled:opacity-25 transition ease-in-out duration-150">
                            Login
                        </button>
                    </div>
                </form>
                
            </div>
        </div>
        
    </body>
</html>