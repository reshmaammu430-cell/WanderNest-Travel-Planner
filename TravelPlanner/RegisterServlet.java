
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.ServletContext;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/register", "/users"})
public class RegisterServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    private List<Map<String, String>> getUsers() {
        ServletContext context = getServletContext();

        synchronized (context) {
            List<Map<String, String>> users =
                (List<Map<String, String>>) context.getAttribute("users");

            if (users == null) {
                users = new ArrayList<>();
                context.setAttribute("users", users);
            }

            return users;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (name == null || email == null || phone == null ||
            username == null || password == null ||
            name.isBlank() || email.isBlank() || phone.isBlank() ||
            username.isBlank() || password.isBlank()) {

            response.sendError(400, "Please fill in all fields.");
            return;
        }

        List<Map<String, String>> users = getUsers();

        synchronized (users) {
            for (Map<String, String> user : users) {
                if (user.get("username").equalsIgnoreCase(username)) {
                    response.sendError(409, "Username already exists.");
                    return;
                }
            }

            Map<String, String> newUser = new HashMap<>();
            newUser.put("name", name);
            newUser.put("email", email);
            newUser.put("phone", phone);
            newUser.put("username", username);
            newUser.put("password", password);

            users.add(newUser);
        }

        response.sendRedirect(request.getContextPath() + "/login.html?registered=true");
    }

    
            
        
@Override
protected void doGet(HttpServletRequest request,
                     HttpServletResponse response)
                     throws ServletException, IOException {

    HttpSession session = request.getSession(false);

    if (session == null ||
        !"admin".equals(session.getAttribute("role"))) {

        response.sendError(HttpServletResponse.SC_FORBIDDEN);
        return;
    }

    response.setContentType("application/json");
    response.setCharacterEncoding("UTF-8");

    List<Map<String, String>> users = getUsers();

    StringBuilder json = new StringBuilder("[");
    
    synchronized (users) {
        for (int i = 0; i < users.size(); i++) {
            Map<String, String> user = users.get(i);

            if (i > 0) {
                json.append(",");
            }

            json.append("{")
                .append("\"name\":\"").append(escape(user.get("name"))).append("\",")
                .append("\"email\":\"").append(escape(user.get("email"))).append("\",")
                .append("\"phone\":\"").append(escape(user.get("phone"))).append("\"")
                .append("}");
        }
    }

    json.append("]");
    response.getWriter().write(json.toString());
}

    private String escape(String value) {
        return value.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r");
    }
}
