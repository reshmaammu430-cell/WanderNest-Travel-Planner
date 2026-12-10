public class Main {
public static void main(String[] args) {
User user = new User(
"NatureLover",
"travel123",
"[traveler@gmail.com](mailto:traveler@gmail.com)"
);
    if (user.register(user)) {
        System.out.println("Registration successful!");
    }

    if (user.login("NatureLover", "travel123")) {
        System.out.println("Login successful!");
    } else {
        System.out.println("Login failed!");
    }
}

}
