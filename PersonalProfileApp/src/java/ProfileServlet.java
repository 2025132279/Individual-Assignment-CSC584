import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession; 

/**
 *
 * @author Balqis_Syahrul 
 */

public class ProfileServlet extends HttpServlet {

    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet ProfileProcessor</title>");           
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ProfileProcessor at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        
        String name = request.getParameter("userName");
        String studentID = request.getParameter("studentID");
        String program = request.getParameter("program");
        String email = request.getParameter("emailAddress");
        String hobbies = request.getParameter("hobbies");
        String intro = request.getParameter("selfIntro");

        
        HttpSession session = request.getSession();

        
        session.setAttribute("name", name);
        session.setAttribute("id", studentID);
        session.setAttribute("program", program);
        session.setAttribute("email", email);
        session.setAttribute("hobbies", hobbies);
        session.setAttribute("intro", intro);

        response.sendRedirect("displayProfile.jsp");
    }

    @Override
    public String getServletInfo() {
        return "Profile Processor Servlet for Personal Profile Application";
    }

}