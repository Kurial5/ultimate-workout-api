CREATE TABLE workouts(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    performed_on DATE NOT NULL,
    notes TEXT ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW());

CREATE TABLE exercises(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL UNIQUE ,
    muscle_group TEXT NOT NULL);

CREATE TABLE set_logs(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    workout_id BIGINT NOT NULL REFERENCES workouts(id) ON DELETE CASCADE,
    exercise_id BIGINT NOT NULL REFERENCES exercises(id),
    set_number INTEGER NOT NULL CHECK ( set_number > 0 ),
    reps INTEGER NOT NULL CHECK ( reps > 0 ),
    weight_lbs NUMERIC(6,2) NOT NULL CHECK ( weight_lbs >= 0 ),
    rpe NUMERIC(3,1) CHECK (rpe BETWEEN 1.0 AND 10.0),
    UNIQUE (workout_id, exercise_id, set_number)
);
