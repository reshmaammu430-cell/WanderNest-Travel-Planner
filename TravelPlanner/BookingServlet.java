import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/bookings")

public class BookingServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    private List<String[]> getBookings() {
        List<String[]> bookings =
            (List<String[]>) getServletContext().getAttribute("bookings");

        if (bookings == null) {
            bookings = Collections.synchronizedList(new ArrayList<>());
            getServletContext().setAttribute("bookings", bookings);
        }

        return bookings;
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("customerName");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String destination = request.getParameter("destination");
        String travelDate = request.getParameter("travelDate");
        String travellers = request.getParameter("travellers");

        if (name == null || phone == null || email == null ||
            destination == null || travelDate == null ||
            travellers == null ||
            name.isBlank() || phone.isBlank() || email.isBlank() ||
            destination.isBlank() || travelDate.isBlank() ||
            travellers.isBlank()) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                               "Please fill in all booking details.");
            return;
        }

        String[] booking = {
            name, phone, email, destination, travelDate, travellers
        };

        getBookings().add(booking);

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write("{\"message\":\"Booking saved successfully\"}");
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        List<String[]> bookings = getBookings();

        StringBuilder json = new StringBuilder("[");
        synchronized (bookings) {
            for (int i = 0; i < bookings.size(); i++) {
                String[] b = bookings.get(i);

                if (i > 0) {
                    json.append(",");
                }

                json.append("{")
                    .append("\"name\":\"").append(escape(b[0])).append("\",")
                    .append("\"phone\":\"").append(escape(b[1])).append("\",")
                    .append("\"email\":\"").append(escape(b[2])).append("\",")
                    .append("\"destination\":\"").append(escape(b[3])).append("\",")
                    .append("\"travelDate\":\"").append(escape(b[4])).append("\",")
                    .append("\"travellers\":\"").append(escape(b[5])).append("\"")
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
