// Midnight on January 1, 2027, in Oklahoma (CST).
const newYear = new Date("2027-01-01T00:00:00-06:00").getTime();

function updateCountdown() {
    const now = Date.now();
    const remaining = newYear - now;

    if (remaining <= 0) {
        document.getElementById("headline").textContent = "Happy New Year!";
        document.getElementById("countdown").style.display = "none";
        document.getElementById("message").textContent =
            "May 2027 bring you renewed faith, strength, and hope.";

        document.body.classList.add("celebrating");
        return;
    }

    const totalSeconds = Math.ceil(remaining / 1000);

    const days = Math.floor(totalSeconds / 86400);
    const hours = Math.floor((totalSeconds % 86400) / 3600);
    const minutes = Math.floor((totalSeconds % 3600) / 60);
    const seconds = totalSeconds % 60;

    document.getElementById("days").textContent =
        String(days).padStart(2, "0");

    document.getElementById("hours").textContent =
        String(hours).padStart(2, "0");

    document.getElementById("minutes").textContent =
        String(minutes).padStart(2, "0");

    document.getElementById("seconds").textContent =
        String(seconds).padStart(2, "0");
}

updateCountdown();
setInterval(updateCountdown, 250);

// Fullscreen control
document.getElementById("fullscreen").addEventListener("click", () => {
    document.documentElement.requestFullscreen();
});