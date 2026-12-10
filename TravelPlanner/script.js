
document.addEventListener("DOMContentLoaded", function () {

    // User and Admin selection
    const loginType = document.getElementById("loginType");
    const roleButtons = document.querySelectorAll(".role-option");

    roleButtons.forEach(function (button) {
        button.addEventListener("click", function () {

            roleButtons.forEach(function (btn) {
                btn.classList.remove("active");
            });

            button.classList.add("active");

            if (loginType) {
                loginType.value = button.dataset.role;
            }
        });
    });

    // Show or hide password
    const passwordInput = document.getElementById("password");
    const togglePassword = document.getElementById("togglePassword");

    if (togglePassword && passwordInput) {
        togglePassword.addEventListener("click", function () {

            passwordInput.type =
                passwordInput.type === "password" ? "text" : "password";

            togglePassword.textContent =
                passwordInput.type === "password" ? "👁️" : "🙈";
        });
    }

});
