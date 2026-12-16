# Отель «Север» · Вариант 1

Ruby 3.3.8, Rails 7.1.6, PostgreSQL. История ветки main содержит по одному коммиту на каждую из 16 лабораторных работ.

## Первый запуск в macOS

Откройте терминал в распакованной папке проекта. При наличии Homebrew установите недостающие зависимости. Если PostgreSQL уже запущен, используйте существующий сервер с правом создания баз и пропустите установку второго сервера.

```bash
brew install rbenv ruby-build postgresql@17
brew services start postgresql@17
eval "$(rbenv init - zsh)"
rbenv install -s 3.3.8
gem install bundler -v 2.6.7
bin/start
```

Откройте http://127.0.0.1:3000. При первом заполнении базы терминал выведет пароли для admin@example.com и guest1@example.com … guest3@example.com. Сохраните их локально. Повторный запуск выполняется командой `bin/start`. Для остановки нажмите Ctrl+C. Для проверки выполните `bin/rails test`.

Если пароли потеряны, запустите из папки проекта в окружении rbenv

```bash
bin/rails runner 'User.find_each { |u| p = SecureRandom.hex(9); u.update!(password: p); puts "#{u.email} — #{p}" }'
```

Эта команда заменяет пароли всех пользователей локальной учебной базы. Используйте только вымышленные данные и тестовые файлы. В проекте jQuery UI и Bootstrap JS загружаются с CDN. Без сети для ввода дат остаётся встроенный календарь браузера.

## Сдача

На GitHub создайте пустой публичный репозиторий без README. В команде ниже замените YOUR_LOGIN на свой логин. Не запускайте git init, папка уже содержит историю.

```bash
git log --oneline --reverse
git remote add origin https://github.com/YOUR_LOGIN/hotel_management.git
git push -u origin main
bin/links
```

Команда bin/links выводит ссылки на коммиты для отправки по заданиям на online.mephi.ru.
