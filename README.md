# Базы данных

Лабораторные работы по курсу «Базы данных». СУБД — MS SQL Server, язык — Transact-SQL.

## Содержание

| Работа | Тема | Скрипт |
|--------|------|--------|
| laba_1 | Создание и настройка базы данных: `CREATE DATABASE` с явным описанием файлов данных и журнала, `ALTER DATABASE`, `sp_helpdb` | [laba_1.sql](laba_1/laba_1.sql) |
| laba_2 | База `BookShopDB`: создание таблиц (`Authors`, `Books`, `BookAuthor`), `IDENTITY`, `DEFAULT`, изменение структуры через `ALTER TABLE`, `sp_help` | [laba_2.sql](laba_2/laba_2.sql) |
| laba_3 | База `ShopDB`: ограничения целостности `CHECK`, `UNIQUE`, `PRIMARY KEY`, наполнение таблицы `Goods` данными | [laba_3.sql](laba_3/laba_3.sql) |
| laba_4 | Соединения таблиц: `CROSS JOIN`, `INNER JOIN`, соединение через `WHERE`, внешние ключи между `Departments` и `Goods` | [laba_4.sql](laba_4/laba_4.sql) |

## Как запускать

Открыть скрипт в SQL Server Management Studio и выполнять по блокам — работы идут последовательно, `laba_4` продолжает базу `ShopDB`, созданную в `laba_3`.

`laba_1` создаёт файлы БД в каталоге `C:\ssms_databases` — либо создайте эту папку, либо поправьте пути в `FILENAME`.
