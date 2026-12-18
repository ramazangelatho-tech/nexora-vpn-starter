const form = document.querySelector("#waitlist-form");
const message = document.querySelector("#form-message");

form.addEventListener("submit", (event) => {
  event.preventDefault();
  const email = new FormData(form).get("email");

  // Демонстрационный интерфейс: адрес не сохраняется и не отправляется.
  if (email) {
    message.textContent = "Спасибо! Это демонстрация — отправка данных пока не подключена.";
    form.reset();
  }
});
