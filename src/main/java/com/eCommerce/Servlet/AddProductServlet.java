package com.eCommerce.Servlet;

import com.eCommerce.dao.CommonDao;
import com.eCommerce.dao.ICommonDao;
import com.eCommerce.entity.Category;
import com.eCommerce.entity.Product;
import com.eCommerce.entity.User;
import com.eCommerce.helper.FileHelper;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;

@MultipartConfig
public class AddProductServlet extends HttpServlet {
    ICommonDao commonDao = new CommonDao();
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String productName= req.getParameter("productName");
        Integer categoryId = Integer.parseInt(req.getParameter("catId"));
        Category category = commonDao.getCategoryById(categoryId);
        ServletContext context = req.getServletContext();
        String param = context.getInitParameter("param1");
        String productDesc = req.getParameter("productDesc");
        int productPrice = Integer.parseInt(req.getParameter("productPrice"));
        int productDiscount = Integer.parseInt(req.getParameter("productDiscount"));
        int productQuantity = Integer.parseInt(req.getParameter("productQuantity"));
        Part part = req.getPart("productImg");
        String filePath = param+ File.separator+part.getSubmittedFileName();
        User user = (User) req.getSession().getAttribute("current_user");
        if(user!=null){
            Product product = new Product(productName,productDesc,part.getSubmittedFileName(),productPrice,productDiscount,productQuantity,category);
            commonDao.saveProduct(product);
            try(InputStream stream = part.getInputStream()){
                FileHelper.saveFile(stream,filePath);
            }
            part.delete();
            req.getSession().setAttribute("message","Product Saved successfully");
            resp.sendRedirect("admin.jsp");
        }
        else{
            req.setAttribute("message","Some Error occurred");
            resp.sendRedirect("admin.jsp");
        }
    }
}
