<%--
  Created by IntelliJ IDEA.
  User: Chae
  Date: 25. 9. 10.
  Time: 오전 12:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>메뉴 등록</title>
</head>
<body>
<h2>점심 메뉴 등록</h2>
<form action="menu" method="post">
    메뉴 이름: <input type="text" name="name" required><br>
    맵기:
    <select name="spicy">
        <option value="순한맛">순한맛</option>
        <option value="보통맛">보통맛</option>
        <option value="매운맛">매운맛</option>
    </select><br>
    가격: <input type="number" name="price" required><br>
    <input type="submit" value="등록">
</form>
</body>
</html>
