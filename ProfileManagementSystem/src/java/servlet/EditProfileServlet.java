package servlet;

import bean.ProfileBean;
import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EditProfileServlet", urlPatterns = {"/EditProfileServlet"})
public class EditProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentID = request.getParameter("studentID");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM Profile WHERE studentID=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, studentID);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                ProfileBean profile = new ProfileBean();

                profile.setStudentID(rs.getString("studentID"));
                profile.setName(rs.getString("name"));
                profile.setProgramme(rs.getString("programme"));
                profile.setEmail(rs.getString("email"));
                profile.setHobbies(rs.getString("hobbies"));
                profile.setIntroduction(rs.getString("introduction"));

                request.setAttribute("profile", profile);
                request.getRequestDispatcher("editProfile.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentID = request.getParameter("studentID");
        String name = request.getParameter("name");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE Profile SET name=?, programme=?, email=?, hobbies=?, introduction=? WHERE studentID=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, programme);
            ps.setString(3, email);
            ps.setString(4, hobbies);
            ps.setString(5, introduction);
            ps.setString(6, studentID);

            ps.executeUpdate();

            response.sendRedirect("ViewProfileServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}