<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%@ page
isELIgnored="false" %> <%@ taglib uri="http://java.sun.com/jsp/jstl/core"
prefix="c" %> <%@ page import ="com.eCommerce.helper.FactoryProvider"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Register | ECommerce</title>
    <%@ include file="common/common_css_js.jsp"%>
    <link rel="stylesheet" href="<c:url value='/css/common.css'/>" />
    <link rel="icon" type="image/png" href="<c:url value ='/user_img/worldwide.png'/>"/>

  </head>
  <body>
    <%@ include file="common/navbar.jsp"%>
    <div class="container-fluid">
    <div class="row mt-5">
      <div class="col-md-4 offset-md-4">
        <div class="card">
                          <%@ include file="/common/message.jsp"%>

          <div class="card-body px-5 shadow p-3 mb-5 bg-white rounded">

          <img  src="<c:url value ='/user_img/profile.png'/>"   alt="Not found"
                                                                                    class="img-fluid d-block mx-auto my-3 rounded-circle"
                                                                                    style="width:60px; height:60px; object-fit:cover;"/>
            <h3 class="text-center my-3">Signup here !!</h3>
            <form action ="registerServlet" method="post">
              <div class="form-group">
                <label for="name">User Name</label>
                <input
                  type="text"
                  class="form-control"
                  id="name"
                  name ="name"
                  aria-describedby="emailHelp"
                  placeholder="Enter your name"
                />
              </div>
              <div class="form-group">
                <label for="email">User Email</label>
                <input
                  type="email"
                  class="form-control"
                  id="email"
                  name="email"
                  aria-describedby="emailHelp"
                  placeholder="Enter your name"
                />
              </div>
              <div class="form-group">
                <label for="password">User Password</label>
                <input
                  type="password"
                  class="form-control"
                  id="password"
                  name="password"
                  aria-describedby="emailHelp"
                  placeholder="Enter your Password"
                />
              </div>
              <div class="form-group">
                <label for="phoneNumber">User Phone Number</label>
                <input
                  type="number"
                  class="form-control"
                  id="phoneNumber"
                  name="phoneNumber"
                  aria-describedby="emailHelp"
                  placeholder="Enter your Mobile No."
                />
              </div>
              <div class="form-group">
                <label for="address">User Address</label>
                <textarea
                  style="height: 200px"
                  class="form-control"
                  id="address"
                  name="address"
                  placeholder="Enter your Address"
                ></textarea>
              </div>
              <div class="container text-center">
                <button class="btn btn-outline-success">Register</button>
                <button class="btn btn-outline-warning">Reset</button>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
    </div>
  </body>
</html>
