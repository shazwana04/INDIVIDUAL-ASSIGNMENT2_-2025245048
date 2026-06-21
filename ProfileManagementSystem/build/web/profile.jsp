<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="bean.ProfileBean"%>

<%
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Profile Information</title>
    <link rel="stylesheet" href="profile-style.css">
</head>
<body>

<div class="single-profile-container">
    <div class="single-profile-card">

        <% if (profile != null) { %>

            <h1 class="profile-name"><%= profile.getName().toUpperCase() %></h1>
            <p class="profile-programme"><%= profile.getProgramme().toUpperCase() %></p>

            <div class="heart">♥</div>

            <div class="profile-info-box">
                <span>STUDENT ID</span>
                <p><%= profile.getStudentID() %></p>
            </div>

            <div class="profile-info-box">
                <span>EMAIL</span>
                <p><%= profile.getEmail() %></p>
            </div>

            <h2>Hobbies & Interests</h2>
            <div class="hobby-badge">
                <%= profile.getHobbies() %>
            </div>

            <h2>Introduction</h2>
            <div class="about-me-box">
                <%= profile.getIntroduction() %>
            </div>

            <a href="ViewProfileServlet" class="profile-view-btn">View All Profiles</a>

        <% } else { %>

            <h1 class="profile-name">PROFILE INFORMATION</h1>
            <p>No profile data found.</p>

            <a href="ViewProfileServlet" class="profile-view-btn">View All Profiles</a>

        <% } %>

    </div>
</div>

</body>
</html>