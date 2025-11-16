<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<%@ include file="common/common_css_js.jsp"%>
<title>404 Not Found | ECommerce</title>

</head>
<body>
<%@ include file="/common/navbar.jsp"%>

<div class="error-container">
    <h1>404</h1>
    <h2>Oops! Page Not Found</h2>
    <p>The page you are looking for might have been removed or is temporarily unavailable.</p>
    <a href="index.jsp"><i class="fa fa-home me-2"></i>Go Back Home</a>
</div>

</body>
</html>
