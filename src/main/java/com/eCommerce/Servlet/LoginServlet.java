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
public class LoginServlet extends HttpServlet {

    ICommonDao commonDao = new CommonDao();
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       String email = req.getParameter("email");
        String password = req.getParameter("user_password");
        HttpSession session  = req.getSession();
        User user =commonDao.getUserByEmail(email, password);
        if(user==null){
            session.setAttribute("message","Invalid details try again !!!");
            resp.sendRedirect("login.jsp");
        }
        else{
            session.setAttribute("current_user",user);
            commonDao.getAllCategory().forEach(System.out::println);
            session.setAttribute("categories",commonDao.getAllCategory());
            if(user.getUserType().equals("admin")){
                resp.sendRedirect("admin.jsp");
            }
            else if(user.getUserType().equals("normal")){
                resp.sendRedirect("normal.jsp");
            }
            else{
                session.setAttribute("message","We have not identified user type");
                resp.sendRedirect("login.jsp");
            }
        }

    }
}
