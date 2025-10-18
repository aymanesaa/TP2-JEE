package com.example.tp.ex2;

import java.io.*;
import java.util.Properties;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {
    private Properties users;

    @Override
    public void init() throws ServletException {
        users = new Properties();
        try (InputStream input = getServletContext().getResourceAsStream("/WEB-INF/authentication.properties")) {
            if (input != null) {
                users.load(input);
            }
        } catch (IOException e) {
            throw new ServletException("we've got an error: ", e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String login = request.getParameter("login");
        String password = request.getParameter("password");

        if (isValidUser(login, password)) {
            HttpSession session = request.getSession();
            session.setAttribute("user", login);
            response.sendRedirect("EX2/succes.jsp");
        } else {
            response.sendRedirect("EX2/erreur.jsp");
        }
    }

    private boolean isValidUser(String login, String password) {
        if (login == null || password == null) {
            return false;
        }
        String storedPassword = users.getProperty(login);
        return storedPassword != null && storedPassword.equals(password);
    }
}