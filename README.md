# Система управления проживанием в отеле «Север»

**Барыкин Г. Д. · С22-702 · НИЯУ МИФИ**<br>
Фреймворки в веб-разработке · 9-й семестр · Вариант 1

Веб-приложение помогает администратору подобрать свободный номер, оформить проживание и подготовить документы для гостя. Гость может посмотреть фотографии номеров, найти подходящий вариант на нужные даты и скачать документы по своим бронированиям.

## Как работает бронирование

1. Администратор задаёт даты заезда и выезда, вместимость, тип номера и диапазон цен. Список свободных номеров обновляется без перезагрузки страницы.
2. В форме бронирования администратор выбирает гостя или создаёт его карточку. При смене дат или номера форма пересчитывает стоимость проживания.
3. Перед сохранением приложение проверяет, свободен ли номер. В день выезда одного гостя можно заселить следующего.
4. Из карточки бронирования можно скачать подтверждение и счёт в формате Word. Администратору также доступны два отчёта Excel — бронирования за период и количество броней по каждому номеру.

## Лабораторные работы

Ссылки ведут на коммиты с результатами каждой работы.

| № | Тема |
|---|---|
| [01](https://github.com/Pudgick/hotel_management/commit/eb7d613e95ab3c62a33c5f54bf6375a74a453b0d) | Rails 7.1.6, PostgreSQL и главная страница |
| [02](https://github.com/Pudgick/hotel_management/commit/f63a479f95a355b4056e9d86ba12d42faa3ab8c8) | Страницы на Slim и общая навигация |
| [03](https://github.com/Pudgick/hotel_management/commit/7dc06eb8dfb471dfa5b44ecac2419a70cf2623b2) | Номера, гости, бронирования и миграции |
| [04](https://github.com/Pudgick/hotel_management/commit/b81ff4f3fdff744891bdfad9769cbc2aef7a2628) | Связи моделей и демонстрационные данные |
| [05](https://github.com/Pudgick/hotel_management/commit/118cadb30c3e6b6d5dfc6c6037c8df1bb533f0cd) | Проверки номеров, email и дат проживания |
| [06](https://github.com/Pudgick/hotel_management/commit/c8fdf6653992f3db67d30b328bcd8e206e8dec2e) | Статус pending и блокировка пересекающихся бронирований |
| [07](https://github.com/Pudgick/hotel_management/commit/26a06dd38c31b646700504c0d83972c2a6f21807) | REST, навигация по спискам, Bootstrap и jQuery |
| [08](https://github.com/Pudgick/hotel_management/commit/979a6dc2c117085e991446ee3e32f49fa7e57193) | Каталог номеров, карточки и оформление отеля |
| [09](https://github.com/Pudgick/hotel_management/commit/91c4a58395d23ed3cf97c3cca65896a3ebd97e92) | Формы, управление записями и расчёт стоимости проживания |
| [10](https://github.com/Pudgick/hotel_management/commit/50366892db42fc7347c08202d0d2e0e9c043267f) | Devise, роли, личные брони и поиск свободных номеров |
| [11](https://github.com/Pudgick/hotel_management/commit/66819a06ef4fc7895d72c3c011c4e05bcc19020c) | Миниатюры фотографий, оригиналы и приватные документы |
| [12](https://github.com/Pudgick/hotel_management/commit/152c0d0082e9772b8378b89a3bfeddf50348394f) | Поиск и фильтрация через Turbo Frame и Turbo Stream |
| [13](https://github.com/Pudgick/hotel_management/commit/2d34a1b4a3e88fc5969daa5b55c9b89f461f4527) | Создание гостя с несколькими бронями и брони с новым гостем |
| [14](https://github.com/Pudgick/hotel_management/commit/6bca04e2195edbf1c589a7259be60559573a6f31) | Тесты моделей, контроллеров, прав доступа и вложенных форм |
| [15](https://github.com/Pudgick/hotel_management/commit/23cac255e38bdccf8ba860a0d76ca41080c9d33c) | Excel-отчёты по бронированиям за период и загрузке номеров |
| [16](https://github.com/Pudgick/hotel_management/commit/274b4f8c46354515069334fe8e4f24054bde7332) | Подтверждение бронирования и счёт в Word, запуск проекта |
