-- Таблица сотрудников
-- Каждый сотрудник может иметь начальника (manager_id),
-- который также является сотрудником (рекурсивная связь).
-- У топ-менеджера (CEO) поле manager_id = NULL.
CREATE TABLE IF NOT EXISTS employee (
    id             SERIAL PRIMARY KEY,
    employee_name  VARCHAR(250) NOT NULL,
    department     VARCHAR(250) NOT NULL,
    manager_id     INTEGER NULL REFERENCES employee(id)
);