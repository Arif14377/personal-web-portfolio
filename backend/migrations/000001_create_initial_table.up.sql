-- EXTENSION (untuk UUID)
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ADMIN
CREATE TABLE IF NOT EXISTS admin (
    id SERIAL PRIMARY KEY,
    email TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL
);

-- USERS
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    occupation TEXT,
    resume TEXT,
    whatsapp TEXT,
    competence TEXT
);

-- SOCIAL MEDIA
CREATE TABLE IF NOT EXISTS social_media (
    id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    link TEXT NOT NULL
);

-- SKILLS
CREATE TABLE IF NOT EXISTS skills (
    id SERIAL PRIMARY KEY,
    skill TEXT NOT NULL UNIQUE
);

-- USER SKILLS (many-to-many)
CREATE TABLE IF NOT EXISTS user_skills (
    id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    skill_id INT REFERENCES skills(id) ON DELETE CASCADE,
    UNIQUE(user_id, skill_id)
);

-- EXPERIENCE
CREATE TABLE IF NOT EXISTS user_experience (
    id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    company TEXT NOT NULL,
    join_date DATE,
    leave_date DATE,
    job_desc TEXT
);

-- PROJECT
CREATE TABLE IF NOT EXISTS user_project (
    id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    project_title TEXT NOT NULL,
    category TEXT,
    summary TEXT,
    issue TEXT,
    solution TEXT,
    link_projects TEXT
);

-- STACK
CREATE TABLE IF NOT EXISTS stack (
    id SERIAL PRIMARY KEY,
    stack TEXT NOT NULL UNIQUE
);

-- PROJECT STACK (many-to-many)
CREATE TABLE IF NOT EXISTS project_stack (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES user_project(id) ON DELETE CASCADE,
    stack_id INT REFERENCES stack(id) ON DELETE CASCADE,
    UNIQUE(project_id, stack_id)
);

-- PROJECT IMAGE
CREATE TABLE IF NOT EXISTS project_image (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES user_project(id) ON DELETE CASCADE,
    path TEXT NOT NULL
);