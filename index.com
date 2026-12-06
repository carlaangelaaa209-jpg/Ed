<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Your Song Surprise</title>
  <style>
    :root {
      --bg-color: #14111f;
      --text-color: #ffffff;
      --accent-color: #ff6b9d;
    }

    body {
      font-family: system-ui, -apple-system, sans-serif;
      text-align: center;
      padding: 3.5rem 1.5rem;
      background: var(--bg-color);
      color: var(--text-color);
      margin: 0;
    }

    #status {
      font-size: 1.75rem;
      margin-bottom: 0.75rem;
    }

    #subtext {
      color: #d4cfe6;
      margin-bottom: 1.5rem;
    }

    #countdown {
      font-size: 2.25rem;
      font-weight: 700;
      color: var(--accent-color);
    }
  </style>
</head>
<body>
  <h1 id="status">Hold on—not time yet!</h1>
  <p id="subtext">Come back when the timer hits zero to hear the song.</p>
  <div id="countdown"></div>

  <script>
    // Unlock date & time: Dec 24, 2026 at 1:00 PM Philippine Time (+08:00)
    const unlockAt = new Date("2026-12-24T13:00:00+08:00").getTime();

    // Your song link: Ed Sheeran - Photograph
    const domain = "https://youtube.com";
    const path = "/watch?v=";
    const videoId = "jDUYWjf-2kQ";
    const songUrl = domain + path + videoId;

    // Message shown once unlocked
    const unlockedMessage = "It's time! Taking you to the song...";

    function checkUnlock() {
      const now = Date.now();
      const diff = unlockAt - now;

      if (diff <= 0) {
        document.getElementById("status").textContent = unlockedMessage;
        document.getElementById("subtext").textContent = "";
        document.getElementById("countdown").textContent = "";
        window.location.replace(songUrl);
        return;
      }

      const days = Math.floor(diff / (1000 * 60 * 60 * 24));
      const hours = Math.floor((diff / (1000 * 60 * 60)) % 24);
      const minutes = Math.floor((diff / (1000 * 60)) % 60);
      const seconds = Math.floor((diff / 1000) % 60);

      document.getElementById("countdown").textContent =
        `${days}d ${hours}h ${minutes}m ${seconds}s`;
    }

    checkUnlock();
    setInterval(checkUnlock, 1000);
  </script>
</body>
</html>
