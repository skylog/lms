# Conference Booking WebApp

Веб-приложение для учёта заявок на бронирование конференц-залов. Реализовано на Delphi с использованием MS SQL Server. Поддерживает оформление заявок, просмотр списка заявок и справочник залов.

## Содержимое проекта

- `/Booking/` — WebModule-приложение на Delphi
- `/database/` — SQL-скрипт для создания базы данных
- `/Booking/public` — HTML-страницы: форма заявки, админка, справочник залов
- `README.md` — текущий файл
- `webapp_systems_analysis.md` — Анализ информационных систем, построенных на WEB-архитектуре

## Используемые технологии

- **Delphi 12 Alexandria (RAD Studio 12)** — серверная логика и маршруты (WebBroker)
- **Microsoft SQL Server** — база данных заявок и залов
- **HTML + CSS** — простой UI (без JavaScript-фреймворков)
- **Web Server Application (standalone)** — запуск как локального HTTP-сервера без IIS

## Установка и запуск

1. Создайте базу данных `ConferenceDB` и выполните скрипт `database/conference_schema.sql` в SQL Server.
2. Откройте `ConferenceBooking.dpr` в RAD Studio 12 (Delphi Alexandria).
3. Соберите и запустите проект как Web Server Application (Standalone).
4. Перейдите в браузере по адресу:  
   `http://localhost:8080/`

## Страницы интерфейса

- `/` — главная страница с меню
- `/form` — оформление заявки на бронирование
- `/admin` — просмотр списка заявок (админ)
- `/rooms` — справочник доступных залов

## API

- `GET /api/rooms` — получить список залов
- `GET /api/bookings` — получить список заявок
- `POST /api/bookings` — отправить заявку на бронирование