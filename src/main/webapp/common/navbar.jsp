<%@ page import ="com.eCommerce.entity.User"%>

<%
User user1 = (User)session.getAttribute("current_user");
%>

<nav class="navbar navbar-expand-lg navbar-dark bg-light custom-bg">
<div class="container">
  <a class="navbar-brand" href="index.jsp">MyCart</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarSupportedContent">
    <ul class="navbar-nav mr-auto">
      <li class="nav-item active">
        <a class="nav-link" href="index.jsp">Home <span class="sr-only">(current)</span></a>
      </li>

      <li class="nav-item dropdown">
        <a class="nav-link dropdown-toggle" href="#" role="button" data-toggle="dropdown" aria-expanded="false">
          Categories
        </a>
        <div class="dropdown-menu">
          <a class="dropdown-item" href="#">Action</a>
          <a class="dropdown-item" href="#">Another action</a>
          <div class="dropdown-divider"></div>
          <a class="dropdown-item" href="#">Something else here</a>
        </div>
      </li>
      <li class="nav-item">
        <a class="nav-link disabled">Disabled</a>
      </li>
    </ul>
   <ul class="navbar-nav my-2 my-lg-0">
   <li class="nav-item active">
                           <a class="nav-link" style='font-size:22px;'  data-toggle='modal' data-target="#cart">
                           <i class="fa-solid fa-cart-arrow-down"><span class="ml-2 card-items" style="font-size:15px;">(0)</span></i></a>
                    </li>

     <%
       if(user1 ==null){
       %>
        <li class="nav-item active">
                    <a class="nav-link" href="login.jsp">Login</a>
             </li>
              <li class="nav-item active">
                    <a class="nav-link" href="register.jsp">Register</a>
              </li>
              <% }
              else {
              %>
              <li class="nav-item active">
                                  <a class="nav-link" href="login.jsp"><%= user1.getUserName() %></a>
                           </li>
                            <li class="nav-item active">
                                  <a class="nav-link" href="logoutServlet">Logout</a>
                            </li>
              <%
              }

     %>

   </ul>
  </div>
</div>
</nav>
<!-- Modal -->
<div class="modal fade" id="cart" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header custom-bg">
        <h5 class="modal-title" id="exampleModalLabel">Your Cart</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
      <div class="cart-body"></div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
        <button type="button" class="btn btn-primary custom-bg checkout-btn">Checkout</button>
      </div>
    </div>
  </div>
</div>
