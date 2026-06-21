package servlet;

import bean.ProfileBean;
import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ViewProfileServlet", urlPatterns = {"/ViewProfileServlet"})
public class ViewProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<ProfileBean> profileList = new ArrayList<ProfileBean>();

        String programmeFilter = request.getParameter("programmeFilter");
        String hobbiesFilter = request.getParameter("hobbiesFilter");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM Profile WHERE 1=1";

            if (programmeFilter != null && !programmeFilter.trim().equals("")) {
                sql += " AND programme LIKE ?";
            }

            if (hobbiesFilter != null && !hobbiesFilter.trim().equals("")) {
                sql += " AND hobbies LIKE ?";
            }

            PreparedStatement ps = con.prepareStatement(sql);

            int index = 1;

            if (programmeFilter != null && !programmeFilter.trim().equals("")) {
                ps.setString(index++, "%" + programmeFilter + "%");
            }

            if (hobbiesFilter != null && !hobbiesFilter.trim().equals("")) {
                ps.setString(index++, "%" + hobbiesFilter + "%");
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ProfileBean profile = new ProfileBean();

                profile.setStudentID(rs.getString("studentID"));
                profile.setName(rs.getString("name"));
                profile.setProgramme(rs.getString("programme"));
                profile.setEmail(rs.getString("email"));
                profile.setHobbies(rs.getString("hobbies"));
                profile.setIntroduction(rs.getString("introduction"));

                profileList.add(profile);
            }

            request.setAttribute("profileList", profileList);
            request.setAttribute("programmeFilter", programmeFilter);
            request.setAttribute("hobbiesFilter", hobbiesFilter);

            request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}