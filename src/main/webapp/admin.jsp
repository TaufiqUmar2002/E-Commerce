<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import ="com.eCommerce.helper.FactoryProvider"%>
<%@ page import ="com.eCommerce.entity.User"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Admin | ECommerce</title>
<%
  User user =(User)session.getAttribute("current_user");
  if(user ==null){
    session.setAttribute("message","You are not logged in !");
    response.sendRedirect("login.jsp");
    return;
  }
  else{
     if(user.getUserType().equals("normal")){
         session.setAttribute("message","You are not Admin | Do not access this page!");
         response.sendRedirect("login.jsp");
         return;
     }
  }
%>
<%@ include file="common/common_css_js.jsp"%>
<%@ include file="common/common_css_js.jsp"%>
<link rel="stylesheet" href="<c:url value='/css/common.css'/>"/>
</head>
<body>
<%@ include file="/common/navbar.jsp"%>
<h1>This is admin page</h1>
</body>
</html>
