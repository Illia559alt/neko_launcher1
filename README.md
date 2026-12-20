# Neko Launcher

Затишний лаунчер для Minecraft на Electron: темний інтерфейс з персиковими акцентами, **пошук Java на комп'ютері, вибір власного шляху до Java** і запуск гри (Fabric або Forge).

## Запуск

Потрібен [Node.js](https://nodejs.org) 18+.

```bash
npm install
npm start
```

Перевірка логіки (без вікна): `npm test`

## Інсталер (Setup.exe)

Замість bat/cmd для користувачів тепер є **справжній інсталер** з вікном у стилі лаунчера: вибір папки, галочки ярликів, кнопка «Установити», прогрес, «Запустити після встановлення». Є й деінсталятор (`Uninstall Neko Launcher.exe` у папці встановлення + запис у «Програми та компоненти»).

Зібрати (один раз, на Windows з Node.js 18+):

```bash
npm run build:installer      # або двічі клікнути build-exe.bat
```

Результат: `release/Neko-Launcher-Setup-<версія>.exe` – його і віддаєш людям.

**Режими**
- За замовчуванням лаунчер **вбудовано** в інсталер (працює без інтернету, файл важчий).
- Хочеш, щоб інсталер **качав** лаунчер: впиши посилання в `installer/config.json` → `"downloadUrl"`, завантаж туди `release/launcher.zip` (після збірки) і перезбери. Інсталер стане малим.

Запуск інсталера без збірки (для перегляду): `cd installer && npm install && npm start`.

## Java: вибір і шлях

Відкрий **Settings → Java**. Є три способи:

1. **Auto** (за замовчуванням) – лаунчер сам бере найкращу Java для обраної версії Minecraft (точна версія, інакше найближча новіша).
2. **Список знайдених Java** – лаунчер шукає на всіх дисках (C:, D:, …): `JAVA_HOME`, `PATH`, `Program Files\Java`, Adoptium, Microsoft, Zulu, Corretto, `.jdks`, Java від офіційного Minecraft Launcher. Клікни потрібну.
3. **Свій шлях** – кнопки **Choose java.exe…** / **Choose Java folder…** або вставити шлях вручну (`D:\Java\jdk-21` чи `...\bin\java.exe` – обидва варіанти працюють). Лаунчер перевіряє, що це справді Java, і показує її версію.

Вибір зберігається. Якщо Java не знайдено або вона застара для версії гри (наприклад, потрібна Java 21, а обрана 17), PLAY покаже причину і відкриє Settings → Java.

Основні версії: Minecraft 1.21+ і нові версії потребують Java 21+, 1.18–1.20.4 – Java 17, старіші – Java 8.

## Як працює PLAY

1. Бере список версій із серверів Mojang (кеш лишається для офлайну).
2. Підбирає Java (див. вище).
3. Fabric: завантажує профіль із meta.fabricmc.net. Forge: завантажує офіційний інсталятор і запускає його вибраною Java.
4. Докачує клієнт, бібліотеки й assets, запускає гру. Лог: `<папка гри>/logs/launcher-latest.log`.

Папка гри за замовчуванням: `%APPDATA%\.neko-launcher` (змінюється в Settings).

## Важливі обмеження

- **Лише офлайн-профіль** (ім'я задається в Skins). Одиночна гра і сервери в offline-режимі працюють, сервери з перевіркою акаунта Microsoft – ні. Скіни Mojang не завантажуються.
- Для Fabric зазвичай потрібен ще мод Fabric API (клади в папку mods).
- Установку Forge я не міг перевірити наживо; якщо інсталятор впаде, текст помилки з'явиться в статусі.
- Новини в картках – статичні заглушки.

## Структура

```
assets/banner.webp          чистий фон-банер (без тексту)
docs/reference-mockup.webp  референс макета
src/main/                   Electron: вікно, IPC, пошук Java, запуск Minecraft
  java-finder.js            пошук/перевірка/вибір Java
  minecraft.js              версії, завантаження, Fabric/Forge, запуск
src/renderer/
  index.html
  styles/                   theme, layout, components, views, animations
  js/components/            titlebar (лапка), sidebar, home, dropdown, bottombar
  js/views/                 versions, mods, skins, settings (вибір Java)
test/selftest.js            перевірка логіки
```

## Анімації

Усе на CSS без бібліотек: fade-in вікна, каскадна поява елементів (крок 55 мс), лапка (hover: scale 1.12 + glow + похитування + «слідочки», клік: bounce), плавний індикатор вкладок, підйом PLAY і карток на hover, плавне розкриття списків. Поважає `prefers-reduced-motion`.

## Отримати Setup.exe без командного рядка (GitHub)

1. Створи на github.com новий репозиторій і завантаж туди всі файли цієї папки (Add file → Upload files).
2. Відкрий вкладку **Actions** → **Build Neko Launcher Setup.exe** → кнопка **Run workflow**.
3. Через кілька хвилин відкрий завершений запуск і внизу, в **Artifacts**, скачай `Neko-Launcher-Setup` – усередині `Neko Launcher Setup.exe` з іконкою лапки.
