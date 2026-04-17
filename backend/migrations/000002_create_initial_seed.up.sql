-- ADMIN
INSERT INTO admin (email, password)
VALUES ('arifrahman14377@gmail.com', '123456');

-- USERS (UUID)
INSERT INTO users (id, name, occupation, resume, whatsapp, competence)
VALUES (
    '11111111-1111-1111-1111-111111111111',
    'Arif Rahman',
    'Fullstack Developer',
    'Fullstack Web Developer dengan pengalaman membangun aplikasi web modern menggunakan React dan Go (Golang). Ahli dalam mengembangkan RESTful APIs, sistem autentikasi, dan aplikasi berbasis database menggunakan PostgreSQL dan Redis.',
    '+6282114715378',
    'Saya memiliki pengalaman luas dalam pengembangan web fullstack, dari membangun arsitektur backend yang solid hingga antarmuka pengguna yang intuitif dan responsif.'
);

-- SOCIAL MEDIA
INSERT INTO social_media (user_id, name, link) VALUES
('11111111-1111-1111-1111-111111111111', 'github', 'https://www.github.com/Arif14377');

-- SKILLS
INSERT INTO skills (skill) VALUES
('Go (Golang)'),
('Javascript'),
('React'),
('Redux'),
('HTML'),
('CSS'),
('Gin'),
('RESTful API Development'),
('JWT Authentication'),
('Argon2 Password Hashing'),
('Middleware Implementation'),
('PostgreSQL'),
('Redis'),
('Docker'),
('Docker Compose'),
('CI/CD Github Actions'),
('Linux Server Environment'),
('Git'),
('Node.js'),
('Express.js'),
('Swagger / Swaggo'),
('REST API Testing'),
('Microservices Architecture'),
('Nginx'),
('Web Security'),
('Clean Architecture');

-- USER SKILLS
INSERT INTO user_skills (user_id, skill_id) VALUES
('11111111-1111-1111-1111-111111111111', 1),
('11111111-1111-1111-1111-111111111111', 2),
('11111111-1111-1111-1111-111111111111', 3),
('11111111-1111-1111-1111-111111111111', 4),
('11111111-1111-1111-1111-111111111111', 5),
('11111111-1111-1111-1111-111111111111', 6),
('11111111-1111-1111-1111-111111111111', 7),
('11111111-1111-1111-1111-111111111111', 8),
('11111111-1111-1111-1111-111111111111', 9),
('11111111-1111-1111-1111-111111111111', 10);

-- EXPERIENCE
INSERT INTO user_experience (user_id, company, join_date, leave_date, job_desc) VALUES
('11111111-1111-1111-1111-111111111111', 'Koda', '2025-12-25', '2026-04-16', 'Membangun aplikasi web Ecommerce Coffee Shop menggunakan React, Go, Postgres, dan Redis.'),
('11111111-1111-1111-1111-111111111111', 'Koda', '2025-12-25', '2026-04-16', 'Migrasi backend aplikasi web Ecommerce Coffee Shop dari Golang ke Node.js Express secara interchangeable.'),
('11111111-1111-1111-1111-111111111111', 'Koda', '2025-12-25', '2026-04-16', 'Membangun aplikasi URL Shortener menggunakan React, Go, Postgres, dan Redis.');

-- PROJECT (ID AUTO SERIAL)
INSERT INTO user_project (user_id, project_title, category, summary, issue, solution, link_projects) VALUES
(
    '11111111-1111-1111-1111-111111111111',
    'Coffee Shop',
    'Web Application',
    'Ecommerce web app for buying coffee',
    'Antrian terlalu panjang di toko fisik',
    'Membangun aplikasi untuk membeli kopi secara online.',
    'https://www.example.com'
),
(
    '11111111-1111-1111-1111-111111111111',
    'URL Shortener',
    'Web Application',
    'Platform to make long URL shorter',
    'Link terlalu panjang untuk dibagikan',
    'Membuat aplikasi untuk mempersingkat URL dan custom slug.',
    'https://www.example.com'
);

-- STACK
INSERT INTO stack (stack) VALUES
('React'),
('Redux'),
('Tailwind CSS'),
('Golang'),
('Gin'),
('Node.js'),
('Express.js'),
('PostgreSQL'),
('Redis'),
('Docker'),
('Nginx'),
('JWT Authentication'),
('REST API'),
('CI/CD');

-- PROJECT STACK (pakai id 1 & 2)
INSERT INTO project_stack (project_id, stack_id) VALUES
(1, 1),
(1, 4),
(1, 5),
(1, 8),
(1, 9),

(2, 1),
(2, 4),
(2, 5),
(2, 8);

-- PROJECT IMAGES
INSERT INTO project_image (project_id, path) VALUES
(1, '/images/coffee1.png'),
(1, '/images/coffee2.png'),
(1, '/images/coffee3.png'),
(1, '/images/coffee4.png'),

(2, '/images/url1.png'),
(2, '/images/url2.png'),
(2, '/images/url3.png'),
(2, '/images/url4.png');