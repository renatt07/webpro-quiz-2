package com.todolist.controller;

import com.todolist.dao.UserDAO;
import com.todolist.model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/profile"})
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect("login.jsp");
        } else {
            request.getRequestDispatcher("profile.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        UserDAO dao = new UserDAO();

        if ("update_profile".equals(action)) {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            
            user.setName(name);
            user.setEmail(email);
            
            if (dao.updateUser(user)) {
                session.setAttribute("loggedInUser", user);
                response.sendRedirect("profile.jsp?status=profile_updated");
            } else {
                response.sendRedirect("profile.jsp?status=error");
            }

        } else if ("update_password".equals(action)) {
            String currentPass = request.getParameter("current_password");
            String newPass = request.getParameter("new_password");
            String confirmPass = request.getParameter("confirm_password");

            if (!newPass.equals(confirmPass)) {
                response.sendRedirect("profile.jsp?status=pass_mismatch");
                return;
            }

            if (dao.verifyPassword(user.getId(), currentPass)) {
                dao.updatePassword(user.getId(), newPass);
                response.sendRedirect("profile.jsp?status=pass_updated");
            } else {
                response.sendRedirect("profile.jsp?status=wrong_current_pass");
            }

        } else if ("delete_account".equals(action)) {
            if (dao.deleteUser(user.getId())) {
                session.invalidate(); // Hapus sesi
                response.sendRedirect("index.jsp?status=account_deleted");
            } else {
                response.sendRedirect("profile.jsp?status=error");
            }
        }
    }
}