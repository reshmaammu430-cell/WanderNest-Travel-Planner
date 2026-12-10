<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
 <%@ page session="true" %>
 
<%
    if (session.getAttribute("username") == null ||
        !"user".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>WanderNest | Travel Planner</title>
<link rel="stylesheet" href="style.css">

<style>
/* Package photos */
.package-card {
    overflow: hidden;
}

.package-card img {
    display: block;
    width: 100%;
    height: 190px;
    object-fit: cover;
}

.package-card h3 {
    padding: 15px;
}

.package-card p {
    padding: 5px 15px;
}

.package-price {
    font-weight: bold;
    color: #244631;
}

.book-btn {
    display: block;
    margin: 15px;
    padding: 11px 20px;
    background: #244631;
    color: white;
    border: none;
    border-radius: 7px;
    cursor: pointer;
    font-size: 15px;
}

.book-btn:hover {
    background: #315b40;
}

/* Booking popup */
.booking-modal {
    display: none !important;
    position: fixed;
    inset: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.72);
    z-index: 99999;
    justify-content: center;
    align-items: center;
    padding: 15px;
}

.booking-modal.show {
    display: flex !important;
}

.booking-box {
    background: #fffdf5;
    color: #294432;
    width: 100%;
    max-width: 450px;
    max-height: 90vh;
    overflow-y: auto;
    padding: 30px;
    border-radius: 15px;
    position: relative;
    box-shadow: 0 10px 35px rgba(0,0,0,.3);
}

.booking-box h2 {
    color: #244631;
    margin-bottom: 10px;
}

.booking-box form {
    display: flex;
    flex-direction: column;
    gap: 12px;
    margin-top: 20px;
}

.booking-box input,
.booking-box select {
    width: 100%;
    padding: 12px;
    border: 1px solid #ccc;
    border-radius: 7px;
    font-size: 15px;
}

.booking-box button[type="submit"] {
    padding: 13px;
    background: #244631;
    color: white;
    border: none;
    border-radius: 7px;
    cursor: pointer;
    font-size: 16px;
}

.booking-box button[type="submit"]:hover {
    background: #315b40;
}

.close-booking {
    position: absolute;
    right: 15px;
    top: 8px;
    border: none;
    background: none;
    color: #244631;
    font-size: 30px;
    cursor: pointer;
}

.booking-success {
    display: none;
    margin-top: 15px;
    padding: 14px;
    background: #e5f2e7;
    color: #244631;
    border-radius: 8px;
    text-align: center;
}

.booking-success.show {
    display: block;
}
</style>
</head>

<body>

<header>
    <h1>🍃 WanderNest</h1>
    <nav>
        <a href="home.jsp">Home</a>
        <a href="#destinations">Destinations</a>
        <a href="#packages">Packages</a>
        <a href="#about">About</a>
        <a href="logout">Logout</a>
    </nav>
</header>

<div class="hero">
    <div>
        <h2>Explore the Beauty of India</h2>
        <p>Your journey into nature begins here. Discover beautiful destinations, peaceful landscapes and affordable travel packages with WanderNest.</p>
        <a href="#packages" class="explore">Explore Packages</a>
    </div>
</div>

<section class="destinations" id="destinations">
    <h2>Popular Destinations</h2>

    <div class="cards">
        <div class="place">
            <img src="https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=85" alt="Ooty hills">
            <h3>Ooty</h3>
        </div>

        <div class="place">
            <img src="https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=900&q=85" alt="Coorg forest">
            <h3>Coorg</h3>
        </div>

        <div class="place">
            <img src="https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?auto=format&fit=crop&w=900&q=85" alt="Goa beach">
            <h3>Goa</h3>
        </div>
    </div>
</section>

<section class="destinations" id="packages">
    <h2>Our Travel Packages</h2>
    <p>Choose your next unforgettable journey</p>

    <div class="cards">

        <div class="place package-card">
            <img src="https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=85" alt="Ooty scenic hills">
            <h3>Ooty & Coonoor</h3>
            <p>Duration: 2 Nights / 3 Days</p>
            <p>Hill stations, tea gardens and scenic train journeys.</p>
            <p class="package-price">₹8,999 / person</p>
            <button type="button" class="book-btn" data-destination="Ooty & Coonoor">Book Now</button>
        </div>

        <div class="place package-card">
            <img src="https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=900&q=85" alt="Coorg green forest">
            <h3>Coorg</h3>
            <p>Duration: 3 Nights / 4 Days</p>
            <p>Coffee estates, waterfalls and mountain views.</p>
            <p class="package-price">₹13,499 / person</p>
            <button type="button" class="book-btn" data-destination="Coorg">Book Now</button>
        </div>

        <div class="place package-card">
            <img src="https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?auto=format&fit=crop&w=900&q=85" alt="Goa beach">
            <h3>Goa</h3>
            <p>Duration: 3 Nights / 4 Days</p>
            <p>Beaches, coastal attractions and relaxing sunsets.</p>
            <p class="package-price">₹11,999 / person</p>
            <button type="button" class="book-btn" data-destination="Goa">Book Now</button>
        </div>

        <div class="place package-card">
            <img src="https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?auto=format&fit=crop&w=900&q=85" alt="Kerala backwaters">
            <h3>Kerala</h3>
            <p>Duration: 4 Nights / 5 Days</p>
            <p>Munnar, backwaters and green landscapes.</p>
            <p class="package-price">₹13,999 / person</p>
            <button type="button" class="book-btn" data-destination="Kerala">Book Now</button>
        </div>

        <div class="place package-card">
            <img src="https://images.unsplash.com/photo-1566837497312-7be7830ae9b1?auto=format&fit=crop&w=900&q=85" alt="Kashmir mountains and valley">
            <h3>Kashmir</h3>
            <p>Duration: 4 Nights / 5 Days</p>
            <p>Snow-covered mountains, valleys and lakes.</p>
            <p class="package-price">₹14,999 / person</p>
            <button type="button" class="book-btn" data-destination="Kashmir">Book Now</button>
        </div>

        <div class="place package-card">
            <img src="https://images.unsplash.com/photo-1544551763-46a013bb70d5?auto=format&fit=crop&w=900&q=85" alt="Andaman island beach">
            <h3>Andaman</h3>
            <p>Duration: 4 Nights / 5 Days</p>
            <p>Clear waters, islands and beautiful beaches.</p>
            <p class="package-price">₹22,999 / person</p>
            <button type="button" class="book-btn" data-destination="Andaman">Book Now</button>
        </div>

    </div>
