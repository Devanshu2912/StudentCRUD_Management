<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Form</title>
</head>
<body>
    <h1>${userDetails.id == null ? 'New User' : 'Edit User'}</h1>
    <form action="${pageContext.request.contextPath}/users/${userDetails.id == null ? 'add' : 'edit'}" method="post">
        <input type="hidden" name="id" value="${userDetails.id}" />
        <div>
            <label for="username">Username:</label>
            <input type="text" id="username" name="username" value="${userDetails.username}" required />
        </div>
        <div>
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" value="${userDetails.password}" required />
        </div>
        <div>
            <input type="submit" value="${userDetails.id == null ? 'Create' : 'Save'}" />
        </div>
    </form>
    <a href="${pageContext.request.contextPath}/users">Back to User List</a>
</body>
</html>
