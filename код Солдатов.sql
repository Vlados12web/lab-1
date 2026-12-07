CREATE TABLE faculties (
    faculty_id SERIAL PRIMARY KEY,
    faculty_name VARCHAR(150) NOT NULL,
    foundation_date DATE NOT NULL,
    activity_type VARCHAR(150),
    max_students INTEGER NOT NULL CHECK (max_students > 0)
);

-- 2. Зависимая таблица «Группы» (с каскадным обновлением и удалением)
CREATE TABLE groups (
    group_number VARCHAR(20) PRIMARY KEY,
    max_people INTEGER NOT NULL CHECK (max_people > 0),
    faculty_id INTEGER NOT NULL,
    curator VARCHAR(100) NOT NULL,
    CONSTRAINT fk_faculty FOREIGN KEY (faculty_id)
        REFERENCES faculties (faculty_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);