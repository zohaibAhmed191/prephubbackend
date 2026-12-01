-- Copies the 1,200 Senior Auditor (CGA) MCQs to 4 jobs with the same syllabus.
-- Safe to run more than once: questions a job already has are skipped.

SET @src := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-cga-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@src IS NULL, 'SOURCE JOB (Senior Auditor CGA) NOT FOUND', CONCAT('Copying from job id ', @src)) AS status;

-- Senior Auditor (AGP)
SET @t := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-agp-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@t IS NULL, 'JOB NOT FOUND: fpsc-senior-auditor-agp-balochistan-quota-bps-16-jobs-2026', CONCAT('Copying to job id ', @t)) AS status;
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]' WHERE `id` = @t;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @t, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @src AND @t IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @t AND x.`question` = s.`question`);
UPDATE `job_postings` SET `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @t), `prep_ready` = 1 WHERE `id` = @t;

-- Senior Auditor (PMAD)
SET @t := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-pmad-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@t IS NULL, 'JOB NOT FOUND: fpsc-senior-auditor-pmad-balochistan-quota-bps-16-jobs-2026', CONCAT('Copying to job id ', @t)) AS status;
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]' WHERE `id` = @t;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @t, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @src AND @t IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @t AND x.`question` = s.`question`);
UPDATE `job_postings` SET `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @t), `prep_ready` = 1 WHERE `id` = @t;

-- Senior Auditor (FBR)
SET @t := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-fbr-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@t IS NULL, 'JOB NOT FOUND: fpsc-senior-auditor-fbr-balochistan-quota-bps-16-jobs-2026', CONCAT('Copying to job id ', @t)) AS status;
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]' WHERE `id` = @t;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @t, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @src AND @t IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @t AND x.`question` = s.`question`);
UPDATE `job_postings` SET `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @t), `prep_ready` = 1 WHERE `id` = @t;

-- Junior Accountant (Pakistan Post)
SET @t := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-junior-accountant-pakistan-post-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@t IS NULL, 'JOB NOT FOUND: fpsc-junior-accountant-pakistan-post-balochistan-quota-bps-16-jobs-2026', CONCAT('Copying to job id ', @t)) AS status;
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]' WHERE `id` = @t;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @t, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @src AND @t IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @t AND x.`question` = s.`question`);
UPDATE `job_postings` SET `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @t), `prep_ready` = 1 WHERE `id` = @t;
