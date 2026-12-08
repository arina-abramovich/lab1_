-- ТАБЛИЦА 1. РАУНДЫ
CREATE TABLE rounds (
    round_id SERIAL PRIMARY KEY,
    location VARCHAR(100) NOT NULL,
    start_time TIMESTAMP NOT NULL,
    duration_minutes INTEGER NOT NULL,
    start_x NUMERIC(10,2),
    start_y NUMERIC(10,2),
    team_count INTEGER NOT NULL
);
 
-- ТАБЛИЦА 2. ИТОГИ РАУНДОВ        
CREATE TABLE rounds_results (
    character_id INTEGER NOT NULL,
    round_id INTEGER NOT NULL REFERENCES rounds(round_id),
    user_id INTEGER NOT NULL,
    experience_points INTEGER DEFAULT 0,
    team_rating NUMERIC(5,2),
    strikes INTEGER DEFAULT 0,
    time_in_round INTEGER,
    team_won BOOLEAN DEFAULT FALSE,
    disconnected BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (character_id, round_id, user_id)