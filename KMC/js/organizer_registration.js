
function togglePassword(id, iconId) {
    var txt = document.getElementById(id);
    var icon = document.getElementById(iconId);

    if (txt.type === "password") {
        txt.type = "text";
        icon.classList.remove("fa-eye");
        icon.classList.add("fa-eye-slash");
    } else {
        txt.type = "password";
        icon.classList.remove("fa-eye-slash");
        icon.classList.add("fa-eye");
    }
}