
<%@page import="java.sql.*"%>
<%@page import="util.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>All Student Profiles</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            padding: 30px 15px;
            min-height: 100vh;
        }

        .container {
            background: white;
            max-width: 1100px;
            margin: 20px auto;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 25px #c084fc,
                        0 0 45px #9333ea;
            animation: neonGlow 3s infinite alternate;
        }

        @keyframes neonGlow {
            from {
                box-shadow: 0 0 10px #c084fc,
                            0 0 20px #9333ea;
            }

            to {
                box-shadow: 0 0 25px #c084fc,
                            0 0 50px #9333ea;
            }
        }

        h1 {
            text-align: center;
            color: #764ba2;
            margin-bottom: 30px;
        }

        .search-box {
            margin: 25px 0;
            padding: 20px;
            background: #f3effa;
            border-radius: 12px;
            box-shadow: 0 0 12px #c084fc;
        }

        .search-box h3 {
            color: #764ba2;
            margin-top: 0;
        }

        .search-box input {
            width: 65%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 7px;
            font-size: 14px;
        }

        button {
            padding: 12px 20px;
            background: #764ba2;
            color: white;
            border: none;
            border-radius: 7px;
            cursor: pointer;
            font-size: 14px;
            transition: 0.3s;
        }

        button:hover {
            box-shadow: 0 0 15px #a855f7;
            transform: scale(1.03);
        }

        .delete-button {
            background: #dc3545;
        }

        .delete-button:hover {
            box-shadow: 0 0 15px #ff4d6d;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
            word-break: break-word;
        }

        th {
            background: #764ba2;
            color: white;
        }

        tr:nth-child(even) {
            background: #f3effa;
        }

        .message {
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 7px;
            font-weight: bold;
        }

        .success {
            background: #d4edda;
            color: #155724;
        }

        .error {
            background: #f8d7da;
            color: #721c24;
        }

        .back-button {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 20px;
            background: #764ba2;
            color: white;
            text-decoration: none;
            border-radius: 7px;
        }

        .back-button:hover {
            box-shadow: 0 0 15px #a855f7;
        }

        @media(max-width: 700px) {
            .container {
                padding: 15px;
                overflow-x: auto;
            }

            .search-box input {
                width: 100%;
                margin-bottom: 10px;
            }

            table {
                min-width: 750px;
            }
        }

    </style>
</head>

<body>

<div class="container">

    <h1>All Student Profiles</h1>

    <!-- Delete Message -->
    <%
        String deleted = request.getParameter("deleted");

        if ("success".equals(deleted)) {
    %>

        <div class="message success">
            Profile deleted successfully!
        </div>

    <%
        } else if ("notfound".equals(deleted)) {
    %>

        <div class="message error">
            Student ID not found!
        </div>

    <%
        }
    %>

    <!-- Search Student Profile -->
    <div class="search-box">

        <h3>Search Student Profile</h3>

        <form action="SearchServlet" method="get">

            <input type="text"
                   name="studentId"
                   placeholder="Enter Student ID"
                   required>

            <button type="submit">
                Search Profile
            </button>

        </form>

    </div>

    <!-- Delete Student Profile -->
    <div class="search-box">

        <h3>Delete Student Profile</h3>

        <form action="DeleteServlet" method="post"
              onsubmit="return confirm('Are you sure you want to delete this profile?');">

            <input type="text"
                   name="studentId"
                   placeholder="Enter Student ID to delete"
                   required>

            <button type="submit" class="delete-button">
                Delete Profile
            </button>

        </form>

    </div>

    <!-- Display All Profiles -->
    <h3 style="color:#764ba2;">
        Student Records
    </h3>

    <table>

        <tr>
            <th>Student ID</th>
            <th>Name</th>
            <th>Programme</th>
            <th>Email</th>
            <th>Hobbies</th>
            <th>Introduction</th>
        </tr>

        <%
            Connection conn = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {

                conn = DBConnection.getConnection();

                String sql = "SELECT * FROM Profile";

                ps = conn.prepareStatement(sql);

                rs = ps.executeQuery();

                boolean found = false;

                while (rs.next()) {

                    found = true;
        %>

        <tr>

            <td><%= rs.getString("studentID") %></td>

            <td><%= rs.getString("name") %></td>

            <td><%= rs.getString("programme") %></td>

            <td><%= rs.getString("email") %></td>

            <td><%= rs.getString("hobbies") %></td>

            <td><%= rs.getString("introduction") %></td>

        </tr>

        <%
                }

                if (!found) {
        %>

        <tr>
            <td colspan="6" style="text-align:center;">
                No student profiles available.
            </td>
        </tr>

        <%
                }

            } catch (Exception e) {
        %>

        <tr>
            <td colspan="6" style="color:red;">
                Database Error: <%= e.getMessage() %>
            </td>
        </tr>

        <%
            } finally {

                try {
                    if (rs != null) rs.close();
                    if (ps != null) ps.close();
                    if (conn != null) conn.close();

                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>

    </table>

    <a href="index.html" class="back-button">
        Back to Profile Form
    </a>

</div>

</body>
</html>
