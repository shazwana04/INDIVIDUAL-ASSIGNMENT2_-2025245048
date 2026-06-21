<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="bean.ProfileBean"%>

<%
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
    <link rel="stylesheet" href="profile-style.css?v=10">
<body>

<div class="container">

    <div class="form-box">
        <h1>Edit Profile</h1>

        <% if (profile != null) { %>

        <form action="EditProfileServlet" method="post">

            <label>Student ID</label>
            <input type="text" name="studentID" value="<%= profile.getStudentID() %>" readonly>

            <label>Name</label>
            <input type="text" name="name" value="<%= profile.getName() %>" required>

            <label>Programme</label>
            <input type="text" name="programme" value="<%= profile.getProgramme() %>" required>

            <label>Email</label>
            <input type="email" name="email" value="<%= profile.getEmail() %>" required>

            <label>Hobbies</label>
            <input type="text" name="hobbies" value="<%= profile.getHobbies() %>">

            <label>Introduction</label>
            <textarea name="introduction"><%= profile.getIntroduction() %></textarea>

            <button type="submit">Update Profile</button>

        </form>

        <% } else { %>

            <p>No profile selected.</p>

        <% } %>

        <br>
        <a href="ViewProfileServlet" class="back-btn">
    Back to Profile List
</a>
    </div>

</div>

</body>
</html>