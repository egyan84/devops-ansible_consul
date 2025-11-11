CREATE TABLE IF NOT EXISTS test_data (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    description TEXT
);

INSERT INTO test_data (name, description) VALUES
('Item1', 'First test record'),
('Item2', 'Second test record'),
('Item3', 'Third test record');