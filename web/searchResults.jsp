
<%@page import="java.util.List"%>
<%@page import="model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            padding: 30px;
        }

        .container {
            background: white;
            max-width: 850px;
            margin: 30px auto;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 25px #c084fc;
        }

        h1 {
            text-align: center;
            color: #764ba2;
        }

        .profile {
            background: #f3effa;
            padding: 15px;
            margin-bottom: 12px;
            border-radius: 8px;
        }

        .profile strong {
            color: #764ba2;
        }

        .back {
            display: inline-block;
            background: #764ba2;
            color: white;
            padding: 12px 20px;
            border-radius: 7px;
            text-decoration: none;
            margin-top: 15px;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Search Results</h1>

    <%
        List<ProfileBean> profiles =
            (List<ProfileBean>) request.getAttribute("profiles");

        String searchId =
            (String) request.getAttribute("searchId");

        if (profiles != null && !profiles.isEmpty()) {

            for (ProfileBean p : profiles) {
    %>

    <div class="profile">

        <p><strong>Student ID:</strong>
            <%= p.getStudentID() %></p>

        <p><strong>Name:</strong>
            <%= p.getName() %></p>

        <p><strong>Programme:</strong>
            <%= p.getProgramme() %></p>

        <p><strong>Email:</strong>
            <%= p.getEmail() %></p>

        <p><strong>Hobbies:</strong>
            <%= p.getHobbies() %></p>

        <p><strong>Introduction:</strong>
            <%= p.getIntroduction() %></p>

    </div>

    <%
            }

        } else {
    %>

    <p style="text-align:center; color:red;">
        No profile found for Student ID:
        <%= searchId %>
    </p>

    <%
        }
    %>

    <a href="viewProfiles.jsp" class="back">
        Back to All Profiles
    </a>

</div>

</body>
</html>
