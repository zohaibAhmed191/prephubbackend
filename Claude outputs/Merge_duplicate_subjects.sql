-- PrepHub PK - merge duplicate / variant subject names into one standard name.
-- Safe to run more than once. Updates: mcqs.subject, job_postings.subjects (JSON) and quiz_attempts.subject.

-- BEFORE: list of all subjects and how many MCQs each has
SELECT `subject`, COUNT(*) AS mcqs, COUNT(DISTINCT `question`) AS unique_questions
FROM `mcqs` GROUP BY `subject` ORDER BY `subject`;

-- 1) Clean stray spaces in subject names
UPDATE `mcqs` SET `subject` = TRIM(`subject`) WHERE `subject` <> TRIM(`subject`);

-- 2) Mapping of variant names -> standard name
DROP TEMPORARY TABLE IF EXISTS `subject_map`;
CREATE TEMPORARY TABLE `subject_map` (`old_name` VARCHAR(191) PRIMARY KEY, `new_name` VARCHAR(191) NOT NULL);
INSERT INTO `subject_map` (`old_name`, `new_name`) VALUES
-- Mathematics
('Basic Mathematics','Mathematics'), ('Basic Maths','Mathematics'), ('Basic Math','Mathematics'),
('Maths','Mathematics'), ('Math','Mathematics'), ('General Mathematics','Mathematics'),
('Arithmetic','Mathematics'), ('Quantitative','Mathematics'), ('Quantitative Aptitude','Mathematics'),
-- General Knowledge
('GK','General Knowledge'), ('G.K','General Knowledge'), ('G.K.','General Knowledge'), ('General Information','General Knowledge'),
-- Islamic Studies
('Islamiat','Islamic Studies'), ('Islamiyat','Islamic Studies'), ('Islamic Study','Islamic Studies'), ('Islamyat','Islamic Studies'),
-- English
('English Language','English'), ('Eng','English'), ('English (Grammar & Vocabulary)','English'),
-- Computer Science
('Computer','Computer Science'), ('Computer Skills','Computer Science'), ('Computer Studies','Computer Science'),
('IT','Computer Science'), ('Information Technology','Computer Science'), ('Basic Computer','Computer Science'),
-- Pakistan Studies
('Pak Studies','Pakistan Studies'), ('Pakistan Study','Pakistan Studies'), ('Pak Study','Pakistan Studies'),
-- Everyday Science
('General Science','Everyday Science'), ('Every Day Science','Everyday Science'),
-- Current Affairs
('Current Affair','Current Affairs'),
-- Accounting
('Accounting','Accounting & Auditing'), ('Accounting and Auditing','Accounting & Auditing'), ('Accounts','Accounting & Auditing'),
-- Economics
('Economics and Taxation','Economics & Taxation');

-- 3) Rename in MCQs (case-insensitive match)
UPDATE `mcqs` m JOIN `subject_map` s ON LOWER(m.`subject`) = LOWER(s.`old_name`)
SET m.`subject` = s.`new_name`;

-- 4) Rebuild the subjects list of every job that used a variant name, from its actual MCQs
--    (keeps the original order and avoids listing "Mathematics" twice)
DROP TEMPORARY TABLE IF EXISTS `changed_jobs`;
CREATE TEMPORARY TABLE `changed_jobs` (`id` BIGINT PRIMARY KEY);
INSERT IGNORE INTO `changed_jobs` (`id`)
SELECT j.`id` FROM `job_postings` j JOIN `subject_map` s ON j.`subjects` LIKE CONCAT('%"', s.`old_name`, '"%');
SET SESSION group_concat_max_len = 10000;
UPDATE `job_postings` j
JOIN `changed_jobs` c ON c.`id` = j.`id`
JOIN (
  SELECT t.`job_posting_id`, CONCAT('["', GROUP_CONCAT(t.`subject` ORDER BY t.`first_id` SEPARATOR '","'), '"]') AS `new_subjects`
  FROM (SELECT `job_posting_id`, `subject`, MIN(`id`) AS `first_id` FROM `mcqs` GROUP BY `job_posting_id`, `subject`) t
  GROUP BY t.`job_posting_id`
) x ON x.`job_posting_id` = j.`id`
SET j.`subjects` = x.`new_subjects`;
DROP TEMPORARY TABLE `changed_jobs`;

-- 5) Rename in past quiz attempts so "My attempts" history stays consistent
UPDATE `quiz_attempts` a JOIN `subject_map` s ON LOWER(a.`subject`) = LOWER(s.`old_name`)
SET a.`subject` = s.`new_name`;

-- 6) If a job now has the same question twice under the merged subject, keep one copy
DELETE FROM `mcqs` WHERE `id` NOT IN (
  SELECT `keep_id` FROM (SELECT MIN(`id`) AS `keep_id` FROM `mcqs` GROUP BY `job_posting_id`, MD5(`question`)) AS `k`
);
UPDATE `job_postings` j SET j.`mcq_count` = (SELECT COUNT(*) FROM `mcqs` m WHERE m.`job_posting_id` = j.`id`);

DROP TEMPORARY TABLE `subject_map`;

-- AFTER: subjects list (send me this result if you still see similar names)
SELECT `subject`, COUNT(*) AS mcqs, COUNT(DISTINCT `question`) AS unique_questions
FROM `mcqs` GROUP BY `subject` ORDER BY `subject`;
