<%@page import="com.todolist.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User user = (User) session.getAttribute("loggedInUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String status = request.getParameter("status");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - My ToDo</title>
    <link rel="icon" href="favicon.png" type="image/png">
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/gh/alpinejs/alpine@v2.x.x/dist/alpine.min.js" defer></script>
</head>
<body class="bg-gray-900 text-gray-200 font-sans antialiased">

    <!-- Navbar -->
    <nav x-data="{ open: false }" class="bg-gray-800 border-b border-gray-700">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-16">
                <div class="flex">
                    <div class="shrink-0 flex items-center">
                        <a href="dashboard.jsp">
                           <h1 class="font-bold text-2xl text-indigo-400">My ToDo</h1>
                        </a>
                    </div>
                    <div class="hidden space-x-8 sm:-my-px sm:ms-10 sm:flex">
                        <a href="dashboard.jsp" class="inline-flex items-center px-1 pt-1 border-b-2 border-transparent text-sm font-medium leading-5 text-gray-300 hover:text-white hover:border-gray-300 focus:outline-none transition duration-150 ease-in-out">
                            Dashboard
                        </a>
                    </div>
                </div>
                
                <!-- User Dropdown -->
                <div class="hidden sm:flex sm:items-center sm:ms-6">
                    <div class="relative" x-data="{ open: false }" @click.away="open = false">
                        <button @click="open = !open" class="inline-flex items-center px-3 py-2 border border-transparent text-sm leading-4 font-medium rounded-md text-gray-300 bg-gray-800 hover:text-white focus:outline-none transition ease-in-out duration-150">
                            <div><%= user.getName() %></div>
                            <div class="ms-1">
                                <svg class="fill-current h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M5.293 7.293a1 1 0 011.414 0L10 10.586l3.293-3.293a1 1 0 111.414 1.414l-4 4a1 1 0 01-1.414 0l-4-4a1 1 0 010-1.414z" clip-rule="evenodd" />
                                </svg>
                            </div>
                        </button>
                        <div x-show="open" class="absolute right-0 z-50 mt-2 w-48 rounded-md shadow-lg origin-top-right" style="display: none;">
                            <div class="rounded-md ring-1 ring-black ring-opacity-5 py-1 bg-gray-700">
                                <form method="POST" action="tasks">
                                    <input type="hidden" name="action" value="logout">
                                    <button type="submit" class="block w-full px-4 py-2 text-start text-sm leading-5 text-gray-300 hover:bg-gray-600 focus:outline-none transition duration-150 ease-in-out">
                                        Log Out
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </nav>

    <header class="bg-gray-800 shadow border-b border-gray-700">
        <div class="max-w-7xl mx-auto py-6 px-4 sm:px-6 lg:px-8">
            <h2 class="font-semibold text-xl text-gray-200 leading-tight">
                Profile
            </h2>
        </div>
    </header>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8 space-y-6">
            
            <!-- NOTIFICATIONS -->
            <% if ("profile_updated".equals(status)) { %>
                <div class="bg-green-600 text-white p-4 rounded-lg shadow-md">Profile information updated successfully.</div>
            <% } else if ("pass_updated".equals(status)) { %>
                <div class="bg-green-600 text-white p-4 rounded-lg shadow-md">Password updated successfully.</div>
            <% } else if ("wrong_current_pass".equals(status)) { %>
                <div class="bg-red-600 text-white p-4 rounded-lg shadow-md">Current password is incorrect.</div>
            <% } else if ("pass_mismatch".equals(status)) { %>
                <div class="bg-red-600 text-white p-4 rounded-lg shadow-md">New password and confirm password do not match.</div>
            <% } else if ("error".equals(status)) { %>
                <div class="bg-red-600 text-white p-4 rounded-lg shadow-md">Something went wrong. Please try again.</div>
            <% } %>

            <!-- 1. UPDATE PROFILE INFO -->
            <div class="p-4 sm:p-8 bg-gray-800 shadow sm:rounded-lg border border-gray-700">
                <div class="max-w-xl">
                    <header>
                        <h2 class="text-lg font-medium text-gray-100">Profile Information</h2>
                        <p class="mt-1 text-sm text-gray-400">Update your account's profile information and email address.</p>
                    </header>

                    <form method="POST" action="profile" class="mt-6 space-y-6">
                        <input type="hidden" name="action" value="update_profile">
                        
                        <div>
                            <label class="block font-medium text-sm text-gray-300" for="name">Name</label>
                            <input class="mt-1 block w-full border-gray-600 bg-gray-900 text-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm p-2" 
                                   id="name" name="name" type="text" value="<%= user.getName() %>" required>
                        </div>

                        <div>
                            <label class="block font-medium text-sm text-gray-300" for="email">Email</label>
                            <input class="mt-1 block w-full border-gray-600 bg-gray-900 text-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm p-2" 
                                   id="email" name="email" type="email" value="<%= user.getEmail() %>" required>
                        </div>

                        <div class="flex items-center gap-4">
                            <button type="submit" class="inline-flex items-center px-4 py-2 bg-gray-200 border border-transparent rounded-md font-semibold text-xs text-gray-800 uppercase tracking-widest hover:bg-white focus:bg-white active:bg-gray-300 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2 transition ease-in-out duration-150">
                                Save
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- 2. UPDATE PASSWORD -->
            <div class="p-4 sm:p-8 bg-gray-800 shadow sm:rounded-lg border border-gray-700">
                <div class="max-w-xl">
                    <header>
                        <h2 class="text-lg font-medium text-gray-100">Update Password</h2>
                        <p class="mt-1 text-sm text-gray-400">Ensure your account is using a long, random password to stay secure.</p>
                    </header>

                    <form method="POST" action="profile" class="mt-6 space-y-6">
                        <input type="hidden" name="action" value="update_password">

                        <div>
                            <label class="block font-medium text-sm text-gray-300" for="current_password">Current Password</label>
                            <input class="mt-1 block w-full border-gray-600 bg-gray-900 text-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm p-2" 
                                   id="current_password" name="current_password" type="password" autocomplete="current-password" required>
                        </div>

                        <div>
                            <label class="block font-medium text-sm text-gray-300" for="new_password">New Password</label>
                            <input class="mt-1 block w-full border-gray-600 bg-gray-900 text-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm p-2" 
                                   id="new_password" name="new_password" type="password" autocomplete="new-password" required>
                        </div>

                        <div>
                            <label class="block font-medium text-sm text-gray-300" for="confirm_password">Confirm Password</label>
                            <input class="mt-1 block w-full border-gray-600 bg-gray-900 text-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm p-2" 
                                   id="confirm_password" name="confirm_password" type="password" autocomplete="new-password" required>
                        </div>

                        <div class="flex items-center gap-4">
                            <button type="submit" class="inline-flex items-center px-4 py-2 bg-gray-200 border border-transparent rounded-md font-semibold text-xs text-gray-800 uppercase tracking-widest hover:bg-white focus:bg-white active:bg-gray-300 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2 transition ease-in-out duration-150">
                                Save
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- 3. DELETE ACCOUNT -->
            <div class="p-4 sm:p-8 bg-gray-800 shadow sm:rounded-lg border border-gray-700">
                <div class="max-w-xl">
                    <header>
                        <h2 class="text-lg font-medium text-gray-100">Delete Account</h2>
                        <p class="mt-1 text-sm text-gray-400">
                            Once your account is deleted, all of its resources and data will be permanently deleted. Before deleting your account, please download any data or information that you wish to retain.
                        </p>
                    </header>
                    
                    <div class="mt-6">
                         <form method="POST" action="profile" onsubmit="return confirm('Are you sure you want to delete your account? This action cannot be undone.');">
                            <input type="hidden" name="action" value="delete_account">
                            <button type="submit" class="inline-flex items-center px-4 py-2 bg-red-600 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-red-500 active:bg-red-700 focus:outline-none focus:ring-2 focus:ring-red-500 focus:ring-offset-2 transition ease-in-out duration-150">
                                DELETE ACCOUNT
                            </button>
                        </form>
                    </div>
                </div>
            </div>

        </div>
    </div>
</body>
</html>