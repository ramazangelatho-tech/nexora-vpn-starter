

<!DOCTYPE html>

<html lang="ru">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1">

<meta name="theme-color" content="#080d1b">

<title>Nexora VPN — Premium</title>

<style>

*{box-sizing:border-box}

body{

margin:0;padding:24px 18px;

background:#080d1b;color:#f5f7ff;

font-family:-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;

}

main{max-width:900px;margin:auto}

header{

display:flex;justify-content:space-between;

align-items:center;padding:15px 0 35px;

}

.logo{font-size:23px;font-weight:800;letter-spacing:3px}

.logo span{color:#65caff}

.tag{color:#79dabb;font-size:12px}

h1{font-size:36px;margin-top:30px}

.sub{color:#9ba8bd;line-height:1.7}

.panel{

background:linear-gradient(145deg,#192642,#10172a);

border:1px solid #2c3c5a;

border-radius:24px;padding:24px;margin-top:25px;

}

.center{text-align:center}

.status{color:#79dabb;letter-spacing:2px;font-size:13px}

.circle{

width:170px;height:170px;border-radius:50%;

border:2px solid #6485ff;margin:28px auto;

display:grid;place-items:center;

box-shadow:0 0 45px #5477ff40;

}

.circle span{font-size:55px;color:#8dcaff;font-weight:800}

button,select{

width:100%;padding:16px;border-radius:13px;

border:1px solid #344565;background:#192642;

color:white;font-size:16px;

}

button{cursor:pointer}

.connect{

background:linear-gradient(100deg,#7886ff,#54c9e8);

color:#071126;font-weight:800;border:0;

}

.grid{

display:grid;grid-template-columns:1fr 1fr;

gap:14px;margin-top:20px;

}

.tile{

background:#111c30;border:1px solid #293957;

border-radius:16px;padding:18px;

}

.tile small{color:#9ba8bd}

.tile p{font-size:18px}

h2{font-size:21px;margin-top:30px}

.note{font-size:12px;color:#9ba8bd;line-height:1.6}

footer{text-align:center;color:#8492aa;padding:35px 0}

@media(max-width:450px){

h1{font-size:30px}

.grid{grid-template-columns:1fr}

}

</style>

</head>

<body>

<main>

<header>

<div class="logo">NEXORA<span>VPN</span></div>

<div class="tag">● PREMIUM</div>

</header>

<h1>Твой личный кабинет</h1>

<p class="sub">Твоя приватность. Твои правила. Всё под контролем.</p>

<div class="panel center">

<div class="status" id="status">● DEMO MODE</div>

<div class="circle"><span>N</span></div>

<h2 id="connection">Не подключено</h2>

<p class="sub" id="description">Выбери сервер для демонстрации интерфейса.</p>

<button class="connect" id="connect">Подключить</button>

<p class="note">Демонстрационный режим. VPN-трафик не передаётся.</p>

</div>

<h2>Выбор сервера</h2>

<div class="panel">

<p class="sub">Выбери расположение сервера</p>

<select id="country">

<option value="Нидерланды">🇳🇱 Нидерланды</option>

<option value="Германия">🇩🇪 Германия</option>

<option value="Франция">🇫🇷 Франция</option>

<option value="США">🇺🇸 США</option>

<option value="Великобритания">🇬🇧 Великобритания</option>

</select>

</div>

<h2>Мой аккаунт</h2>

<div class="grid">

<div class="tile"><small>Тариф</small><p>Free Demo</p></div>

<div class="tile"><small>Статус</small><p>Демо-режим</p></div>

<div class="tile"><small>Сервер</small><p id="server">Нидерланды</p></div>

<div class="tile"><small>Платформа</small><p>Web</p></div>

</div>

<h2>Настройки</h2>

<div class="panel">

<p>Профиль пользователя</p>

<p class="sub">Дополнительные функции появятся в следующих обновлениях.</p>

<button onclick="alert('Настройки скоро появятся!')">Настройки аккаунта</button>

</div>

<footer>

NEXORA VPN © 2026

<p class="note">Privacy • Security • Premium experience</p>

</footer>

</main>

<script>

const connect=document.getElementById('connect');

const country=document.getElementById('country');

let demo=false;

country.addEventListener('change',()=>{

document.getElementById('server').textContent=country.value;

});

connect.addEventListener('click',()=>{

demo=!demo;

document.getElementById('connection').textContent=

demo?'Демо включено':'Не подключено';

document.getElementById('status').textContent=

demo?'● DEMO ACTIVE':'● DEMO MODE';

document.getElementById('description').textContent=

demo?'Выбран сервер: '+country.value:

'Выбери сервер для демонстрации интерфейса.';

connect.textContent=demo?'Отключить демо':'Подключить';

});

</script>

</body>

</html>
