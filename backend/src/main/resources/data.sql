-- Seed demo data automatically on application startup.
-- This runs every time the backend starts (Docker or local)
-- and ensures there is a demo user, 5 cinema sessions, and 5 orders.

SET FOREIGN_KEY_CHECKS = 0;

-- Clear existing data so we can re-seed idempotently
-- Child tables first, then parents
TRUNCATE TABLE order_seat;
TRUNCATE TABLE cinema_hall_updated_seats;
TRUNCATE TABLE orders;
TRUNCATE TABLE cinema_hall;
TRUNCATE TABLE users;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- 1) Demo user (for login)
-- Email:    demo@cinema.com
-- Password: password
-- Password is a BCrypt hash of "password"
-- ============================================================

INSERT INTO users (id, name, surname, email, password) VALUES
  (1, 'Demo', 'User', 'demo@cinema.com', '$2a$10$Dow1uEIBgzHuLlHotE5T7uTqUfOfeUeawuO/7dBDEuDfSU/EYEsa2');

-- ============================================================
-- 2) Cinema halls / sessions for 5 real TMDB movies
--   550       = Fight Club
--   603       = The Matrix
--   27205     = Inception
--   157336    = Interstellar
--   155       = The Dark Knight
-- These IDs ensure the UI can load posters/thumbnails via TMDB.
-- ============================================================

INSERT INTO cinema_hall (id, movie_id, movie_session, order_time) VALUES
  (1,  550,   '2026-03-05T19:00', '2026-03-05T18:00'),  -- Fight Club
  (2,  603,   '2026-03-05T21:00', '2026-03-05T20:00'),  -- The Matrix
  (3,  27205, '2026-03-06T18:30', '2026-03-06T17:30'),  -- Inception
  (4,  157336,'2026-03-06T20:00', '2026-03-06T19:00'),  -- Interstellar
  (5,  155,   '2026-03-07T19:30', '2026-03-07T18:30');  -- The Dark Knight

-- Taken seats per hall (ElementCollection on CinemaHall.updatedSeats)
INSERT INTO cinema_hall_updated_seats (cinema_hall_id, updated_seats) VALUES
  -- Fight Club hall (id = 1)
  (1, 10),
  (1, 11),
  (1, 12),

  -- The Matrix hall (id = 2)
  (2, 5),
  (2, 6),
  (2, 7),

  -- Inception hall (id = 3)
  (3, 1),
  (3, 2),
  (3, 3),

  -- Interstellar hall (id = 4)
  (4, 15),
  (4, 16),

  -- The Dark Knight hall (id = 5)
  (5, 20),
  (5, 21),
  (5, 22);

-- ============================================================
-- 3) Orders (5 sample bookings, one per movie)
-- Based on Order entity:
--   order_id, created_at, customer_id, user_name, order_date,
--   movie_id, movie_title, movie_genres, movie_language,
--   movie_price, movie_runtime
-- ============================================================

INSERT INTO orders (
  order_id,
  created_at,
  customer_id,
  user_name,
  order_date,
  movie_id,
  movie_title,
  movie_genres,
  movie_language,
  movie_price,
  movie_runtime
) VALUES
  (1, NOW(), 1, 'Demo User', '2026-03-05', 550,   'Fight Club',       'Drama',            'en',  9.99, 139),
  (2, NOW(), 1, 'Demo User', '2026-03-05', 603,   'The Matrix',       'Action, Sci-Fi',   'en', 11.99, 136),
  (3, NOW(), 1, 'Demo User', '2026-03-06', 27205, 'Inception',        'Sci-Fi, Thriller', 'en', 12.99, 148),
  (4, NOW(), 1, 'Demo User', '2026-03-06', 157336,'Interstellar',     'Sci-Fi, Drama',    'en', 13.99, 169),
  (5, NOW(), 1, 'Demo User', '2026-03-07', 155,   'The Dark Knight',  'Action, Crime',    'en', 11.99, 152);

-- Seats per order (ElementCollection on Order.seat)
INSERT INTO order_seat (order_order_id, seat) VALUES
  -- Order 1 (Fight Club)
  (1, 10),
  (1, 11),

  -- Order 2 (The Matrix)
  (2, 5),
  (2, 6),

  -- Order 3 (Inception)
  (3, 1),
  (3, 2),
  (3, 3),

  -- Order 4 (Interstellar)
  (4, 15),
  (4, 16),

  -- Order 5 (The Dark Knight)
  (5, 20),
  (5, 21);

