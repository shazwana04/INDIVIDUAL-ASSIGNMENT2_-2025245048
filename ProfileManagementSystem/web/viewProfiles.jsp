<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="bean.ProfileBean"%>

<%
    ArrayList<ProfileBean> profileList = (ArrayList<ProfileBean>) request.getAttribute("profileList");
    String programmeFilter = (String) request.getAttribute("programmeFilter");
    String hobbiesFilter = (String) request.getAttribute("hobbiesFilter");

    if (programmeFilter == null) programmeFilter = "";
    if (hobbiesFilter == null) hobbiesFilter = "";
%>

<!DOCTYPE html>
<html>
<head>
    <title>View Profiles</title>
    <link rel="stylesheet" href="profile-style.css?v=2">
</head>
<body>

<div class="container">

    <h1>All Student Profiles</h1>

    <div class="filter-box">
        <form action="ViewProfileServlet" method="get">
            <input type="text" name="programmeFilter" placeholder="Filter by programme"
                   value="<%= programmeFilter %>">

            <input type="text" name="hobbiesFilter" placeholder="Filter by hobbies"
                   value="<%= hobbiesFilter %>">

            <button type="submit" class="small-btn">Filter</button>
            <a href="ViewProfileServlet" class="reset-btn">Reset</a>
        </form>
    </div>

    <div class="table-card">
        <table>
            <tr>
                <th>Student ID</th>
                <th>Name</th>
                <th>Programme</th>
                <th>Email</th>
                <th>Hobbies</th>
                <th>Introduction</th>
                <th>Action</th>
            </tr>

            <% if (profileList != null && !profileList.isEmpty()) {
                for (ProfileBean profile : profileList) {
            %>

            <tr>
                <td><%= profile.getStudentID() %></td>
                <td><%= profile.getName() %></td>
                <td><%= profile.getProgramme() %></td>
                <td><%= profile.getEmail() %></td>
                <td><%= profile.getHobbies() %></td>
                <td><%= profile.getIntroduction() %></td>
                <td>
                    <a class="edit-btn" href="EditProfileServlet?studentID=<%= profile.getStudentID() %>">Edit</a>
                    <a class="delete-btn" href="DeleteProfileServlet?studentID=<%= profile.getStudentID() %>"
                       onclick="return confirm('Are you sure you want to delete this profile?');">
                       Delete
                    </a>
                </td>
            </tr>

            <% 
                }
            } else { 
            %>

            <tr>
                <td colspan="7">No profile records found.</td>
            </tr>

            <% } %>

        </table>
    </div>

    <br>

</div>

</body>
</html>