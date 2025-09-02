-- Personal Productivity DB

PRAGMA foreign_keys = ON;

-- Safety drops so you can re-run this file
DROP TABLE IF EXISTS habit_logs;
DROP TABLE IF EXISTS habits;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS notes;
DROP TABLE IF EXISTS reminders;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS lists;
DROP TABLE IF EXISTS contacts;
DROP TABLE IF EXISTS users;

-- 1) users
CREATE TABLE users (
  user_id INTEGER PRIMARY KEY AUTOINCREMENT,
  full_name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  created_at TEXT NOT NULL
);

-- inserts (10)
INSERT INTO users (full_name, email, created_at) VALUES
('Quinn Aho','quinn@example.com','2025-01-05 09:10:00'),
('Alex Rivera','alex.r@example.com','2025-01-07 10:00:00'),
('Sam Lee','sam.lee@example.com','2025-01-10 08:30:00'),
('Jordan Kim','jordan.k@example.com','2025-01-12 12:00:00'),
('Taylor Morgan','taylor.m@example.com','2025-01-12 12:05:00'),
('Casey Chen','casey.c@example.com','2025-01-15 17:45:00'),
('Riley Patel','riley.p@example.com','2025-01-18 09:20:00'),
('Drew Parker','drew.p@example.com','2025-01-21 14:05:00'),
('Avery Brooks','avery.b@example.com','2025-01-23 19:00:00'),
('Jamie Scott','jamie.s@example.com','2025-01-25 11:11:11');

-- 2) contacts
CREATE TABLE contacts (
  contact_id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INT NOT NULL,
  name TEXT NOT NULL,
  phone TEXT,
  email TEXT,
  relationship TEXT,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- inserts (10)
INSERT INTO contacts (user_id, name, phone, email, relationship) VALUES
(1,'Massey','555-1001','massey@work.com','manager'),
(1,'Mom','555-2002','mom@example.com','family'),
(1,'Gym Buddy','555-3003',NULL,'friend'),
(1,'Landlord','555-4004','landlord@rent.com','landlord'),
(2,'Study Partner','555-5005','sp@school.edu','classmate'),
(3,'Doctor','555-6006','doc@clinic.org','doctor'),
(4,'Mentor','555-7007','mentor@career.com','mentor'),
(5,'Sibling','555-8008','sib@example.com','family'),
(6,'Teammate','555-9009',NULL,'teammate'),
(1,'Editor','555-1100','editor@gig.com','client');

-- 3) lists  (like To-Do lists / projects)
CREATE TABLE lists (
  list_id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INT NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  created_at TEXT NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- inserts (10)
INSERT INTO lists (user_id, title, description, created_at) VALUES
(1,'School','Assignments and study','2025-02-01 09:00:00'),
(1,'Work','DCS + NSW deliverables','2025-02-01 09:05:00'),
(1,'Fitness','Lifts, conditioning','2025-02-01 09:10:00'),
(1,'Errands','Groceries & chores','2025-02-01 09:15:00'),
(1,'ImmersaLab','Client leads & site polish','2025-02-01 09:20:00'),
(2,'Travel','NYC weekend','2025-02-02 10:00:00'),
(3,'Reading','Books to finish','2025-02-03 11:00:00'),
(4,'Side Project','OpenGL AI Viewer tasks','2025-02-03 11:05:00'),
(5,'Finances','Budget + bills','2025-02-04 12:00:00'),
(6,'House','Repairs & cleaning','2025-02-04 13:00:00');

-- 4) tasks
CREATE TABLE tasks (
  task_id INTEGER PRIMARY KEY AUTOINCREMENT,
  list_id INT NOT NULL,
  title TEXT NOT NULL,
  details TEXT,
  priority INT NOT NULL DEFAULT 3,   -- 1=high,2=med,3=low
  status TEXT NOT NULL DEFAULT 'todo', -- todo, doing, done
  due_date TEXT,                      -- store as ISO date text 'YYYY-MM-DD'
  created_at TEXT NOT NULL,
  FOREIGN KEY (list_id) REFERENCES lists(list_id)
);

-- inserts (10)
INSERT INTO tasks (list_id, title, details, priority, status, due_date, created_at) VALUES
(1,'Finish SQL homework','CREATE/INSERT/DELETE/UPDATE practice',1,'doing','2025-09-05','2025-09-01 10:00:00'),
(1,'Study Linear Algebra','review eigenstuff',2,'todo','2025-09-08','2025-09-01 10:05:00'),
(2,'Fix partial valve bug','check DCS issue #412',1,'todo','2025-09-04','2025-09-01 11:00:00'),
(2,'Prepare sprint demo','NSW highlight node',2,'doing','2025-09-06','2025-09-01 11:10:00'),
(3,'Push workout A','bench + accessories',2,'todo','2025-09-03','2025-09-01 12:00:00'),
(3,'Track calories','+300 surplus',3,'todo',NULL,'2025-09-01 12:10:00'),
(4,'Buy groceries','eggs, rice, chicken',3,'todo','2025-09-02','2025-09-01 13:00:00'),
(4,'Clean room','15 min tidy',3,'done','2025-09-01','2025-09-01 13:10:00'),
(5,'Polish portfolio','add AI avatar video',2,'doing','2025-09-07','2025-09-01 14:00:00'),
(8,'Implement JSON Ops','scene add/duplicate/move',1,'todo','2025-09-15','2025-09-01 15:00:00');

