<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student List - MVC</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        /* NAVBAR */
        .navbar {
            width: 100%;
            padding: 15px 25px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-radius: 10px;
            margin-bottom: 25px;
        }

        .navbar-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .btn-nav,
        .btn-logout {
            padding: 8px 16px;
            border-radius: 6px;
            text-decoration: none;
            color: white;
            font-weight: 500;
            transition: 0.3s;
        }

        .btn-nav { background: #5a67d8; }
        .btn-logout { background: #e53e3e; }
        .btn-nav:hover { background: #434bb7; }
        .btn-logout:hover { background: #c53030; }

        .role-admin {
            background: #e53e3e;
            padding: 2px 8px;
            border-radius: 4px;
            color: white;
            font-size: 12px;
            margin-left: 5px;
        }

        .role-user {
            background: #3182ce;
            padding: 2px 8px;
            border-radius: 4px;
            color: white;
            font-size: 12px;
            margin-left: 5px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }

        h1 {
            color: #333;
            margin-bottom: 10px;
            font-size: 32px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .btn-edit {
            background: #6c757d;
            padding: 6px 12px;
            border-radius: 5px;
            text-decoration: none;
            color: white;
        }

        .btn-delete {
            background: #dc3545;
            padding: 6px 12px;
            border-radius: 5px;
            text-decoration: none;
            color: white;
        }

        .btn-add {
            display: inline-block;
            padding: 12px 24px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 500;
        }
    </style>
</head>

<body>

<!-- ============ NAVBAR ============ -->
<div class="navbar">
    <h2>📚 Student Management System</h2>

    <div class="navbar-right">
        <div class="user-info">
            <span>Welcome, ${sessionScope.fullName}</span>
            <span class="role-${sessionScope.role}">
                ${sessionScope.role}
            </span>
        </div>

        <a href="dashboard" class="btn-nav">Dashboard</a>
        <a href="logout" class="btn-logout">Logout</a>
    </div>
</div>

<!-- MAIN CONTENT -->
<div class="container">
    <h1>📚 Student List</h1>

    <!-- Add New Student Button (ADMIN ONLY) -->
    <c:if test="${sessionScope.role eq 'admin'}">
        <div style="margin: 20px 0;">
            <a href="student?action=new" class="btn-add">➕ Add New Student</a>
        </div>
    </c:if>

    <!-- Student Table -->
    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Code</th>
            <th>Name</th>
            <th>Email</th>
            <th>Major</th>

            <c:if test="${sessionScope.role eq 'admin'}">
                <th>Actions</th>
            </c:if>
        </tr>
        </thead>

        <tbody>
        <c:forEach var="student" items="${students}">
            <tr>
                <td>${student.id}</td>
                <td>${student.studentCode}</td>
                <td>${student.fullName}</td>
                <td>${student.email}</td>
                <td>${student.major}</td>

                <c:if test="${sessionScope.role eq 'admin'}">
                    <td>
                        <a href="student?action=edit&id=${student.id}" class="btn-edit">Edit</a>
                        <a href="student?action=delete&id=${student.id}"
                           class="btn-delete"
                           onclick="return confirm('Delete this student?');">Delete</a>
                    </td>
                </c:if>
            </tr>
        </c:forEach>

        <!-- If empty -->
        <c:if test="${empty students}">
            <tr>
                <td colspan="6" style="text-align:center; padding:20px;">
                    No students found
                </td>
            </tr>
        </c:if>
        </tbody>
    </table>

</div>

</body>
</html>
