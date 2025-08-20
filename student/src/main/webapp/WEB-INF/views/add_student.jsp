<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta http-equiv="x-ua-compatible" content="ie=edge">
    <title>Add Student</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.4.1/css/all.css">
    <style>
        body {
            background-color: #f8f9fa;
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
            border-radius: 15px;
            box-shadow: 0 12px 24px rgba(0,0,0,0.2);
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            margin-bottom: 30px;
        }

        .card:hover {
            transform: scale(1.03);
            box-shadow: 0 16px 32px rgba(0,0,0,0.3);
        }

        .card-body {
            padding: 30px;
        }

        .card-title {
            margin-bottom: 20px;
            font-size: 28px;
            font-weight: bold;
            color: #343a40;
        }

        .form-group label {
            font-weight: bold;
            color: #495057;
        }

        .form-control {
            border-radius: 5px;
            padding: 12px;
            border: 1px solid #ced4da;
            background-color: #ffffff;
        }

        .btn-home {
            background-color: #17a2b8; /* Teal color */
            color: #fff;
            font-size: 18px;
            padding: 10px 25px;
            border-radius: 5px;
            border: none;
            transition: background-color 0.3s;
        }

        .btn-home:hover {
            background-color: #138496; /* Darker teal on hover */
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
        
        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .btn-submit {
            padding: 12px 20px;
            border-radius: 5px;
            width: 100%;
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
                    <a class="nav-link btn-home" href="/index">
                        <i class="fas fa-home"></i> Home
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
        <div class="form-header">
            <h3>Add Student</h3>
        </div>
        <div class="card mx-auto" style="max-width: 600px;">
            <div class="card-body">
                <form:form action="/save-student" method="post" modelAttribute="command">
                    <form:hidden path="id" />
                    <div class="form-group">
                        <label for="name" class="col-form-label">Name</label>
                        <form:input type="text" class="form-control" id="name" path="name" placeholder="Enter Name" />
                    </div>
                    <div class="form-group">
                        <label for="rollNo" class="col-form-label">Roll No.</label>
                        <form:input type="text" class="form-control" id="rollNo" path="rollNo" placeholder="Enter Roll No." />
                    </div>
                    <div class="form-group">
                        <label for="email" class="col-form-label">Email</label>
                        <form:input type="email" class="form-control" id="email" path="emailId" placeholder="Enter Email" />
                    </div>
                    <div class="form-group">
                        <input type="submit" class="btn btn-primary btn-submit" value="Submit">
                    </div>
                </form:form>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.3/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/js/bootstrap.min.js"></script>
</body>

</html>
