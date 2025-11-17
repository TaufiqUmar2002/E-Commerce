<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import ="com.eCommerce.helper.FactoryProvider"%>
<%@ page import ="com.eCommerce.entity.User"%>
<%@ page import="java.util.List"%>
<%@ page import="com.eCommerce.entity.Category"%>
<%@ page import="com.eCommerce.entity.Product"%>
<%@ page import="com.eCommerce.dao.ICommonDao"%>
<%@ page import="com.eCommerce.dao.CommonDao"%>

<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin | ECommerce</title>
    <% User user =(User)session.getAttribute("current_user"); if(user ==null){
    session.setAttribute("message","You are not logged in !");
    response.sendRedirect("login.jsp"); return; } else{
    if(user.getUserType().equals("normal")){ session.setAttribute("message","You are not Admin | Do not access this page!");
    response.sendRedirect("login.jsp"); return; } } %>
    <%@ include file="common/common_css_js.jsp"%>
    <%@ include file="common/common_css_js.jsp"%>
    <link rel="stylesheet" href="<c:url value='/css/common.css'/>" />
  </head>
  <body>
    <%@ include file="/common/navbar.jsp"%>
    <div class="container admin">
  <%
       ICommonDao commonDao = new CommonDao();
      List<Category> categories = commonDao.getAllCategory();
       List<Product> productList = commonDao.getAllProducts();
       List<User> userList = commonDao.getAllUsers();
     %>
    <div class="container-fluid mt-3">
      <%@ include file="common/message.jsp"%>
    </div>
      <div class="row mt-3">
        <div class="col-md-4">
          <div class="card">
            <div class="card-body text-center">
              <div class="container">
                <img
                  src="<c:url value='user_img/team.png'/>"
                  alt="Not Found"
                  class="img-fluid d-block mx-auto my-3 rounded-circle"
                  style="width: 100px; height: 100px; object-fit: cover"
                />
              </div>
              <h1><%=userList.size()%></h1>
              <h1 class="text-uppercase text-muted">Users</h1>
            </div>
          </div>
        </div>
        <div class="col-md-4">
          <div class="card">
            <div class="card-body text-center">
              <div class="container">
                <img
                  src="<c:url value='user_img/task.png'/>"
                  alt="Not Found"
                  class="img-fluid d-block mx-auto my-3 rounded-circle"
                  style="width: 100px; height: 100px; object-fit: cover"
                />
              </div>
              <h1><%=categories.size()%></h1>
              <h1 class="text-uppercase text-muted">Categories</h1>
            </div>
          </div>
        </div>
        <div class="col-md-4">
          <div class="card">
            <div class="card-body text-center">
              <div class="container">
                <img
                  src="<c:url value='user_img/product.png'/>"
                  alt="Not Found"
                  class="img-fluid d-block mx-auto my-3 rounded-circle"
                  style="width: 100px; height: 100px; object-fit: cover"
                />
              </div>
              <h1><%=productList.size()%></h1>
              <h1 class="text-uppercase text-muted">Products</h1>
            </div>
          </div>
        </div>
      </div>
      <div class="row mt-3">
        <div class="col-md-6">
          <div
            class="card"
            data-toggle="modal"
            data-target="#add-Category-Model"
          >
            <div class="card-body text-center">
              <div class="container">
                <img
                  src="<c:url value='user_img/plus.png'/>"
                  alt="Not Found"
                  class="img-fluid d-block mx-auto my-3 rounded-circle"
                  style="width: 100px; height: 100px; object-fit: cover"
                />
              </div>
              <h1 class="text-uppercase text-muted">Add Category</h1>
            </div>
          </div>
        </div>
        <div class="col-md-6">
          <div class="card"
            data-toggle="modal"
                      data-target="#add-product-model">
            <div class="card-body text-center">
              <div class="container">
                <img
                  src="<c:url value='user_img/shopping-cart.png'/>"
                  alt="Not Found"
                  class="img-fluid d-block mx-auto my-3 rounded-circle"
                  style="width: 100px; height: 100px; object-fit: cover"
                />
              </div>
              <h1 class="text-uppercase text-muted">Add Products</h1>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Add category model-->
    <!-- Modal -->
    <div
      class="modal fade"
      id="add-Category-Model"
      tabindex="-1"
      aria-labelledby="exampleModalLabel"
      aria-hidden="true"
    >
      <div class="modal-dialog modal-lg">
        <div class="modal-content">
          <div class="modal-header custom-bg text-white">
            <h5 class="modal-title" id="exampleModalLabel">
              Fill category Details
            </h5>
            <button
              type="button"
              class="close"
              data-dismiss="modal"
              aria-label="Close"
            >
              <span aria-hidden="true">&times;</span>
            </button>
          </div>
          <div class="modal-body">
          <form action="addCategoryServlet" method="post">
           <div class="form-group">
            <input type ="text" id="categoryName" name="categoryName" class="form-control" placeholder="Enter Category Name" required/>
           </div>
            <div class="form-group">
               <textarea  placeholder="Enter Category Description"  style="height:250px;" id="categoryDesc" name="categoryDesc" class="form-control" required> </textarea>
           </div>
           <div class="container text-center">
             <button class="btn btn-outline-success">Add Category</button>
             <button type="button" class="btn btn-outline-danger" data-dismiss="modal" > Close </button>
           </div>
          </form>
          </div>
        </div>
      </div>
    </div>
        <!-- Add product model-->
<!-- Modal -->
<div class="modal fade" id="add-product-model" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header custom-bg text-white">
        <h5 class="modal-title" id="exampleModalLabel">Fill Product Details</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
      <form action="addProductServlet" method="post" enctype='multipart/form-data' >
      <div class="form-group">
          <input type ="text" id="productName" name="productName" class="form-control" placeholder="Enter Product Name" required/>
      </div>

      <div class="form-group">
       <select name="catId" id="" class="form-control">
       <%
         for(Category category :categories){
         %>
         <option value="<%= category.getCategoryId() %>"><%= category.getCategoryName() %></option>
         <%
         }
       %>
       </select>
      </div>
       <div class="form-group">
          <textarea  placeholder="Enter Product Description"  style="height:150px;" id="productDesc" name="productDesc" class="form-control" required> </textarea>
      </div>
      <div class="form-group">
         <input type ="number" id="productPrice" name="productPrice" class="form-control" placeholder="Enter Product Price" required/>
      </div>
       <div class="form-group">
               <input type ="number" id="productDiscount" name="productDiscount" class="form-control" placeholder="Enter Product Discount" required/>
       </div>
       <div class="form-group">
            <input type ="number" id="productQuantity" name="productQuantity" class="form-control" placeholder="Enter Product Quantity" required/>
        </div>
        <div class="form-group input-icon">
                <input type="file" class="form-control" id="productImg" name="productImg" aria-describedby="inputGroupFileAddon01" accept="image/*">
        </div>
       <div class="container text-center">
           <button class="btn btn-outline-success">Add Category</button>
           <button type="button" class="btn btn-outline-danger" data-dismiss="modal" > Close </button>
       </div>
      </form>
      </div>
    </div>
  </div>
</div>

  </body>
</html>
