CREATE TABLE users (
                       id SERIAL PRIMARY KEY,
                       name VARCHAR(100),
                       email VARCHAR(100) UNIQUE
);

INSERT INTO users (name, email) VALUES
                                    ('Alice Smith', 'alice@example.com'),
                                    ('Bob Johnson', 'bob@example.com');