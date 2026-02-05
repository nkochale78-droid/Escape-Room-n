let currentRoom = localStorage.getItem("room") || 1;
let lives = 3;
let time = 120;

const unlockSound = document.getElementById("unlock");
const errorSound = document.getElementById("error");
const winSound = document.getElementById("win");

showRoom(currentRoom);

function showRoom(num) {
  document.querySelectorAll(".room").forEach(r => r.classList.remove("active"));
  const room = document.getElementById(`room${num}`);
  if (room) room.classList.add("active");
  document.getElementById("roomNum").innerText = num;
}

function checkAnswer(room, correct) {
  const input = document.getElementById(`ans${room}`).value.toLowerCase().trim();

  if (input === correct) {
    unlockSound.play();
    currentRoom++;
    localStorage.setItem("room", currentRoom);

    if (currentRoom <= 4) {
      showRoom(currentRoom);
    } else {
      winSound.play();
      endGame("success");
    }
  } else {
    lives--;
    errorSound.play();
    document.getElementById("lives").innerText = lives;

    if (lives <= 0) endGame("fail");
  }
}

function endGame(type) {
  document.querySelectorAll(".room").forEach(r => r.classList.remove("active"));
  document.getElementById(type).classList.add("active");
  localStorage.clear();
}

setInterval(() => {
  time--;
  document.getElementById("timer").innerText = time;
  if (time <= 0) endGame("fail");
}, 1000);

function restart() {
  localStorage.clear();
  location.reload();
}
