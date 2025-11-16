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
    <link
      rel="icon"
      type="image/png"
      href="<c:url value ='/user_img/worldwide.png'/>"
    />
  </head>
  <body>
    <%@ include file="common/navbar.jsp"%>

    <div class="container">
      <div class="row"></div>
      <div class="col-md-6 offset-md-3">
        <div class="card mt-3">
          <div class="card-header custom-bg text-white text-center">
            <h3>Login Here</h3>
          </div>
          <div class="card-body shadow p-3 mb-5 bg-white rounded">
          <%@ include file="/common/message.jsp"%>
            <form action ="loginServlet" method="post">
              <div class="form-group">
                <label for="email">Email address</label>
                <input
                  type="email"
                  class="form-control"
                  id="email"
                  name ="email"
                  aria-describedby="emailHelp"
                />
                <small id="emailHelp" class="form-text text-muted"
                  >We'll never share your email with anyone else.</small
                >
              </div>
              <div class="form-group">
                <label for="password">Password</label>
                <input
                  type="password"
                  class="form-control"
                  id="password"
                  name ="user_password"
                  aria-describedby="emailHelp"
                />
              </div>
              <a href="register.jsp"class="text-center">If not registered click here</a>
              <div class="container text-center">
              <button type="submit" class="btn btn-primary border-0 custom-bg">Submit</button>
              <button type="submit" class="btn btn-primary border-0 custom-bg">Reset</button>

              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
  </body>
</html>
