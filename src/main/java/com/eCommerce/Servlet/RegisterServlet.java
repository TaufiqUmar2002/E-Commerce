package com.eCommerce.Servlet;

import com.eCommerce.dao.CommonDao;
import com.eCommerce.dao.ICommonDao;
import com.eCommerce.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@MultipartConfig
public class RegisterServlet extends HttpServlet {

    ICommonDao commonDao = new CommonDao();
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String password = req.getParameter("password");
        String email = req.getParameter("email");
        String phoneNumber = req.getParameter("phoneNumber");
        String address = req.getParameter("address");
        User user =new User(name,email,password,password,"default.png",address,"normal");
        commonDao.saveUser(user);

        HttpSession session =req.getSession();
        session.setAttribute("message","Registration successful");
        resp.sendRedirect("register.jsp");
    }
}
