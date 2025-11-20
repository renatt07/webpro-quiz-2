package com.todolist.controller;

import com.todolist.dao.TaskDAO;
import com.todolist.model.Task;
import com.todolist.model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "TaskServlet", urlPatterns = {"/tasks"})
public class TaskServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

        if (user == null) {
            response.sendRedirect("login.jsp?status=auth_required");
            return;
        }

        String action = request.getParameter("action");
        TaskDAO dao = new TaskDAO();
        
        String redirectURL = "dashboard.jsp";

        if (action != null) {
            switch (action) {
                case "add":
                    String title = request.getParameter("title");
                    if (title != null && !title.trim().isEmpty()) {
                        Task newTask = new Task(user.getId(), title, false);
                        if (dao.addTask(newTask)) {
                            redirectURL += "?status=task_added";
                        } else {
                            redirectURL += "?status=error";
                        }
                    }
                    break;
                
                case "toggle":
                    int toggleId = Integer.parseInt(request.getParameter("taskId"));
                    dao.toggleTask(toggleId);
                    break;
                
                case "delete":
                    int deleteId = Integer.parseInt(request.getParameter("taskId"));
                    if (dao.deleteTask(deleteId)) {
                        redirectURL += "?status=task_deleted";
                    }
                    break;
                
                case "clear":
                    if (dao.clearCompleted(user.getId())) {
                        redirectURL += "?status=tasks_cleared";
                    } else {
                        redirectURL += "?status=no_tasks_cleared";
                    }
                    break;
                
                case "logout":
                    session.invalidate();
                    response.sendRedirect("index.jsp");
                    return;
            }
        }

        response.sendRedirect(redirectURL);
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}