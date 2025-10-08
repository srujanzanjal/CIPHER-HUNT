--
-- Table structure for table dc_competition
--
DROP TABLE IF EXISTS dc_competition;
CREATE TABLE dc_competition (
  id int NOT NULL AUTO_INCREMENT,
  is_active tinyint(1) DEFAULT NULL,
  created_at datetime DEFAULT CURRENT_TIMESTAMP,
  updated_at datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY ix_dc_competition_id (id)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table dc_competition
--
INSERT INTO dc_competition VALUES (1,1,'2025-10-01 12:09:22','2025-10-06 06:11:45');

--
-- Table structure for table dc_meta
--
DROP TABLE IF EXISTS dc_meta;
CREATE TABLE dc_meta (
  id int NOT NULL AUTO_INCREMENT,
  answer varchar(255) NOT NULL,
  bonus_points int DEFAULT '50',
  is_active tinyint(1) DEFAULT '1',
  required_count int DEFAULT NULL,
  created_at timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table dc_meta
--
INSERT INTO dc_meta VALUES (1,'flag{META_SOLVED}',50,1,10,'2025-09-29 10:07:44');

--
-- Table structure for table dc_meta_submissions
--
DROP TABLE IF EXISTS dc_meta_submissions;
CREATE TABLE dc_meta_submissions (
  id int NOT NULL AUTO_INCREMENT,
  user_id int NOT NULL,
  submission varchar(255) NOT NULL,
  is_correct tinyint(1) NOT NULL,
  awarded_points int DEFAULT '0',
  timestamp timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_meta_user_correct_once (user_id,is_correct),
  CONSTRAINT dc_meta_submissions_ibfk_1 FOREIGN KEY (user_id) REFERENCES dc_users (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Table structure for table dc_questions
--
DROP TABLE IF EXISTS dc_questions;
CREATE TABLE dc_questions (
  id int NOT NULL AUTO_INCREMENT,
  title varchar(100) NOT NULL,
  description text NOT NULL,
  cipher_text text,
  answer varchar(255) NOT NULL,
  difficulty enum('easy','medium','hard') NOT NULL,
  points int NOT NULL,
  hint text,
  meta_fragment text,
  meta_position int DEFAULT NULL,
  created_at timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table dc_questions
--
INSERT INTO dc_questions VALUES 
(1,'The Classic','The enemy intercepted a short message. It looks gibberish, but maybe it\'s just wearing a disguise.','djNSeV9FYSR5','v3Ry_Ea$y','easy',10,'Used to transmit binary data over text channels, like email attachments.','f',1,'2025-09-29 10:07:44'),
(2,'Simple Shift','This message is scrambled with the simplest substitution of them all.','BUU_LBH_XABJ_EBG','OHH_YOU_KNOW_ROT','easy',10,'Caesar shift by 13.','la',2,'2025-09-29 10:07:44'),
(3,'Pairs of Numbers','It looks like pairs of numbers and letters. Maybe each pair is hiding something.','744869735f5740735f6833585f21','tHis_W@s_h3X_!','easy',10,'Base-16. Every two characters = one byte.','g{',3,'2025-09-29 10:07:44'),
(4,'Double Trouble','Two layers of disguise. One is a shift, the other an encoding.','dkFxMzNxX3EwaE95M19nRTBoT3kz','iNd33d_d0uBl3_tR0uBl3','medium',20,'ROT13 first, then Base64.','ME',4,'2025-09-29 10:07:44'),
(5,'Hash Clash','This short string looks random but always produces the same output. Can you guess what word made it?','6eea9b7ef19179a06954edd0f6c05ceb','qwertyuiop','medium',20,'It\'s a 32-character MD5 hash.','T',5,'2025-09-29 10:07:44'),
(6,'Emoji Speak','Seems like someone tried to write in emojis instead of binary.','🔴🔴🔵🔵 🔴🔵🔴🔵','---','medium',20,'Think binary → ASCII.','A_',6,'2025-09-29 10:07:44'),
(7,'Key to the Lock','Classic polyalphabetic substitution. The title hides the secret.','Lxfopvefrnhr','---','medium',20,'This is a Vigenère cipher. The key is LOCK.','SO',7,'2025-09-29 10:07:44'),
(8,'Hidden in Whitespace','The file might look empty, but is it really ???','https://drive.google.com/file/d/1SAotcWrPXpF93L8plPM0gxpKXuMGl7oV/view?usp=sharing','Wasn\'t_it_really_bizarre!!','hard',40,'Inspect the file carefully. Whitespace isn\'t always empty. It can be a language too.','LV',8,'2025-09-29 10:07:44'),
(9,'Metadata Matters','This image looks innocent. But files often have secrets in their properties.','https://drive.google.com/file/d/1B4RBrV4N_irs_pocYZP3Zgp001nOd801/view?usp=sharing','Heh3_y0U_g0t_H3r3','hard',40,'Check EXIF metadata.','E',9,'2025-09-29 10:07:44'),
(10,'Final Lock','Last test. A simple substitution where A=Z, B=Y … the world flipped.','WZNM_ZGYZHS_XIZXPVW\n','DAMN_ATBASH_CRACKED','hard',40,'It\'s the Atbash cipher.','D}',10,'2025-09-29 10:07:44');

--
-- Table structure for table dc_solves
--
DROP TABLE IF EXISTS dc_solves;
CREATE TABLE dc_solves (
  id int NOT NULL AUTO_INCREMENT,
  user_id int NOT NULL,
  question_id int NOT NULL,
  is_correct tinyint(1) NOT NULL,
  used_hint tinyint(1) DEFAULT '0',
  timestamp timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY user_id (user_id),
  KEY question_id (question_id),
  CONSTRAINT dc_solves_ibfk_1 FOREIGN KEY (user_id) REFERENCES dc_users (id),
  CONSTRAINT dc_solves_ibfk_2 FOREIGN KEY (question_id) REFERENCES dc_questions (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Table structure for table dc_users
--
DROP TABLE IF EXISTS dc_users;
CREATE TABLE dc_users (
  id int NOT NULL AUTO_INCREMENT,
  username varchar(50) NOT NULL,
  password varchar(255) NOT NULL,
  score int DEFAULT '0',
  is_admin tinyint(1) DEFAULT '0',
  created_at timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  is_blocked tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (id),
  UNIQUE KEY username (username)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table dc_users
--
INSERT INTO dc_users VALUES (1,'admin','admin123',0,1,'2025-09-29 10:07:44',0),
(2,'demo','demo123',0,0,'2025-09-29 10:07:44',0),
(3,'demo1','demo1234',0,0,'2025-09-30 11:57:19',0),
(4,'demo2','demo12345',0,0,'2025-09-30 13:00:22',0),
(5,'demo3','demo123456',0,0,'2025-09-30 13:01:05',0),
(6,'testuser_1759571637','testpass123',0,0,'2025-10-04 09:53:57',0),
(7,'testuser_1759571661','testpass123',0,0,'2025-10-04 09:54:21',0),
(8,'testuser_1759571683','testpass123',0,0,'2025-10-04 09:54:43',0),
(9,'sruj','qwertyuiop',48,0,'2025-10-06 06:07:53',0),
(10,'testuser_1759742947','testpass123',0,0,'2025-10-06 09:29:07',0),
(11,'testuser_1759742990','testpass123',0,0,'2025-10-06 09:29:51',0),
(12,'testuser_1759743025','testpass123',0,0,'2025-10-06 09:30:25',0),
(13,'testuser_1759743133','testpass123',0,0,'2025-10-06 09:32:14',0);






-- INSERT INTO dc_users (username, password, score, is_admin, is_blocked)
VALUES ('admin', 'admin123', 0, 1, 0);




-- SET FOREIGN_KEY_CHECKS=0;

-- TRUNCATE TABLE dc_solves;
-- TRUNCATE TABLE dc_meta_submissions;
-- TRUNCATE TABLE dc_users;

-- optionally if you also want to reset question IDs
-- TRUNCATE TABLE dc_questions;

-- SET FOREIGN_KEY_CHECKS=1;