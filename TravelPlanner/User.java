 public class User implements UserOperations {
private String username;
private String password;
private String email;

public User(String username, String password, String email) {
    this.username = username;
    this.password = password;
    this.email = email;
}

public boolean validate() {
    return username != null && !username.trim().isEmpty()
            && password != null && password.length() >= 6
            && email != null && email.contains("@");
}

public void displayUser() {
    System.out.println("Username: " + username);
    System.out.println("Email: " + email);
}

public String getUsername() {
    return username;
}

public String getEmail() {
    return email;
}

@Override
public boolean register(User user) {
    return user != null && user.validate();
}

@Override
public boolean login(String username, String password) {
    return this.username.equals(username)
            && this.password.equals(password);
}

}