-- 5) reminders (simple alarms for tasks)
CREATE TABLE reminders (
  reminder_id INTEGER PRIMARY KEY AUTOINCREMENT,
  task_id INT NOT NULL,
  remind_at TEXT NOT NULL,
  message TEXT,
  FOREIGN KEY (task_id) REFERENCES tasks(task_id) ON DELETE CASCADE
);

-- inserts (10)
INSERT INTO reminders (task_id, remind_at, message) VALUES
(1,'2025-09-02 09:00:00','Work on SQL file'),
(1,'2025-09-03 09:00:00','Record explanation video'),
(2,'2025-09-05 20:00:00','Skim notes'),
(3,'2025-09-01 16:00:00','Read error logs'),
(4,'2025-09-05 10:00:00','Dry run demo'),
(5,'2025-09-02 18:00:00','Gym tonight'),
(6,'2025-09-01 21:00:00','Log calories'),
(7,'2025-09-01 17:30:00','Grocery store after class'),
(8,'2025-09-01 20:00:00','Quick tidy'),
(9,'2025-09-04 12:00:00','Export portfolio video');

-- 6) notes (freeform notes attached to tasks)
CREATE TABLE notes (
  note_id INTEGER PRIMARY KEY AUTOINCREMENT,
  task_id INT NOT NULL,
  body TEXT NOT NULL,
  created_at TEXT NOT NULL,
  FOREIGN KEY (task_id) REFERENCES tasks(task_id) ON DELETE CASCADE
);

-- inserts (10)
INSERT INTO notes (task_id, body, created_at) VALUES
(1,'Remember to use simple SQLite-friendly syntax','2025-09-01 10:30:00'),
(1,'Add SELECT after each change so I can show results','2025-09-01 10:40:00'),
(2,'Focus on eigenvalues/eigenvectors','2025-09-01 10:45:00'),
(3,'Reproduce the valve bug locally first','2025-09-01 11:30:00'),
(4,'Slides need short GIFs','2025-09-01 12:30:00'),
(5,'Warm up with pushups','2025-09-01 12:40:00'),
(6,'Protein target ~160g','2025-09-01 12:45:00'),
(7,'Grab bananas and oats too','2025-09-01 13:20:00'),
(8,'Dust desk + monitor','2025-09-01 13:25:00'),
(9,'Add voiceover to AI avatar','2025-09-01 14:20:00');

-- 7) tags
CREATE TABLE tags (
  tag_id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL UNIQUE
);

-- inserts (10)
INSERT INTO tags (name) VALUES
('school'),
('work'),
('fitness'),
('errand'),
('immersion'),
('bug'),
('demo'),
('health'),
('home'),
('portfolio');

-- 8) task_tags (many-to-many between tasks and tags)
CREATE TABLE task_tags (
  task_id INT NOT NULL,
  tag_id INT NOT NULL,
  PRIMARY KEY (task_id, tag_id),
  FOREIGN KEY (task_id) REFERENCES tasks(task_id) ON DELETE CASCADE,
  FOREIGN KEY (tag_id) REFERENCES tags(tag_id)
);

-- inserts
INSERT INTO task_tags (task_id, tag_id) VALUES
(1,1),(1,2),
(2,1),
(3,2),(3,6),
(4,2),(4,7),
(5,3),(5,8),
(7,4),
(9,10);

-- 9) habits (daily/weekly tracking)
CREATE TABLE habits (
  habit_id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INT NOT NULL,
  title TEXT NOT NULL,
  frequency TEXT NOT NULL,
  target INT NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- inserts (10)
INSERT INTO habits (user_id, title, frequency, target) VALUES
(1,'Read 20 min','daily',20),
(1,'Walk 8k steps','daily',8000),
(1,'Gym 4x','weekly',4),
(1,'Stretch','daily',10),
(1,'Water 3L','daily',3000),
(2,'Meditate','daily',10),
(3,'Write journal','daily',1),
(4,'Code practice','daily',30),
(5,'Meal prep','weekly',2),
(6,'Call family','weekly',1);

-- 10) habit_logs (records completions)
CREATE TABLE habit_logs (
  log_id INTEGER PRIMARY KEY AUTOINCREMENT,
  habit_id INT NOT NULL,
  log_date TEXT NOT NULL,
  amount INT NOT NULL,
  FOREIGN KEY (habit_id) REFERENCES habits(habit_id) ON DELETE CASCADE
);

