package com.eCommerce.Servlet;

import com.eCommerce.dao.CommonDao;
import com.eCommerce.dao.ICommonDao;
import com.eCommerce.entity.Category;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class AddCategoryServlet extends HttpServlet {
    ICommonDao commonDao = new CommonDao();
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       String  categoryName =  req.getParameter("categoryName");
       String categoryDesc = req.getParameter("categoryDesc");
       Category category = new Category(categoryName,categoryDesc);
       commonDao.saveCategory(category);
       HttpSession session = req.getSession();
       session.setAttribute("message","Category Added successfully");
       resp.sendRedirect("admin.jsp");

    }
}
