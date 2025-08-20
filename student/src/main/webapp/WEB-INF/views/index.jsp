<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta http-equiv="x-ua-compatible" content="ie=edge">
    <title>All Students</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.4.1/css/all.css">
    <style>
        body {
            background-color: #e9ecef;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            background-color: #007bff; /* Bright primary color */
        }
        .navbar-brand, .nav-link {
            color: #fff !important;
        }
        .navbar-nav .nav-item + .nav-item {
            margin-left: 10px;
        }
        .navbar-nav .nav-link {
            padding: 10px 15px;
            border-radius: 5px;
            font-size: 16px;
        }
        .navbar-nav .nav-link:hover {
            background-color: #0056b3;
        }
        .container {
            margin-top: 30px;
        }
        .card {
            margin-bottom: 20px;
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
            overflow: hidden;
            transition: transform 0.3s ease;
        }
        .card:hover {
            transform: scale(1.03);
        }
        .card-body {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .card-title {
            margin-bottom: 10px;
        }
        .student-info p {
            margin: 5px 0;
        }
        .student-actions {
            margin-top: 10px;
        }
        .btn-add-student {
            background-color: #28a745; /* Green color */
            color: #fff;
            font-size: 18px;
            padding: 10px 25px;
            border-radius: 5px;
            border: none;
            transition: background-color 0.3s;
        }
        .btn-add-student:hover {
            background-color: #218838; /* Darker green on hover */
        }
        .btn-danger {
            background-color: #dc3545; /* Red color */
            color: #fff;
            border: none;
            border-radius: 5px;
        }
        .btn-danger:hover {
            background-color: #c82333; /* Darker red on hover */
        }
        .btn-primary {
            background-color: #007bff; /* Blue color */
            color: #fff;
            border: none;
            border-radius: 5px;
        }
        .btn-primary:hover {
            background-color: #0056b3; /* Darker blue on hover */
        }
    </style>
</head>

<body>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <a class="navbar-brand" href="/index">Student Management</a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item">
                    <a class="nav-link btn-add-student" href="/add-student">
                        <i class="fas fa-user-plus"></i> Add Student
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link btn-danger" href="/logout">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </a>
                </li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <c:if test="${students.size() == 0}">
            <div class="text-center">
                <h2>No record found!</h2>
            </div>
        </c:if>
        <c:if test="${students.size() gt 0}">
            <div class="row">
                <c:forEach var="student" items="${students}">
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">${student.name}</h5>
                                <div class="student-info">
                                    <p><strong>Roll No:</strong> ${student.rollNo}</p>
                                    <p><strong>Email:</strong> ${student.emailId}</p>
                                </div>
                                <div class="student-actions">
                                    <a href="/student-update/${student.id}" class="btn btn-primary">
                                        <i class="fas fa-user-edit"></i> Edit
                                    </a>
                                    <a href="/student-delete/${student.id}" class="btn btn-danger">
                                        <i class="fas fa-user-times"></i> Delete
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
    </div>

    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.3/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/js/bootstrap.min.js"></script>
</body>

</html>
