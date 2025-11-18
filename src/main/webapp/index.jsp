<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import ="com.eCommerce.helper.FactoryProvider"%>
<%@ page import ="com.eCommerce.helper.FileHelper"%>
<%@ page import ="com.eCommerce.entity.User"%>
<%@ page import="java.util.List"%>
<%@ page import="com.eCommerce.entity.Product"%>
<%@ page import="com.eCommerce.entity.Category"%>
<%@ page import="com.eCommerce.dao.ICommonDao"%>
<%@ page import="com.eCommerce.dao.CommonDao"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>About | ECommerce</title>
    <link
      rel="icon"
      type="image/png"
      href="<c:url value ='/user_img/worldwide.png'/>"
    />
    <%@ include file="common/common_css_js.jsp"%>
    <link rel="stylesheet" href="<c:url value='/css/common.css'/>" />
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  </head>
  <body>
    <%@ include file="/common/navbar.jsp"%>
<%
    String cat = request.getParameter("category");
    ICommonDao commonDao = new CommonDao();
    List<Product> productList = null;

    if (cat == null || cat.trim().equals("") || cat.trim().equals("All")) {
        productList = commonDao.getAllProducts();
    } else {
        int catId = Integer.parseInt(cat.trim());
        productList = commonDao.getAllProductByCategory(catId);
    }

    List<Category> categoryList = commonDao.getAllCategory();
%>

    <div class="row">
      <div class="col-md-3 mx-5 mt-4">
      <div class="list-group">
      <a href="index.jsp?category=All" class="list-group-item list-group-item-action active custom-bg text-white" aria-current="true">
          All categories
      </a>


 <%
        for(Category category : categoryList){
        %>
                  <a href="index.jsp?category=<%=category.getCategoryId()%>" class="list-group-item list-group-item-action"><%=category.getCategoryName() %></a>
        <%
        }
      %>
       </div>
      </div>
      <div class="col-md-8">
      <div class="row mt-4">
      <div class="col-md-12">
       <div class="card-columns">
        <%
                for(Product product : productList){

                %>
                <!--Product Card-->

                 <div class="card">
                  <img src="${pageContext.request.contextPath}/product_img/<%=product.getpPhoto()%>" class="card-img-top" alt="Not Found">
                 <div class="card-body">
                  <h5 class="card-title"><%=product.getpName()%></h5>
                  <%
                    String desc = FileHelper.shortDescription(product.getpDesc());
                  %>
                  <p class="card-text"><%=desc%></p>
                 </div>
                 <div class="card-footer">
                 <button class="btn custom-bg text-white" onclick="addToCart(<%=product.getpId()%>,'<%=product.getpName()%>',<%=product.getpPrice()%>)">Add to cart</button>
                 <button class="btn btn-outline-secondary ">&#8377;<%=product.getPriceAfterApplyingDiscount()%><span class="text-secondary discount">  /<%=product.getpDiscount()%> off</span></button>

                 </div>
                 </div>
                <%
                }
              

        %>
       </div>
      </div>
      </div>
      </div>
    </div>
  </body>
</html>
