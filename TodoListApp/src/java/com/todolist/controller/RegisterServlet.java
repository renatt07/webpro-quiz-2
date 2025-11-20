package com.todolist.controller;

import com.todolist.dao.UserDAO;
import com.todolist.model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        User newUser = new User(name, email, password);
        
        UserDAO dao = new UserDAO();
        boolean sukses = dao.registerUser(newUser);
        
        if (sukses) {
            response.sendRedirect("login.jsp?status=sukses");
        } else {
            response.sendRedirect("register.jsp?status=gagal");
        }
    }
}