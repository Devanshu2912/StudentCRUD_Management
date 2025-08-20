<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User List</title>
</head>
<body>
    <h1>User List</h1>
    <a href="${pageContext.request.contextPath}/users/add">Add User</a>
    <table>
        <tr>
            <th>Username</th>
            <th>Actions</th>
        </tr>
        <c:forEach var="user" items="${users}">
            <tr>
                <td>${user.username}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/users/edit/${user.username}">Edit</a>
                    <a href="${pageContext.request.contextPath}/users/delete/${user.username}">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
