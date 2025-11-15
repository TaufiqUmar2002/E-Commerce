<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<%@ page import ="com.eCommerce.helper.FactoryProvider"%>

<html>
<body>
<h2>Hello World!</h2>

<%
 response.getWriter().println(FactoryProvider.getFactory());
%>
</body>
</html>
