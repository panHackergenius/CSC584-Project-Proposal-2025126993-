
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.ProfileBean;
import util.DBConnection;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Get information from HTML form
        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        // Check empty fields
        if (name == null || studentId == null ||
            programme == null || email == null ||
            hobbies == null || introduction == null ||
            name.trim().isEmpty() || studentId.trim().isEmpty()) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Please fill in all profile information."
            );
            return;
        }

        // Create ProfileBean object
        ProfileBean profile = new ProfileBean();

        profile.setName(name);
        profile.setStudentID(studentId);
        profile.setProgramme(programme);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setIntroduction(introduction);

        // SQL statement
        String sql = "INSERT INTO Profile "
                + "(studentID, name, programme, email, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        Connection conn = null;
        PreparedStatement ps = null;

        try {

            // Connect to database
            conn = DBConnection.getConnection();

            ps = conn.prepareStatement(sql);

            // Insert profile information
            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());

            // Save data into database
            ps.executeUpdate();

            // Send information to JSP page
            request.setAttribute("name", profile.getName());
            request.setAttribute("studentId", profile.getStudentID());
            request.setAttribute("programme", profile.getProgramme());
            request.setAttribute("email", profile.getEmail());
            request.setAttribute("hobbies", profile.getHobbies());
            request.setAttribute("introduction", profile.getIntroduction());

            // Display profile
            request.getRequestDispatcher("profile.jsp")
                    .forward(request, response);

        } catch (SQLException e) {

            e.printStackTrace();

            // Check duplicate Student ID
            if ("23505".equals(e.getSQLState())) {

                response.setContentType("text/html;charset=UTF-8");

                response.getWriter().println(
                    "<h2 style='color:red;'>Student ID already exists!</h2>"
                );

                response.getWriter().println(
                    "<a href='index.html'>Back to Profile Form</a>"
                );

            } else {

                // Display actual database error
                response.setContentType("text/html;charset=UTF-8");

                response.getWriter().println(
                    "<h2>Database Error</h2>"
                );

                response.getWriter().println(
                    "<p>" + e.getMessage() + "</p>"
                );

                response.getWriter().println(
                    "<a href='index.html'>Back to Profile Form</a>"
                );
            }

        } finally {

            try {
                if (ps != null) {
                    ps.close();
                }

                if (conn != null) {
                    conn.close();
                }

            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