</section>

<section class="about" id="about">
    <h2>About WanderNest</h2>
    <p>
        WanderNest helps travellers explore beautiful destinations across India
        with affordable packages and a simple booking experience.
    </p>
</section>

<!-- BOOKING POPUP -->
<div id="bookingModal" class="booking-modal">
    <div class="booking-box">

        <button type="button" id="closeBooking" class="close-booking" aria-label="Close">&times;</button>

        <h2>🍃 Book Your Trip</h2>
        <p>Start planning your next getaway!</p>

        <form id="bookingForm">
            <input type="text" name="customerName" placeholder="Your Full Name" required>

            <input type="tel" name="phone"
                   placeholder="Phone Number"
                   pattern="[0-9]{10}"
                   maxlength="10"
                   minlength="10"
                   inputmode="numeric"
                   required>

            <input type="email" name="email" placeholder="Email Address" required>

            <select name="destination" id="bookingDestination" required>
                <option value="">Select Destination</option>
                <option value="Ooty & Coonoor">Ooty & Coonoor</option>
                <option value="Coorg">Coorg</option>
                <option value="Goa">Goa</option>
                <option value="Kerala">Kerala</option>
                <option value="Kashmir">Kashmir</option>
                <option value="Andaman">Andaman</option>
            </select>

            <input type="date" name="travelDate" required>

            <input type="number" name="travellers"
                   placeholder="Number of Travellers"
                   min="1"
                   step="1"
                   required>

            <button type="submit">Submit Booking</button>
        </form>

        <div id="bookingSuccess" class="booking-success">
            <h3>Booking Submitted Successfully! 🎉</h3>
            <p>Thank you for choosing WanderNest. Your booking details have been saved.</p>
        </div>

    </div>
</div>

<footer>
    <p>© 2026 WanderNest | Your journey into nature begins here.</p>
</footer>

<script src="script.js"></script>

<script>
document.addEventListener("DOMContentLoaded", function () {

    const modal = document.getElementById("bookingModal");
    const destination = document.getElementById("bookingDestination");
    const closeButton = document.getElementById("closeBooking");
    const bookingForm = document.getElementById("bookingForm");
    const successMessage = document.getElementById("bookingSuccess");

    // Open popup for every package
    document.querySelectorAll(".book-btn").forEach(function (button) {
        button.addEventListener("click", function (event) {
            event.preventDefault();

            destination.value = button.getAttribute("data-destination");
            bookingForm.reset();
            successMessage.classList.remove("show");
            bookingForm.style.display = "flex";

            modal.classList.add("show");
        });
    });

    // Close popup
    closeButton.addEventListener("click", function () {
        modal.classList.remove("show");
    });

    // Close outside popup
    modal.addEventListener("click", function (event) {
        if (event.target === modal) {
            modal.classList.remove("show");
        }
    });

    // Escape key
    document.addEventListener("keydown", function (event) {
        if (event.key === "Escape") {
            modal.classList.remove("show");
        }
    });

    // Minimum travel date
    const dateInput = document.querySelector('input[name="travelDate"]');

    const today = new Date();
    const localDate = new Date(
        today.getTime() - today.getTimezoneOffset() * 60000
    ).toISOString().split("T")[0];

    dateInput.min = localDate;

    bookingForm.addEventListener("submit", async function (event) {
    event.preventDefault();

    const booking = {
        customerName: bookingForm.elements["customerName"].value,
        phone: bookingForm.elements["phone"].value,
        email: bookingForm.elements["email"].value,
        destination: destination.value,
        travelDate: bookingForm.elements["travelDate"].value,
        travellers: bookingForm.elements["travellers"].value
    };

    try {
        const response = await fetch("bookings", {
            method: "POST",
            headers: {
                "Content-Type": "application/x-www-form-urlencoded"
            },
            body: new URLSearchParams(booking)
        });

        if (!response.ok) {
            throw new Error("Booking could not be saved.");
        }

        bookingForm.style.display = "none";
        successMessage.classList.add("show");

    } catch (error) {
        alert("Unable to save your booking. Please make sure Tomcat is running and try again.");
        console.error(error);
    }
});

});
</script>

</body>
</html>
