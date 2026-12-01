-- MCQs for the 4 remaining FPSC 4-B/2026 jobs that show 0 MCQs:
-- Senior Auditor (AGP), Senior Auditor (PMAD), Senior Auditor (FBR), Junior Accountant (Pakistan Post).
-- Copies the 1,200 Senior Auditor (CGA) MCQs (Accounting & Auditing, English, General Knowledge, Basic Mathematics).
-- Finds each job by slug, or by title if the slug differs. Safe to run more than once (no duplicates).

SET @cga := COALESCE(
  (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-cga-balochistan-quota-bps-16-jobs-2026' LIMIT 1),
  (SELECT `id` FROM `job_postings` WHERE `title` = 'Senior Auditor (CGA)' AND `commission` = 'FPSC' ORDER BY `id` DESC LIMIT 1));
SELECT IF(@cga IS NULL, 'NOT FOUND: Senior Auditor (CGA)', CONCAT('Senior Auditor (CGA): job id ', @cga)) AS status;

SELECT CONCAT('Source MCQs available: ', (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @cga)) AS status;

-- Senior Auditor (AGP)
SET @agp := COALESCE(
  (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-agp-balochistan-quota-bps-16-jobs-2026' LIMIT 1),
  (SELECT `id` FROM `job_postings` WHERE `title` = 'Senior Auditor (AGP)' AND `commission` = 'FPSC' ORDER BY `id` DESC LIMIT 1));
SELECT IF(@agp IS NULL, 'NOT FOUND: Senior Auditor (AGP)', CONCAT('Senior Auditor (AGP): job id ', @agp)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @agp, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND @agp IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @agp AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @agp), `prep_ready` = 1 WHERE `id` = @agp;

-- Senior Auditor (PMAD)
SET @pmad := COALESCE(
  (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-pmad-balochistan-quota-bps-16-jobs-2026' LIMIT 1),
  (SELECT `id` FROM `job_postings` WHERE `title` = 'Senior Auditor (PMAD)' AND `commission` = 'FPSC' ORDER BY `id` DESC LIMIT 1));
SELECT IF(@pmad IS NULL, 'NOT FOUND: Senior Auditor (PMAD)', CONCAT('Senior Auditor (PMAD): job id ', @pmad)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @pmad, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND @pmad IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @pmad AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @pmad), `prep_ready` = 1 WHERE `id` = @pmad;

-- Senior Auditor (FBR)
SET @fbr := COALESCE(
  (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-fbr-balochistan-quota-bps-16-jobs-2026' LIMIT 1),
  (SELECT `id` FROM `job_postings` WHERE `title` = 'Senior Auditor (FBR)' AND `commission` = 'FPSC' ORDER BY `id` DESC LIMIT 1));
SELECT IF(@fbr IS NULL, 'NOT FOUND: Senior Auditor (FBR)', CONCAT('Senior Auditor (FBR): job id ', @fbr)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @fbr, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND @fbr IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @fbr AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @fbr), `prep_ready` = 1 WHERE `id` = @fbr;

-- Junior Accountant (Pakistan Post)
SET @jap := COALESCE(
  (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-junior-accountant-pakistan-post-balochistan-quota-bps-16-jobs-2026' LIMIT 1),
  (SELECT `id` FROM `job_postings` WHERE `title` = 'Junior Accountant (Pakistan Post)' AND `commission` = 'FPSC' ORDER BY `id` DESC LIMIT 1));
SELECT IF(@jap IS NULL, 'NOT FOUND: Junior Accountant (Pakistan Post)', CONCAT('Junior Accountant (Pakistan Post): job id ', @jap)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @jap, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND @jap IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @jap AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @jap), `prep_ready` = 1 WHERE `id` = @jap;

-- Result check
SELECT `id`, `title`, `mcq_count` FROM `job_postings` WHERE `id` IN (@agp, @pmad, @fbr, @jap);
