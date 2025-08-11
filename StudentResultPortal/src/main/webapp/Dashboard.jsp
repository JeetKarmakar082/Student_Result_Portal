<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.Connection, java.sql.ResultSet, java.sql.Statement" %>
<%@ page import="com.portal.utils.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #74ABE2, #5563DE);
        }
        header {
            background: rgba(255,255,255,0.1);
            padding: 20px;
            text-align: center;
            color: white;
            font-size: 28px;
            font-weight: bold;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }
        .container {
            max-width: 900px;
            margin: 30px auto;
            background: white;
            padding: 20px 30px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        th, td {
            padding: 12px;
            text-align: center;
        }
        th {
            background-color: #5563DE;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
            transition: background 0.3s ease;
        }
        .btn {
            display: inline-block;
            padding: 10px 20px;
            margin: 15px 10px 0 0;
            border-radius: 8px;
            color: white;
            font-weight: bold;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        .btn-green {
            background: linear-gradient(45deg, #28a745, #218838);
        }
        .btn-green:hover {
            background: linear-gradient(45deg, #218838, #1e7e34);
        }
        .btn-red {
            background: linear-gradient(45deg, #dc3545, #b02a37);
        }
        .btn-red:hover {
            background: linear-gradient(45deg, #b02a37, #842029);
        }
    </style>
</head>
<body>

<header>🎓 Student Result List</header>

<div class="container">
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Marks</th>
            <th>Grade</th>
        </tr>

        <%
            try (Connection con = DBConnection.getConnection();
                 Statement stmt = con.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT * FROM Student")) {

                while (rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getInt("marks") %></td>
                        <td><%= rs.getString("grade") %></td>
                    </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='4' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>

    <a href="AddStudent.jsp" class="btn btn-green">Add New Student</a>
    <a href="Index.jsp" class="btn btn-red">Logout</a>
</div>

</body>
</html>
