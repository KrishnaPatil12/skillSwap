package skillSwap;

import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@MultipartConfig   // <-- this is necessary for file upload!
/**
 * Servlet implementation class offerserver
 */

public class offerserver extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public offerserver() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub

	        String skillName = request.getParameter("skillname");
	        String skillLevel = request.getParameter("skilllevel");
	        String sessionType = request.getParameter("sessiontype");
	        String description = request.getParameter("description");
	        String dateStr = request.getParameter("date");
	        Part filePart = request.getPart("image"); 

	        response.setContentType("text/html");
	        PrintWriter out = response.getWriter();

	        System.out.println("File Part: " + filePart);
	        System.out.println("File Size: " + filePart.getSize());
	         
	        if ( skillName == null || skillLevel == null ||
	            sessionType == null || description == null || dateStr == null ||
	            filePart == null || filePart.getSize() == 0) {

	            out.println("<script>alert('All fields are required!');</script>");
	            return;
	        }

	        try {
	            int id = 0; 
	            int userId = Getset.getId();
	            java.sql.Date sessionDate = java.sql.Date.valueOf(dateStr);
	            InputStream inputStream = filePart.getInputStream();

	            Connection con = Dbconnection.connect();
	            PreparedStatement ps = con.prepareStatement(
	                "INSERT INTO skill_offers VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
	            );

	            ps.setInt(1, id); 
	            ps.setInt(2, userId);
	            ps.setString(3, skillName);
	            ps.setString(4, skillLevel);
	            ps.setString(5, sessionType);
	            ps.setString(6, description);
	            ps.setDate(7, sessionDate);
	            ps.setBinaryStream(8, inputStream, (int) filePart.getSize());

	            int result = ps.executeUpdate();

	            if (result > 0) {
	                out.println("<script>alert('Skill offered successfully!');</script>");
	            } else {
	                out.println("<script>alert('Failed to offer skill.');</script>");
	            }

	        } catch (Exception e) {
	            e.printStackTrace(out);
	        }
        
    
	}

}
