<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="com.todolist.dao.TaskDAO"%>
<%@page import="com.todolist.model.Task"%>
<%@page import="com.todolist.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User user = (User) session.getAttribute("loggedInUser");
    if (user == null) {
        response.sendRedirect("login.jsp?status=auth_required");
        return;
    }

    TaskDAO dao = new TaskDAO();
    List<Task> allTasks = dao.getAllTasks(user.getId());
    
    int remaining = 0;
    for(Task t : allTasks) {
        if(!t.isComplete()) remaining++;
    }

    String filter = request.getParameter("filter");
    if (filter == null) filter = "all";

    List<Task> tasks = new ArrayList<>();
    for (Task t : allTasks) {
        if (filter.equals("all")) {
            tasks.add(t);
        } else if (filter.equals("active")) {
            if (!t.isComplete()) tasks.add(t);
        } else if (filter.equals("completed")) {
            if (t.isComplete()) tasks.add(t);
        }
    }

    String status = request.getParameter("status");
    String notifMessage = null;
    String notifColor = "bg-green-600";

    if ("task_added".equals(status)) {
        notifMessage = "New task has been added successfully.";
    } else if ("task_deleted".equals(status)) {
        notifMessage = "The task has been deleted.";
    } else if ("tasks_cleared".equals(status)) {
        notifMessage = "All completed tasks have been cleared.";
    } else if ("no_tasks_cleared".equals(status)) {
        notifMessage = "No completed tasks to clear.";
        notifColor = "bg-yellow-600";
    } else if ("error".equals(status)) {
        notifMessage = "Something went wrong. Please try again.";
        notifColor = "bg-red-600";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard - My ToDo</title>
    <link rel="icon" href="favicon.png" type="image/png">
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/gh/alpinejs/alpine@v2.x.x/dist/alpine.min.js" defer></script>
</head>
<body class="font-sans antialiased bg-gray-900">
    
    <!-- Navbar -->
    <nav x-data="{ open: false }" class="bg-gray-800 border-b border-gray-700">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <!-- NOTIFIKASI ALERT -->
            <% if (notifMessage != null) { %>
            <div x-data="{ show: true }" x-show="show" x-init="setTimeout(() => show = false, 3000)" 
                 class="<%= notifColor %> text-white px-4 py-3 rounded relative mb-6 shadow-md transition duration-500 ease-in-out transform hover:-translate-y-1 hover:scale-102">
                <span class="block sm:inline font-medium"><%= notifMessage %></span>
                <span class="absolute top-0 bottom-0 right-0 px-4 py-3" @click="show = false">
                    <svg class="fill-current h-6 w-6 text-white opacity-75 hover:opacity-100 cursor-pointer" role="button" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20">
                        <title>Close</title>
                        <path d="M14.348 14.849a1.2 1.2 0 0 1-1.697 0L10 11.819l-2.651 3.029a1.2 1.2 0 1 1-1.697-1.697l2.758-3.15-2.759-3.152a1.2 1.2 0 1 1 1.697-1.697L10 8.183l2.651-3.031a1.2 1.2 0 1 1 1.697 1.697l-2.758 3.152 2.758 3.15a1.2 1.2 0 0 1 0 1.698z"/>
                    </svg>
                </span>
            </div>
            <% } %>
            <div class="flex justify-between h-16">
                <div class="flex">
                    <div class="shrink-0 flex items-center">
                        <a href="dashboard.jsp">
                           <img src="notes.png" alt="Logo" class="h-10 w-auto mr-3">
                        </a>
                    </div>
                    <div class="hidden space-x-8 sm:-my-px sm:ms-10 sm:flex">
                        <a href="dashboard.jsp" class="inline-flex items-center px-1 pt-1 border-b-2 border-indigo-400 text-sm font-bold leading-5 text-white focus:outline-none transition duration-150 ease-in-out">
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
                                <a href="profile.jsp" class="block px-4 py-2 text-sm text-gray-300 hover:bg-gray-600 transition duration-150 ease-in-out">
                                    Profile
                                </a>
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
                My To-Do List
            </h2>
        </div>
    </header>

    <div class="py-12">
        <div class="max-w-3xl mx-auto sm:px-6 lg:px-8">
            
            <!-- Form Input Task -->
            <div class="bg-gray-800 overflow-hidden shadow-sm sm:rounded-lg mb-6 border border-gray-700">
                <div class="p-6">
                    <form action="tasks" method="POST">
                        <input type="hidden" name="action" value="add">
                        <label for="title" class="sr-only">New Task</label>
                        <div class="flex">
                            <input type="text" name="title" placeholder="What needs to be done?" 
                                   class="flex-grow rounded-l-md border-gray-600 bg-gray-700 text-gray-200 placeholder-gray-400 focus:border-indigo-500 focus:ring-indigo-500 shadow-sm p-3" required>
                            <button type="submit" class="px-6 py-2 bg-indigo-600 border border-transparent rounded-r-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-indigo-500 active:bg-indigo-700 transition">
                                ADD TASK
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- List Task -->
            <div class="bg-gray-800 overflow-hidden shadow-sm sm:rounded-lg border border-gray-700">
                <div class="divide-y divide-gray-700">
                    <% for(Task t : tasks) { %>
                        <div class="p-4 flex items-center justify-between hover:bg-gray-750 transition">
                            <div class="flex items-center">
                                <!-- Toggle Checkbox -->
                                <form action="tasks" method="POST" class="mr-4 flex items-center">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="taskId" value="<%= t.getId() %>">
                                    <input type="checkbox" 
                                           class="rounded border-gray-600 bg-gray-700 text-indigo-600 shadow-sm focus:ring-indigo-500 h-5 w-5 cursor-pointer"
                                           onchange="this.form.submit()"
                                           <%= t.isComplete() ? "checked" : "" %>>
                                </form>
                                
                                <!-- Judul Task -->
                                <span class="<%= t.isComplete() ? "line-through text-gray-500" : "text-gray-200" %> text-lg break-all">
                                    <%= t.getTitle() %>
                                </span>
                            </div>
                            
                            <!-- Tombol Delete -->
                            <form action="tasks" method="POST" class="ml-4">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="taskId" value="<%= t.getId() %>">
                                <button type="submit" class="text-red-400 hover:text-red-300 text-sm font-medium transition">
                                    Delete
                                </button>
                            </form>
                        </div>
                    <% } %>
                    
                    <!-- Pesan jika kosong -->
                    <% if (tasks.isEmpty()) { %>
                        <div class="p-6 text-center text-gray-500">
                            No <%= filter.equals("all") ? "" : filter %> tasks found.
                        </div>
                    <% } %>
                </div>

                <!-- Bagian Bawah (Filter & Clear) -->
                <div class="p-4 bg-gray-800 border-t border-gray-700 flex items-center justify-between text-sm text-gray-400">
                    <span class="font-bold text-yellow-500">
                        <%= remaining %> task<%= remaining != 1 ? "s" : "" %> remaining
                    </span>

                    <!-- Tombol Filter -->
                    <div class="flex space-x-4">
                        <a href="dashboard.jsp?filter=all" 
                           class="<%= filter.equals("all") ? "font-bold text-indigo-400" : "text-gray-400 hover:text-white" %> cursor-pointer transition">
                           All
                        </a>
                        <a href="dashboard.jsp?filter=active" 
                           class="<%= filter.equals("active") ? "font-bold text-indigo-400" : "text-gray-400 hover:text-white" %> cursor-pointer transition">
                           Active
                        </a>
                        <a href="dashboard.jsp?filter=completed" 
                           class="<%= filter.equals("completed") ? "font-bold text-indigo-400" : "text-gray-400 hover:text-white" %> cursor-pointer transition">
                           Completed
                        </a>
                    </div>

                    <!-- Tombol Clear -->
                    <form action="tasks" method="POST">
                        <input type="hidden" name="action" value="clear">
                        <button type="submit" class="hover:text-red-400 transition">
                            Clear Completed
                        </button>
                    </form>
                </div>
            </div>

        </div>
    </div>
</body>
</html>