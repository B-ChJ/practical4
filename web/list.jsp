<%--
  Created by IntelliJ IDEA.
  User: Chae
  Date: 25. 9. 10.
  Time: 오전 12:35
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="practical4.Menu" %>
<%@ page import="practical4.MenuService" %>

<html>
<head>
    <title>메뉴 목록</title>
</head>
<body>
<h2>등록된 점심 메뉴</h2>
<%
    MenuService service = new MenuService();
    List<Menu> menus = service.getMenuList();
%>
<table>
    <tr>
        <th>메뉴 이름</th>
        <th>맵기</th>
        <th>가격</th>
    </tr>
    <%
        for (Menu m : menus) {
    %>
    <tr>
        <td><%= m.getName() %></td>
        <td><%= m.getSpicy() %></td>
        <td><%= m.getPrice() %></td>
    </tr>
    <%
        }
    %>
</table>
<a href="index.jsp">메인으로</a>
</body>
</html>
