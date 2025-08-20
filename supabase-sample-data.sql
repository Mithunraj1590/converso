-- Insert sample companions data
INSERT INTO companions (name, description, subject, topic, author) VALUES
('Math Tutor Pro', 'Expert mathematics tutor specializing in algebra, calculus, and geometry. Provides step-by-step explanations and practice problems.', 'Mathematics', 'Algebra', '00000000-0000-0000-0000-000000000001'),
('Science Explorer', 'Interactive science tutor covering physics, chemistry, and biology. Learn through experiments and real-world examples.', 'Science', 'Physics', '00000000-0000-0000-0000-000000000001'),
('History Guide', 'Fascinating journey through world history, from ancient civilizations to modern times. Engaging storytelling approach.', 'History', 'World History', '00000000-0000-0000-0000-000000000001'),
('Language Master', 'Comprehensive language learning tutor for English, Spanish, French, and more. Practice conversation and grammar.', 'Language', 'English', '00000000-0000-0000-0000-000000000001'),
('Coding Mentor', 'Learn programming from scratch with Python, JavaScript, and web development. Hands-on coding projects.', 'Computer Science', 'Programming', '00000000-0000-0000-0000-000000000001'),
('Economics Expert', 'Understand economic principles, markets, and financial literacy. Real-world applications and case studies.', 'Economics', 'Microeconomics', '00000000-0000-0000-0000-000000000001'),
('Literature Companion', 'Explore classic and contemporary literature. Deep analysis of themes, characters, and writing techniques.', 'Literature', 'Classic Novels', '00000000-0000-0000-0000-000000000001'),
('Art & Design Tutor', 'Creative arts and design principles. Learn drawing, digital art, and design fundamentals.', 'Art', 'Drawing', '00000000-0000-0000-0000-000000000001'),
('Music Theory Guide', 'Master music theory, composition, and instrument techniques. From basics to advanced concepts.', 'Music', 'Music Theory', '00000000-0000-0000-0000-000000000001'),
('Philosophy Thinker', 'Explore philosophical concepts and critical thinking. From ancient wisdom to modern philosophy.', 'Philosophy', 'Ethics', '00000000-0000-0000-0000-000000000001');

-- Insert sample session history (optional - will be created when users interact)
-- INSERT INTO session_history (user_id, companion_id) VALUES
-- ('00000000-0000-0000-0000-000000000001', (SELECT id FROM companions WHERE name = 'Math Tutor Pro' LIMIT 1)),
-- ('00000000-0000-0000-0000-000000000001', (SELECT id FROM companions WHERE name = 'Science Explorer' LIMIT 1));

-- Insert sample bookmarks (optional - will be created when users bookmark)
-- INSERT INTO bookmarks (user_id, companion_id) VALUES
-- ('00000000-0000-0000-0000-000000000001', (SELECT id FROM companions WHERE name = 'Coding Mentor' LIMIT 1)),
-- ('00000000-0000-0000-0000-000000000001', (SELECT id FROM companions WHERE name = 'Economics Expert' LIMIT 1));