-- inserts (10)
INSERT INTO habit_logs (habit_id, log_date, amount) VALUES
(1,'2025-09-01',20),
(1,'2025-09-02',25),
(2,'2025-09-01',8200),
(2,'2025-09-02',5000),
(3,'2025-09-01',1),
(3,'2025-09-02',0),
(4,'2025-09-01',10),
(5,'2025-09-01',2500),
(9,'2025-09-01',1),
(10,'2025-09-01',1);

-- 10 DIFFERENT DELETE STATEMENTS (intro patterns)
-- D1) Delete a completed task by id (children auto-delete via CASCADE)
DELETE FROM tasks WHERE task_id = 8;
SELECT task_id, title, status FROM tasks ORDER BY task_id;

-- D2) delete contacts with no email
DELETE FROM contacts WHERE email IS NULL;
SELECT contact_id, name, email FROM contacts ORDER BY contact_id;

-- D3) delete reminders in the past (before 2025-09-01 18:00)
DELETE FROM reminders WHERE remind_at < '2025-09-01 18:00:00';
SELECT reminder_id, task_id, remind_at FROM reminders ORDER BY reminder_id;

-- D4) delete notes containing the word 'warm' (case-insensitive simple LIKE)
DELETE FROM notes WHERE body LIKE '%Warm%';
SELECT note_id, task_id, body FROM notes ORDER BY note_id;

-- D5) delete tasks with low priority (3) and status done
DELETE FROM tasks WHERE priority = 3 AND status = 'done';
SELECT task_id, title, priority, status FROM tasks ORDER BY task_id;

-- D6) delete a tag by exact name
DELETE FROM tags WHERE name = 'immersion';
SELECT * FROM tags ORDER BY tag_id;

-- D7) delete first reminder (lowest id) for task 1 only (portable)
DELETE FROM reminders
WHERE reminder_id = (
  SELECT rid FROM (
    SELECT reminder_id AS rid
    FROM reminders
    WHERE task_id = 1
    ORDER BY reminder_id
    LIMIT 1
  ) AS t
);
SELECT * FROM reminders WHERE task_id = 1 ORDER BY reminder_id;

-- D8) delete habit logs where amount is zero
DELETE FROM habit_logs WHERE amount = 0;
SELECT * FROM habit_logs ORDER BY log_id;

-- D9) delete a whole list that has no future due tasks (example: list_id 6 Travel has none)
DELETE FROM lists WHERE list_id = 6;
SELECT list_id, title FROM lists ORDER BY list_id;

-- D10) delete contacts for a specific relationship
DELETE FROM contacts WHERE relationship = 'teammate';
SELECT contact_id, name, relationship FROM contacts ORDER BY contact_id;

-- 10 DIFFERENT UPDATE STATEMENTS (intro patterns)
-- (SELECTs included to show effects)

-- U1) mark a task as done by id
UPDATE tasks SET status = 'done' WHERE task_id = 1;
SELECT task_id, title, status FROM tasks WHERE task_id = 1;

-- U2) bump priority for upcoming school tasks (list 1) due within a week
UPDATE tasks SET priority = 1 WHERE list_id = 1 AND due_date <= '2025-09-08';
SELECT task_id, title, priority FROM tasks WHERE list_id = 1 ORDER BY task_id;

-- U3) push a due date by one day for errands (list 4) — SQLite version
UPDATE tasks
SET due_date = date(due_date, '+1 day')
WHERE list_id = 4 AND due_date IS NOT NULL;
SELECT task_id, title, due_date FROM tasks WHERE list_id = 4 ORDER BY task_id;

-- U4) change contact relationship
UPDATE contacts SET relationship = 'coworker' WHERE name = 'Editor';
SELECT name, relationship FROM contacts WHERE name = 'Editor';

-- U5) standardize status text to lowercase
UPDATE tasks SET status = lower(status);
SELECT task_id, status FROM tasks ORDER BY task_id;

-- U6) add " – high" suffix to titles for priority 1 tasks
UPDATE tasks SET title = (title || ' – high') WHERE priority = 1;
SELECT task_id, title, priority FROM tasks ORDER BY task_id;

-- U7) rename a tag
UPDATE tags SET name = 'portfolio-site' WHERE name = 'portfolio';
SELECT * FROM tags ORDER BY tag_id;

-- U8) increase habit target for 'Gym 4x' to 5
UPDATE habits SET target = 5 WHERE title = 'Gym 4x';
SELECT title, target FROM habits WHERE title = 'Gym 4x';

-- U9) fix a spacing in a note using REPLACE
UPDATE notes
SET body = REPLACE(body,'SELECT','SELECT ')
WHERE body LIKE '%SELECT after each change%';
SELECT note_id, body FROM notes ORDER BY note_id;

-- U10) update reminder messages for task 1
UPDATE reminders SET message = 'Remember: SQL + video' WHERE task_id = 1;
SELECT reminder_id, task_id, message FROM reminders WHERE task_id = 1 ORDER BY reminder_id;
