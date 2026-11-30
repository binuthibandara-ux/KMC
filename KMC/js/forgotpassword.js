

document.addEventListener("DOMContentLoaded", function () {

    const togglePassword = document.getElementById("toggleConfirmPassword");
    const passwordInput = document.getElementById("txtConfirmPassword");
    const toggleIcon = document.getElementById("toggleConfirmIcon");

    if (togglePassword) {
        togglePassword.addEventListener("click", function () {

            const type = passwordInput.type === "password" ? "text" : "password";
            passwordInput.type = type;

            // Change icon
            if (type === "text") {
                toggleIcon.classList.remove("fa-eye");
                toggleIcon.classList.add("fa-eye-slash");
            } else {
                toggleIcon.classList.remove("fa-eye-slash");
                toggleIcon.classList.add("fa-eye");
            }
        });
    }

});
