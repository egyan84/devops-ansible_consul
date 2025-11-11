-- Создаём таблицу
CREATE TABLE IF NOT EXISTS test_data (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    description TEXT
);

-- Вставляем данные, только если таблица пуста
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM test_data) THEN
        INSERT INTO test_data (name, description) VALUES
        ('Item1', 'First test record'),
        ('Item2', 'Second test record'),
        ('Item3', 'Third test record');
    END IF;
END $$;