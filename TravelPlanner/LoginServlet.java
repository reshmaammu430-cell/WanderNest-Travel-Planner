
import java.io.IOException;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String loginType = request.getParameter("loginType");

        boolean validUser =
                "NatureLover".equals(username)
                && "travel123".equals(password);

        boolean validAdmin =
                "Admin".equals(username)
                && "Admin@123".equals(password);

        boolean registeredUser = false;

        if ("user".equals(loginType) && !validUser) {

            @SuppressWarnings("unchecked")
            List<Map<String, String>> users =
                (List<Map<String, String>>) getServletContext()
                    .getAttribute("users");

            if (users != null) {
                synchronized (users) {
                    for (Map<String, String> user : users) {

                        if (username != null && password != null
                                && username.equals(user.get("username"))
                                && password.equals(user.get("password"))) {

                            registeredUser = true;
                            break;
                        }
                    }
                }
            }
        }

        if ("user".equals(loginType) &&
                (validUser || registeredUser)) {

            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            session.setAttribute("role", "user");

            response.sendRedirect(
                request.getContextPath() + "/home.jsp"
            );

        } else if ("admin".equals(loginType) && validAdmin) {

            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            session.setAttribute("role", "admin");

            response.sendRedirect(
                request.getContextPath() + "/admin.html"
            );

        } else {

            response.sendRedirect(
                request.getContextPath() + "/login.html?error=1"
            );
        }
    }
}
