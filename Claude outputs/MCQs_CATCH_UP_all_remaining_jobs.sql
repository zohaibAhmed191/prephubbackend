-- ============================================================================
-- PrepHub PK - CATCH-UP FILE (all remaining jobs). Safe to run more than once.
-- 1) Removes duplicate MCQs (same job + same question) created by running a file twice.
-- 2) Adds MCQs for: 4 FPSC 4-B jobs, the 4 engineering jobs (batch 3), re-checks batch 5,
--    and all 36 SPSC 07/2026 jobs.
-- 3) Recalculates mcq_count for every job and lists any job still at 0 MCQs.
-- ============================================================================

-- Step 1: remove duplicate MCQs, keeping the oldest copy of each question per job
DELETE FROM `mcqs` WHERE `id` NOT IN (
  SELECT `keep_id` FROM (SELECT MIN(`id`) AS `keep_id` FROM `mcqs` GROUP BY `job_posting_id`, MD5(`question`)) AS `k`
);
SELECT CONCAT('Duplicates removed. Total MCQs now: ', (SELECT COUNT(*) FROM `mcqs`)) AS status;


-- ==================== FPSC 4-B: 4 remaining jobs ====================
-- FPSC 4-B remaining 4 jobs
-- New in this file: .
-- Safe to re-run: questions a job already has are skipped. Requires MCQs already imported for: Senior Auditor CGA.

SET @cga := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-cga-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@cga IS NULL, 'NOT FOUND: Source: Senior Auditor CGA', CONCAT('Source: Senior Auditor CGA: job id ', @cga)) AS status;

-- Senior Auditor (AGP)
SET @agp := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-agp-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@agp IS NULL, 'NOT FOUND: Senior Auditor (AGP)', CONCAT('Senior Auditor (AGP): job id ', @agp)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @agp, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('Accounting & Auditing', 'English', 'General Knowledge', 'Basic Mathematics') AND @agp IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @agp AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @agp), `prep_ready` = 1 WHERE `id` = @agp;

-- Senior Auditor (PMAD)
SET @pmad := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-pmad-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@pmad IS NULL, 'NOT FOUND: Senior Auditor (PMAD)', CONCAT('Senior Auditor (PMAD): job id ', @pmad)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @pmad, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('Accounting & Auditing', 'English', 'General Knowledge', 'Basic Mathematics') AND @pmad IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @pmad AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @pmad), `prep_ready` = 1 WHERE `id` = @pmad;

-- Senior Auditor (FBR)
SET @fbr := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-fbr-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@fbr IS NULL, 'NOT FOUND: Senior Auditor (FBR)', CONCAT('Senior Auditor (FBR): job id ', @fbr)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @fbr, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('Accounting & Auditing', 'English', 'General Knowledge', 'Basic Mathematics') AND @fbr IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @fbr AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @fbr), `prep_ready` = 1 WHERE `id` = @fbr;

-- Junior Accountant (Pakistan Post)
SET @jap := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-junior-accountant-pakistan-post-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@jap IS NULL, 'NOT FOUND: Junior Accountant (Pakistan Post)', CONCAT('Junior Accountant (Pakistan Post): job id ', @jap)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @jap, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('Accounting & Auditing', 'English', 'General Knowledge', 'Basic Mathematics') AND @jap IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @jap AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @jap), `prep_ready` = 1 WHERE `id` = @jap;


-- ==================== FPSC 4/2026 batch 3 (engineering) ====================
-- MCQs for FPSC Consolidated Advertisement 4/2026, batch 3: 4 engineering jobs, 1,200 MCQs each.
-- New in this file: Civil Engineering (300), Mechanical Engineering (300), Electrical & Telecom Engineering (300).
-- Safe to re-run: questions a job already has are skipped. Requires MCQs already imported for: Senior Auditor CGA, SET Male.

SET @cga := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-cga-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@cga IS NULL, 'NOT FOUND: Source: Senior Auditor CGA', CONCAT('Source: Senior Auditor CGA: job id ', @cga)) AS status;
SET @setm := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-elementary-teacher-male-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@setm IS NULL, 'NOT FOUND: Source: SET Male', CONCAT('Source: SET Male: job id ', @setm)) AS status;

-- Assistant Executive Engineer (Railways): new MCQ set(s)
SET @ce1 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-executive-engineer-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@ce1 IS NULL, 'NOT FOUND: Assistant Executive Engineer (Railways)', CONCAT('Assistant Executive Engineer (Railways): job id ', @ce1)) AS status;
SET @has_new := (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @ce1 AND `subject` = 'Civil Engineering');
SELECT IF(@has_new > 0, 'Civil Engineering already present - existing questions will be skipped (safe to re-run)', 'Adding 300 Civil Engineering MCQs') AS status;
DROP TEMPORARY TABLE IF EXISTS `tmp_new_mcqs`;
CREATE TEMPORARY TABLE `tmp_new_mcqs` LIKE `mcqs`;
INSERT INTO `tmp_new_mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`) VALUES
(@ce1, 'The main constituent of Portland cement responsible for early strength is:', '["Gypsum", "Tricalcium aluminate (C₃A)", "Tricalcium silicate (C₃S)", "Dicalcium silicate (C₂S)"]', 2, 'Civil Engineering', 'Medium', 'C₂S contributes to later strength.', NOW(), NOW()),
(@ce1, 'Gypsum is added to cement clinker to:', '["Increase strength", "Control (retard) the setting time", "Add colour", "Reduce cost only"]', 1, 'Civil Engineering', 'Medium', 'Without gypsum, C₃A causes flash set.', NOW(), NOW()),
(@ce1, 'The initial setting time of ordinary Portland cement should not be less than:', '["2 hours", "30 minutes", "10 hours", "10 minutes"]', 1, 'Civil Engineering', 'Medium', 'Final setting time should not exceed 10 hours (600 minutes).', NOW(), NOW()),
(@ce1, 'The final setting time of ordinary Portland cement should not exceed:', '["60 minutes", "1,440 minutes", "600 minutes", "30 minutes"]', 2, 'Civil Engineering', 'Medium', 'It is tested with the Vicat apparatus.', NOW(), NOW()),
(@ce1, 'The Vicat apparatus is used to determine:', '["Compressive strength", "Setting time and normal consistency of cement", "Fineness of cement", "Soundness of cement"]', 1, 'Civil Engineering', 'Medium', 'Le Chatelier apparatus tests soundness.', NOW(), NOW()),
(@ce1, 'Soundness of cement is tested by:', '["Le Chatelier apparatus", "Slump cone", "Vicat apparatus", "Blaine apparatus"]', 0, 'Civil Engineering', 'Medium', 'Unsound cement expands after setting.', NOW(), NOW()),
(@ce1, 'Fineness of cement is measured by:', '["Blaine air permeability apparatus (specific surface)", "Vicat apparatus", "Los Angeles test", "Slump test"]', 0, 'Civil Engineering', 'Medium', 'Finer cement gains strength faster.', NOW(), NOW()),
(@ce1, 'Rapid hardening cement is used where:', '["Underwater only", "Low heat is required", "High early strength is needed", "Sulphate attack is expected"]', 2, 'Civil Engineering', 'Medium', 'It is finer and has more C₃S.', NOW(), NOW()),
(@ce1, 'Sulphate resisting cement has a low content of:', '["Tricalcium aluminate (C₃A)", "Silica", "Tricalcium silicate", "Lime"]', 0, 'Civil Engineering', 'Medium', 'It is used in foundations exposed to sulphate soils.', NOW(), NOW()),
(@ce1, 'Low heat cement is used mainly in:', '["Roads only", "Precast poles", "Thin slabs", "Mass concrete such as dams"]', 3, 'Civil Engineering', 'Medium', 'It reduces thermal cracking.', NOW(), NOW()),
(@ce1, 'The workability of fresh concrete is commonly measured by the:', '["Los Angeles test", "Vicat test", "Proctor test", "Slump test"]', 3, 'Civil Engineering', 'Medium', 'Compacting factor and Vee-Bee tests are also used.', NOW(), NOW()),
(@ce1, 'The standard slump cone has a height of:', '["450 mm", "100 mm", "150 mm", "300 mm"]', 3, 'Civil Engineering', 'Medium', 'Top diameter 100 mm, bottom diameter 200 mm.', NOW(), NOW()),
(@ce1, 'The compressive strength of concrete is usually specified at:', '["7 days", "28 days", "3 days", "90 days"]', 1, 'Civil Engineering', 'Medium', '7-day strength is about 65–70% of 28-day strength.', NOW(), NOW()),
(@ce1, 'The standard cube size for testing concrete compressive strength is:', '["300 mm", "200 mm", "150 mm", "100 mm"]', 2, 'Civil Engineering', 'Medium', 'Cylinders of 150 x 300 mm are used in ACI practice.', NOW(), NOW()),
(@ce1, 'Increasing the water-cement ratio generally:', '["Has no effect", "Reduces strength and durability", "Increases strength", "Reduces workability"]', 1, 'Civil Engineering', 'Medium', 'Abrams'' law relates strength to w/c ratio.', NOW(), NOW()),
(@ce1, 'Abrams'' law states that concrete strength depends mainly on the:', '["Mixing time only", "Aggregate colour", "Size of mould", "Water-cement ratio"]', 3, 'Civil Engineering', 'Medium', 'Lower w/c gives higher strength, given full compaction.', NOW(), NOW()),
(@ce1, 'The nominal mix 1:2:4 corresponds approximately to concrete grade:', '["M15", "M5", "M25", "M40"]', 0, 'Civil Engineering', 'Medium', '1:1.5:3 is about M20.', NOW(), NOW()),
(@ce1, 'Curing of concrete is done to:', '["Colour the concrete", "Speed up setting", "Maintain moisture and temperature for hydration", "Reduce strength"]', 2, 'Civil Engineering', 'Medium', 'Typically at least 7 days for OPC.', NOW(), NOW()),
(@ce1, 'Segregation in concrete means:', '["Setting too fast", "Cracking", "Separation of coarse aggregate from mortar", "Excess water on the surface"]', 2, 'Civil Engineering', 'Medium', 'Bleeding is water rising to the surface.', NOW(), NOW()),
(@ce1, 'Bleeding in concrete is:', '["Water rising to the surface of freshly placed concrete", "Separation of aggregates", "Cracking after hardening", "Rust staining"]', 0, 'Civil Engineering', 'Medium', 'It causes laitance on the surface.', NOW(), NOW()),
(@ce1, 'Plasticisers (superplasticisers) are added to concrete to:', '["Increase setting time only", "Reduce strength", "Increase workability without extra water", "Add colour"]', 2, 'Civil Engineering', 'Medium', 'They allow lower w/c ratios.', NOW(), NOW()),
(@ce1, 'Accelerators in concrete are used to:', '["Increase workability only", "Entrain air", "Speed up setting and early strength gain", "Delay setting"]', 2, 'Civil Engineering', 'Medium', 'Calcium chloride is an accelerator but harms reinforcement.', NOW(), NOW()),
(@ce1, 'Retarders are useful in concrete when:', '["Placing in hot weather or long transport times", "Repairing quickly", "Precasting", "Cold weather only"]', 0, 'Civil Engineering', 'Medium', 'They delay setting.', NOW(), NOW()),
(@ce1, 'Air-entraining agents improve concrete''s resistance to:', '["Fire", "Freeze-thaw damage", "Abrasion only", "Sulphates only"]', 1, 'Civil Engineering', 'Medium', 'Tiny air bubbles relieve pressure.', NOW(), NOW()),
(@ce1, 'The modulus of elasticity of concrete increases with:', '["Compressive strength", "Water-cement ratio", "Air content", "Temperature"]', 0, 'Civil Engineering', 'Medium', 'ACI gives Ec = 4700√f''c (MPa).', NOW(), NOW()),
(@ce1, 'Fineness modulus of sand is a measure of its:', '["Particle size (coarseness)", "Strength", "Moisture", "Colour"]', 0, 'Civil Engineering', 'Medium', 'Higher FM means coarser sand.', NOW(), NOW()),
(@ce1, 'Bulking of sand is caused by:', '["Heat", "Clay content only", "Surface moisture films", "Dry conditions"]', 2, 'Civil Engineering', 'Medium', 'Damp sand occupies more volume than dry sand.', NOW(), NOW()),
(@ce1, 'The Los Angeles abrasion test measures the:', '["Strength of cement", "Hardness (abrasion resistance) of aggregates", "Soundness", "Workability"]', 1, 'Civil Engineering', 'Medium', 'It is important for road aggregates.', NOW(), NOW()),
(@ce1, 'Good brick should not absorb water more than about:', '["5% only for all", "80%", "50%", "20% of its dry weight (first-class brick less)"]', 3, 'Civil Engineering', 'Medium', 'High absorption indicates poor burning.', NOW(), NOW()),
(@ce1, 'The standard size of brick commonly used in Pakistan is about:', '["12 x 6 x 4 inches", "10 x 5 x 5 inches", "9 x 4.5 x 3 inches", "6 x 3 x 2 inches"]', 2, 'Civil Engineering', 'Medium', 'Mortar joints make nominal sizes.', NOW(), NOW()),
(@ce1, 'English bond in brickwork consists of:', '["Alternate courses of headers and stretchers", "Headers and stretchers in the same course", "Only headers", "Only stretchers"]', 0, 'Civil Engineering', 'Medium', 'Flemish bond alternates them in each course.', NOW(), NOW()),
(@ce1, 'Flemish bond has:', '["Only stretchers", "Alternate courses of headers and stretchers", "Alternate headers and stretchers in each course", "Only headers"]', 2, 'Civil Engineering', 'Medium', 'It looks attractive but is weaker than English bond.', NOW(), NOW()),
(@ce1, 'A lintel is provided:', '["As a floor finish", "In roofs only", "Over openings such as doors and windows to carry the load above", "Under foundations"]', 2, 'Civil Engineering', 'Medium', 'RCC lintels are common.', NOW(), NOW()),
(@ce1, 'Damp-proof course (DPC) is provided to:', '["Reduce noise", "Increase strength", "Decorate walls", "Prevent rising moisture into walls"]', 3, 'Civil Engineering', 'Medium', 'It is placed at plinth level.', NOW(), NOW()),
(@ce1, 'Seasoning of timber is done to:', '["Increase moisture", "Reduce moisture content", "Colour the wood", "Remove grains"]', 1, 'Civil Engineering', 'Medium', 'It improves strength and durability.', NOW(), NOW()),
(@ce1, 'The most widely used structural steel grade in RCC in Pakistan is reinforcement of:', '["Grade 60 (420 MPa)", "Grade 5", "Grade 10", "Grade 1000"]', 0, 'Civil Engineering', 'Medium', 'Grade 40 (280 MPa) is also used.', NOW(), NOW()),
(@ce1, 'In reinforced concrete, steel is mainly provided to resist:', '["Compression only", "Tension", "Shear only", "Torsion only"]', 1, 'Civil Engineering', 'Medium', 'Concrete is weak in tension.', NOW(), NOW()),
(@ce1, 'The minimum clear cover to main reinforcement in beams (typical) is about:', '["100 mm", "40 mm", "5 mm", "150 mm"]', 1, 'Civil Engineering', 'Medium', 'Cover protects steel from corrosion and fire.', NOW(), NOW()),
(@ce1, 'In a simply supported beam, the maximum bending moment under a uniformly distributed load occurs at:', '["The supports", "Quarter-span", "Anywhere", "Mid-span"]', 3, 'Civil Engineering', 'Medium', 'Mmax = wL²/8.', NOW(), NOW()),
(@ce1, 'The maximum bending moment of a simply supported beam with a central point load W is:', '["WL/8", "WL²/8", "WL/4", "WL/2"]', 2, 'Civil Engineering', 'Medium', 'At mid-span.', NOW(), NOW()),
(@ce1, 'The maximum bending moment of a cantilever with a point load W at the free end is:', '["WL", "WL/2", "WL/4", "WL²/2"]', 0, 'Civil Engineering', 'Medium', 'It occurs at the fixed end.', NOW(), NOW()),
(@ce1, 'The maximum bending moment of a cantilever with a UDL w over length L is:', '["wL²/2", "wL²/12", "wL/2", "wL²/8"]', 0, 'Civil Engineering', 'Medium', 'At the fixed end.', NOW(), NOW()),
(@ce1, 'The fixed-end moment of a fixed beam with UDL w is:', '["wL/2", "wL²/24", "wL²/12", "wL²/8"]', 2, 'Civil Engineering', 'Medium', 'The mid-span moment is wL²/24.', NOW(), NOW()),
(@ce1, 'The maximum deflection of a simply supported beam under UDL is:', '["wL⁴/8EI", "wL³/48EI", "wL⁴/384EI", "5wL⁴/384EI"]', 3, 'Civil Engineering', 'Medium', 'For a central point load it is WL³/48EI.', NOW(), NOW()),
(@ce1, 'The maximum deflection of a cantilever with a point load W at the free end is:', '["5WL⁴/384EI", "WL³/48EI", "WL²/2EI", "WL³/3EI"]', 3, 'Civil Engineering', 'Medium', 'It occurs at the free end.', NOW(), NOW()),
(@ce1, 'The point where bending moment changes sign is called the:', '["Neutral axis", "Centroid", "Shear centre", "Point of contraflexure"]', 3, 'Civil Engineering', 'Medium', 'It occurs in overhanging and continuous beams.', NOW(), NOW()),
(@ce1, 'The neutral axis of a beam is where:', '["Deflection is maximum", "Bending stress is maximum", "Shear stress is zero", "Bending stress is zero"]', 3, 'Civil Engineering', 'Medium', 'It passes through the centroid in elastic bending.', NOW(), NOW()),
(@ce1, 'The flexure formula is:', '["σ = P/A only", "M/I = σ/y = E/R", "F = ma", "τ = T/J only"]', 1, 'Civil Engineering', 'Medium', 'It relates moment, stress and curvature.', NOW(), NOW()),
(@ce1, 'The section modulus (Z) of a rectangular section b x d is:', '["bd²/12", "bd²/6", "bd³/12", "bd/2"]', 1, 'Civil Engineering', 'Medium', 'Moment of inertia I = bd³/12.', NOW(), NOW()),
(@ce1, 'The moment of inertia of a rectangle about its centroidal axis parallel to the base is:', '["bd/12", "bd³/3", "bd³/12", "bd²/6"]', 2, 'Civil Engineering', 'Medium', 'About the base it is bd³/3.', NOW(), NOW()),
(@ce1, 'Maximum shear stress in a rectangular beam section is:', '["2 times the average", "1.5 times the average shear stress", "Zero", "Equal to the average"]', 1, 'Civil Engineering', 'Medium', 'It occurs at the neutral axis.', NOW(), NOW()),
(@ce1, 'Euler''s formula for buckling load of a column is:', '["π²E/L", "σA", "EI/L", "π²EI/Le²"]', 3, 'Civil Engineering', 'Medium', 'Le is the effective length.', NOW(), NOW()),
(@ce1, 'Effective length of a column fixed at both ends (theoretical) is:', '["2L", "0.5L", "0.7L", "L"]', 1, 'Civil Engineering', 'Medium', 'Fixed-free (cantilever) column has effective length 2L.', NOW(), NOW()),
(@ce1, 'Effective length of a column with one end fixed and the other free is:', '["L", "0.7L", "0.5L", "2L"]', 3, 'Civil Engineering', 'Medium', 'It is the most prone to buckling.', NOW(), NOW()),
(@ce1, 'Slenderness ratio of a column is:', '["Load ÷ area", "Effective length ÷ least radius of gyration", "Length ÷ width", "Area ÷ length"]', 1, 'Civil Engineering', 'Medium', 'High slenderness means buckling governs.', NOW(), NOW()),
(@ce1, 'Poisson''s ratio for most metals is about:', '["0.01", "0.25–0.33", "0.5–0.8", "1.0"]', 1, 'Civil Engineering', 'Medium', 'For concrete it is about 0.15–0.2.', NOW(), NOW()),
(@ce1, 'Hooke''s law is valid up to the:', '["Breaking point", "Ultimate stress", "Limit of proportionality", "Yield plateau end"]', 2, 'Civil Engineering', 'Medium', 'Stress is proportional to strain.', NOW(), NOW()),
(@ce1, 'Factor of safety is the ratio of:', '["Load to area", "Working stress to ultimate stress", "Strain to stress", "Ultimate (or yield) stress to working stress"]', 3, 'Civil Engineering', 'Medium', 'It provides a margin against failure.', NOW(), NOW()),
(@ce1, 'A truss member carrying a pulling force is in:', '["Compression", "Bending", "Torsion", "Tension"]', 3, 'Civil Engineering', 'Medium', 'Compression members are called struts.', NOW(), NOW()),
(@ce1, 'A determinate structure is one that can be analysed using:', '["Experiments only", "Compatibility only", "Computers only", "Equations of static equilibrium alone"]', 3, 'Civil Engineering', 'Medium', 'Indeterminate structures need extra compatibility conditions.', NOW(), NOW()),
(@ce1, 'The three equations of static equilibrium in a plane are:', '["ΣF = ma, ΣM = Iα, ΣE = 0", "ΣFx = 0, ΣFy = 0, ΣM = 0", "ΣV = 0 only", "ΣP = 0, ΣQ = 0"]', 1, 'Civil Engineering', 'Medium', 'They apply to planar structures.', NOW(), NOW()),
(@ce1, 'A one-way slab is one in which the ratio of long span to short span is:', '["Equal to 1", "Less than 1", "Greater than 2", "Less than 2"]', 2, 'Civil Engineering', 'Medium', 'Two-way slabs have a ratio of 2 or less.', NOW(), NOW()),
(@ce1, 'In an RCC beam, stirrups are provided mainly to resist:', '["Bending", "Shear", "Temperature", "Axial compression"]', 1, 'Civil Engineering', 'Medium', 'They also hold main bars in place.', NOW(), NOW()),
(@ce1, 'Development length of a bar is needed to:', '["Reduce shear", "Increase deflection", "Transfer stress between steel and concrete by bond", "Increase cover"]', 2, 'Civil Engineering', 'Medium', 'It depends on bar diameter and bond stress.', NOW(), NOW()),
(@ce1, 'An under-reinforced RCC section fails by:', '["Bond failure only", "Yielding of steel first, giving warning", "Sudden crushing of concrete", "Shear only"]', 1, 'Civil Engineering', 'Medium', 'Designers prefer under-reinforced sections for ductility.', NOW(), NOW()),
(@ce1, 'An over-reinforced section fails by:', '["Bond slip", "Excessive deflection only", "Sudden crushing of concrete without warning", "Steel yielding first"]', 2, 'Civil Engineering', 'Medium', 'It is brittle and undesirable.', NOW(), NOW()),
(@ce1, 'In ultimate strength design (ACI), the maximum usable compressive strain in concrete is:', '["0.01", "0.0035", "0.002", "0.003"]', 3, 'Civil Engineering', 'Medium', 'BS/Eurocode use 0.0035.', NOW(), NOW()),
(@ce1, 'Prestressed concrete uses:', '["High-tensile steel tendons stressed before or after casting", "Timber", "Mild steel only", "No reinforcement"]', 0, 'Civil Engineering', 'Medium', 'It controls cracking and allows longer spans.', NOW(), NOW()),
(@ce1, 'Pre-tensioning means:', '["Only bolts are tightened", "Tendons are tensioned before concrete is cast", "Tendons are tensioned after concrete hardens", "No tension is applied"]', 1, 'Civil Engineering', 'Medium', 'Post-tensioning uses ducts in hardened concrete.', NOW(), NOW()),
(@ce1, 'Loss of prestress may occur due to:', '["Curing only", "Lighting", "Shrinkage, creep, relaxation and elastic shortening", "Painting"]', 2, 'Civil Engineering', 'Medium', 'Friction and anchorage slip also cause losses.', NOW(), NOW()),
(@ce1, 'Creep in concrete is:', '["Shrinkage due to drying", "Instant deformation", "Thermal expansion", "Increase in strain under sustained load over time"]', 3, 'Civil Engineering', 'Medium', 'It increases long-term deflection.', NOW(), NOW()),
(@ce1, 'A footing that supports two or more columns is a:', '["Isolated footing", "Pile cap only", "Combined footing", "Strip footing for walls only"]', 2, 'Civil Engineering', 'Medium', 'It is used when columns are close together.', NOW(), NOW()),
(@ce1, 'A raft (mat) foundation is used when:', '["For bridges only", "Only for small houses", "Soil bearing capacity is low and loads are heavy", "Soil is very strong"]', 2, 'Civil Engineering', 'Medium', 'It spreads load over the whole building area.', NOW(), NOW()),
(@ce1, 'Pile foundations are used when:', '["The site is on rock surface", "Loads are very light", "Suitable bearing strata are deep", "Soil is strong at shallow depth"]', 2, 'Civil Engineering', 'Medium', 'Piles transfer load by end bearing and skin friction.', NOW(), NOW()),
(@ce1, 'Negative skin friction on piles occurs when:', '["Water table falls only in sand", "Pile is in rock", "Surrounding soil settles relative to the pile", "Soil is very dense"]', 2, 'Civil Engineering', 'Medium', 'It adds downward drag on the pile.', NOW(), NOW()),
(@ce1, 'The ratio of volume of voids to volume of solids in soil is the:', '["Degree of saturation", "Void ratio", "Porosity", "Water content"]', 1, 'Civil Engineering', 'Medium', 'Porosity = voids ÷ total volume.', NOW(), NOW()),
(@ce1, 'Porosity (n) and void ratio (e) are related by:', '["n = e x 2", "n = 1 + e", "n = 1/e", "n = e/(1 + e)"]', 3, 'Civil Engineering', 'Medium', 'Porosity is always less than 1.', NOW(), NOW()),
(@ce1, 'Water content of soil is defined as the ratio of:', '["Weight of water to weight of dry solids", "Weight of water to total weight", "Volume of voids to total volume", "Volume of water to volume of voids"]', 0, 'Civil Engineering', 'Medium', 'It is expressed as a percentage.', NOW(), NOW()),
(@ce1, 'Degree of saturation of a fully saturated soil is:', '["50%", "0%", "Depends on soil", "100%"]', 3, 'Civil Engineering', 'Medium', 'Dry soil has 0% saturation.', NOW(), NOW()),
(@ce1, 'The Atterberg limits include:', '["Elastic limit", "Strength limit only", "Liquid limit, plastic limit and shrinkage limit", "Compaction limit"]', 2, 'Civil Engineering', 'Medium', 'They describe consistency of fine-grained soils.', NOW(), NOW()),
(@ce1, 'Plasticity index is:', '["Water content minus liquid limit", "Plastic limit minus shrinkage limit", "Liquid limit plus plastic limit", "Liquid limit minus plastic limit"]', 3, 'Civil Engineering', 'Medium', 'High PI indicates clayey soil.', NOW(), NOW()),
(@ce1, 'Casagrande''s apparatus is used to find the:', '["Liquid limit of soil", "Permeability", "Plastic limit", "Shrinkage limit"]', 0, 'Civil Engineering', 'Medium', 'The groove closes at 25 blows at the liquid limit.', NOW(), NOW()),
(@ce1, 'The standard Proctor test is used to determine:', '["Maximum dry density and optimum moisture content", "Shear strength", "Permeability", "Bearing capacity directly"]', 0, 'Civil Engineering', 'Medium', 'Modified Proctor uses greater compaction energy.', NOW(), NOW()),
(@ce1, 'Coefficient of permeability is highest for:', '["Gravel", "Silt", "Silty clay", "Clay"]', 0, 'Civil Engineering', 'Medium', 'Clays are nearly impermeable.', NOW(), NOW()),
(@ce1, 'Darcy''s law states that flow velocity through soil is:', '["Proportional to the hydraulic gradient", "Independent of gradient", "Proportional to soil density", "Constant always"]', 0, 'Civil Engineering', 'Medium', 'v = ki.', NOW(), NOW()),
(@ce1, 'Consolidation of clay soil is:', '["Swelling", "Instant compaction", "Gradual reduction in volume due to expulsion of water under load", "Freezing"]', 2, 'Civil Engineering', 'Medium', 'Terzaghi developed consolidation theory.', NOW(), NOW()),
(@ce1, 'The father of soil mechanics is:', '["Darcy", "Coulomb", "Karl Terzaghi", "Casagrande"]', 2, 'Civil Engineering', 'Medium', 'He published "Erdbaumechanik" in 1925.', NOW(), NOW()),
(@ce1, 'Effective stress in soil is:', '["Total stress minus pore water pressure", "Pore pressure only", "Total stress plus pore pressure", "Shear stress"]', 0, 'Civil Engineering', 'Medium', 'It controls soil strength and settlement.', NOW(), NOW()),
(@ce1, 'Coulomb''s shear strength equation for soil is:', '["τ = c + σ tan φ", "τ = cφ", "τ = σ/A", "τ = σ + c"]', 0, 'Civil Engineering', 'Medium', 'c is cohesion and φ is the angle of internal friction.', NOW(), NOW()),
(@ce1, 'Pure clean sand has cohesion approximately equal to:', '["Equal to clay", "Infinite", "Zero", "Very high"]', 2, 'Civil Engineering', 'Medium', 'Its strength comes from friction.', NOW(), NOW()),
(@ce1, 'The California Bearing Ratio (CBR) test is used in the design of:', '["Flexible pavements", "Bridges only", "Buildings only", "Dams"]', 0, 'Civil Engineering', 'Medium', 'It measures subgrade strength.', NOW(), NOW()),
(@ce1, 'A standard penetration test (SPT) records the number of blows for a penetration of:', '["10 mm", "50 mm", "1 m", "300 mm (after 150 mm seating)"]', 3, 'Civil Engineering', 'Medium', 'N-value indicates soil density.', NOW(), NOW()),
(@ce1, 'Quicksand condition occurs when:', '["Soil is dry", "Upward seepage force makes effective stress zero", "Soil is frozen", "Soil is clayey"]', 1, 'Civil Engineering', 'Medium', 'It is a hydraulic condition, not a soil type.', NOW(), NOW()),
(@ce1, 'Liquefaction of soil during earthquakes mostly occurs in:', '["Stiff clays", "Loose saturated sands", "Dense dry gravels", "Rock"]', 1, 'Civil Engineering', 'Medium', 'Pore pressure rises and soil loses strength.', NOW(), NOW()),
(@ce1, 'The bearing capacity theory widely used for shallow foundations was developed by:', '["Terzaghi", "Euler", "Darcy", "Rankine"]', 0, 'Civil Engineering', 'Medium', 'Factors Nc, Nq and Nγ depend on φ.', NOW(), NOW()),
(@ce1, 'Rankine''s theory is used to calculate:', '["Settlement", "Bearing capacity", "Lateral earth pressure on retaining walls", "Permeability"]', 2, 'Civil Engineering', 'Medium', 'Active pressure is less than passive pressure.', NOW(), NOW()),
(@ce1, 'For a retaining wall, active earth pressure acts when the wall:', '["Does not move", "Is buried", "Moves towards the soil", "Moves away from the soil"]', 3, 'Civil Engineering', 'Medium', 'Passive pressure develops when the wall pushes into soil.', NOW(), NOW()),
(@ce1, 'Weep holes in retaining walls are provided to:', '["Provide ventilation", "Drain water and reduce hydrostatic pressure", "Decorate walls", "Increase weight"]', 1, 'Civil Engineering', 'Medium', 'Water behind a wall greatly increases pressure.', NOW(), NOW()),
(@ce1, 'In surveying, the fundamental principle is to work from:', '["Left to right", "The whole to the part", "Top to bottom", "The part to the whole"]', 1, 'Civil Engineering', 'Medium', 'This controls error accumulation.', NOW(), NOW()),
(@ce1, 'A Gunter''s chain is:', '["66 feet long with 100 links", "30 metres long", "20 metres long", "100 feet long"]', 0, 'Civil Engineering', 'Medium', 'An engineer''s chain is 100 feet.', NOW(), NOW()),
(@ce1, 'Levelling is used to determine:', '["Horizontal angles", "Relative heights (elevations) of points", "Areas only", "Distances only"]', 1, 'Civil Engineering', 'Medium', 'A level and staff are used.', NOW(), NOW()),
(@ce1, 'A benchmark (BM) is:', '["A point of known elevation", "A boundary stone", "A survey station with known coordinates only", "A temporary mark with no level"]', 0, 'Civil Engineering', 'Medium', 'GTS benchmarks are established nationally.', NOW(), NOW()),
(@ce1, 'Back sight (BS) is the:', '["Any intermediate reading", "First staff reading after setting up the instrument, taken on a point of known level", "Reading on a benchmark only at the end", "Last reading before shifting"]', 1, 'Civil Engineering', 'Medium', 'Height of instrument = RL + BS.', NOW(), NOW()),
(@ce1, 'The rise and fall method and the height of instrument method are used for:', '["Reducing levels in levelling", "Computing areas", "Plotting traverses", "Measuring angles"]', 0, 'Civil Engineering', 'Medium', 'Rise and fall provides a full arithmetic check.', NOW(), NOW()),
(@ce1, 'The arithmetic check in levelling is:', '["ΣRL = 0", "ΣBS - ΣFS = last RL - first RL", "ΣIS = 0", "ΣBS = ΣFS always"]', 1, 'Civil Engineering', 'Medium', 'It confirms calculation accuracy.', NOW(), NOW()),
(@ce1, 'A theodolite is used to measure:', '["Elevations only", "Distances only", "Areas", "Horizontal and vertical angles"]', 3, 'Civil Engineering', 'Medium', 'Modern instruments are total stations.', NOW(), NOW()),
(@ce1, 'A total station combines:', '["An electronic theodolite and EDM", "A level and compass", "A chain and staff", "A GPS and camera"]', 0, 'Civil Engineering', 'Medium', 'It measures angles and distances electronically.', NOW(), NOW()),
(@ce1, 'Contour lines that are close together indicate:', '["Flat ground", "A gentle slope", "A river", "A steep slope"]', 3, 'Civil Engineering', 'Medium', 'Widely spaced contours show gentle slopes.', NOW(), NOW()),
(@ce1, 'Contour lines never:', '["Appear on maps", "Close on themselves", "Cross each other (except for overhangs)", "Form loops"]', 2, 'Civil Engineering', 'Medium', 'A vertical cliff causes them to merge.', NOW(), NOW()),
(@ce1, 'The bearing of a line measured clockwise from north (0–360°) is called:', '["Whole circle bearing", "Quadrantal bearing", "Reduced bearing", "Magnetic declination"]', 0, 'Civil Engineering', 'Medium', 'Reduced bearings range from 0–90°.', NOW(), NOW()),
(@ce1, 'Magnetic declination is the angle between:', '["Horizontal and vertical", "True north and magnetic north", "Grid north and true north", "Two survey lines"]', 1, 'Civil Engineering', 'Medium', 'It varies with place and time.', NOW(), NOW()),
(@ce1, 'Local attraction in compass surveying is caused by:', '["Sunlight", "Wind", "Rain", "Nearby magnetic materials such as iron"]', 3, 'Civil Engineering', 'Medium', 'It disturbs the compass needle.', NOW(), NOW()),
(@ce1, 'The prismatic compass measures bearings in the:', '["Grads", "Whole circle bearing system", "Radians only", "Quadrantal bearing system"]', 1, 'Civil Engineering', 'Medium', 'The surveyor''s compass uses quadrantal bearings.', NOW(), NOW()),
(@ce1, 'Closing error in a traverse is usually adjusted by:', '["Euler''s formula", "Simpson''s rule", "Bowditch''s rule (or transit rule)", "Darcy''s law"]', 2, 'Civil Engineering', 'Medium', 'Bowditch''s rule distributes error in proportion to line lengths.', NOW(), NOW()),
(@ce1, 'Simpson''s rule for area calculation requires:', '["No ordinates", "Any number of ordinates", "Only two ordinates", "An even number of divisions (odd number of ordinates)"]', 3, 'Civil Engineering', 'Medium', 'The trapezoidal rule has no such restriction.', NOW(), NOW()),
(@ce1, 'GPS determines position using:', '["Signals from multiple satellites", "Ground radar", "Sound waves", "Magnetic compass"]', 0, 'Civil Engineering', 'Medium', 'At least four satellites are needed for 3D position and time.', NOW(), NOW()),
(@ce1, 'Remote sensing data used for mapping is mainly obtained from:', '["Chain surveys", "Ground levelling", "Compass surveys", "Satellites and aircraft sensors"]', 3, 'Civil Engineering', 'Medium', 'GIS is used to store and analyse spatial data.', NOW(), NOW()),
(@ce1, 'GIS stands for:', '["Ground Inspection Survey", "General Infrastructure Scheme", "Global Imaging Satellite", "Geographic Information System"]', 3, 'Civil Engineering', 'Medium', 'It integrates spatial data with attributes.', NOW(), NOW()),
(@ce1, 'Bernoulli''s equation in fluid mechanics represents conservation of:', '["Charge", "Mass", "Energy", "Momentum"]', 2, 'Civil Engineering', 'Medium', 'Pressure head + velocity head + elevation head = constant.', NOW(), NOW()),
(@ce1, 'The continuity equation for incompressible flow is:', '["F = ma", "A₁V₁ = A₂V₂", "P + ρgh = constant", "Q = CA√(2gH) only"]', 1, 'Civil Engineering', 'Medium', 'It expresses conservation of mass.', NOW(), NOW()),
(@ce1, 'A venturimeter is used to measure:', '["Pressure in a tank", "Discharge in a pipe", "Velocity in open channels only", "Viscosity"]', 1, 'Civil Engineering', 'Medium', 'It uses the pressure difference between throat and inlet.', NOW(), NOW()),
(@ce1, 'A Pitot tube measures:', '["Viscosity", "Discharge directly", "Flow velocity at a point", "Density"]', 2, 'Civil Engineering', 'Medium', 'It measures stagnation pressure.', NOW(), NOW()),
(@ce1, 'Reynolds number is the ratio of:', '["Surface tension to gravity", "Gravity to inertial forces", "Pressure to viscous forces", "Inertial forces to viscous forces"]', 3, 'Civil Engineering', 'Medium', 'It determines laminar or turbulent flow.', NOW(), NOW()),
(@ce1, 'Flow in a pipe is generally laminar when the Reynolds number is below about:', '["10,000", "2,000", "100,000", "500"]', 1, 'Civil Engineering', 'Medium', 'Above about 4,000 it is turbulent.', NOW(), NOW()),
(@ce1, 'Froude number is used mainly in:', '["Open channel flow", "Aerodynamics only", "Heat transfer", "Pipe flow only"]', 0, 'Civil Engineering', 'Medium', 'It is the ratio of inertial to gravity forces.', NOW(), NOW()),
(@ce1, 'Flow in an open channel is subcritical when the Froude number is:', '["Equal to 1", "Zero", "Less than 1", "Greater than 1"]', 2, 'Civil Engineering', 'Medium', 'Fr = 1 is critical flow.', NOW(), NOW()),
(@ce1, 'A hydraulic jump occurs when flow changes from:', '["Laminar to turbulent in pipes", "Subcritical to supercritical", "Critical to critical", "Supercritical to subcritical"]', 3, 'Civil Engineering', 'Medium', 'It dissipates energy below spillways.', NOW(), NOW()),
(@ce1, 'The Darcy-Weisbach equation is used to calculate:', '["Hydrostatic pressure", "Discharge over weirs", "Head loss due to friction in pipes", "Buoyancy"]', 2, 'Civil Engineering', 'Medium', 'hf = fLV²/(2gD).', NOW(), NOW()),
(@ce1, 'Manning''s formula is used to calculate:', '["Weir discharge", "Pipe friction only", "Velocity of flow in open channels", "Groundwater flow"]', 2, 'Civil Engineering', 'Medium', 'V = (1/n) R^(2/3) S^(1/2).', NOW(), NOW()),
(@ce1, 'The most economical rectangular channel section has a depth equal to:', '["Half the width", "One-quarter of the width", "Equal to the width", "Twice the width"]', 0, 'Civil Engineering', 'Medium', 'The hydraulic radius is then half the depth.', NOW(), NOW()),
(@ce1, 'Hydraulic radius is:', '["Velocity ÷ slope", "Wetted perimeter ÷ area", "Depth x width", "Area of flow ÷ wetted perimeter"]', 3, 'Civil Engineering', 'Medium', 'It reflects channel efficiency.', NOW(), NOW()),
(@ce1, 'Water hammer in pipes occurs due to:', '["Air in tanks", "Sudden closure of a valve", "Slow filling", "Low pressure"]', 1, 'Civil Engineering', 'Medium', 'It causes a pressure surge.', NOW(), NOW()),
(@ce1, 'A surge tank is provided in hydropower schemes to:', '["Filter water", "Increase velocity", "Reduce water hammer pressures", "Store electricity"]', 2, 'Civil Engineering', 'Medium', 'It absorbs pressure fluctuations.', NOW(), NOW()),
(@ce1, 'The centre of pressure on a submerged vertical surface lies:', '["At the centroid", "Below the centroid", "At the free surface", "Above the centroid"]', 1, 'Civil Engineering', 'Medium', 'Pressure increases with depth.', NOW(), NOW()),
(@ce1, 'A body floats in stable equilibrium if the metacentre is:', '["At the centre of gravity", "Below the centre of gravity", "At the water surface", "Above the centre of gravity"]', 3, 'Civil Engineering', 'Medium', 'Metacentric height must be positive.', NOW(), NOW()),
(@ce1, 'Tarbela Dam is built on the:', '["Chenab River", "Jhelum River", "Kabul River", "Indus River"]', 3, 'Civil Engineering', 'Medium', 'It is one of the largest earth-filled dams in the world.', NOW(), NOW()),
(@ce1, 'Mangla Dam is built on the:', '["Ravi River", "Indus River", "Jhelum River", "Sutlej River"]', 2, 'Civil Engineering', 'Medium', 'It was completed in 1967.', NOW(), NOW()),
(@ce1, 'The Indus Waters Treaty was signed in:', '["1972", "1991", "1960", "1947"]', 2, 'Civil Engineering', 'Medium', 'It was brokered by the World Bank.', NOW(), NOW()),
(@ce1, 'Under the Indus Waters Treaty, Pakistan received exclusive use of the:', '["Ravi, Beas and Sutlej", "Indus only", "All six rivers", "Indus, Jhelum and Chenab"]', 3, 'Civil Engineering', 'Medium', 'India received the eastern rivers.', NOW(), NOW()),
(@ce1, 'A barrage differs from a dam because a barrage:', '["Stores large volumes of water", "Is built only on small streams", "Has no gates", "Raises water level with gates for diversion, with little storage"]', 3, 'Civil Engineering', 'Medium', 'Examples include Sukkur and Kotri barrages.', NOW(), NOW()),
(@ce1, 'The Sukkur Barrage is on the:', '["Jhelum River", "Chenab River", "Ravi River", "Indus River"]', 3, 'Civil Engineering', 'Medium', 'It was completed in 1932.', NOW(), NOW()),
(@ce1, 'Duty of water in irrigation is the:', '["Water rate", "Area irrigated per unit discharge", "Depth of water applied", "Time of irrigation"]', 1, 'Civil Engineering', 'Medium', 'Delta is the total depth of water required by a crop.', NOW(), NOW()),
(@ce1, 'Waterlogging is mainly caused by:', '["Low water table", "Rise of the water table due to seepage from canals and poor drainage", "Dry climate only", "Excess rainfall only"]', 1, 'Civil Engineering', 'Medium', 'Salinity often follows waterlogging.', NOW(), NOW()),
(@ce1, 'Lining of canals is done to:', '["Reduce velocity", "Increase seepage", "Increase evaporation", "Reduce seepage losses"]', 3, 'Civil Engineering', 'Medium', 'It also helps control waterlogging.', NOW(), NOW()),
(@ce1, 'The hydrological cycle is driven mainly by:', '["Tides", "Wind only", "Solar energy", "Earth''s rotation"]', 2, 'Civil Engineering', 'Medium', 'Evaporation, condensation and precipitation.', NOW(), NOW()),
(@ce1, 'A rain gauge measures:', '["Depth of rainfall", "Wind speed", "Intensity only in kg", "Humidity"]', 0, 'Civil Engineering', 'Medium', 'The symon''s gauge is non-recording.', NOW(), NOW()),
(@ce1, 'The unit hydrograph is the hydrograph of direct runoff from:', '["Groundwater only", "A unit depth of effective rainfall in unit duration", "Any storm", "A single day of rain"]', 1, 'Civil Engineering', 'Medium', 'It was proposed by Sherman.', NOW(), NOW()),
(@ce1, 'The rational method estimates peak runoff as:', '["Q = CIA", "Q = AV", "Q = CA√(2gH)", "Q = kiA"]', 0, 'Civil Engineering', 'Medium', 'C = runoff coefficient, I = intensity, A = area.', NOW(), NOW()),
(@ce1, 'Biochemical Oxygen Demand (BOD) measures:', '["Water hardness", "Oxygen required by microorganisms to decompose organic matter", "Dissolved oxygen in water", "Chemical oxygen demand"]', 1, 'Civil Engineering', 'Medium', 'Standard BOD is measured over 5 days at 20 °C.', NOW(), NOW()),
(@ce1, 'Hardness of water is mainly caused by:', '["Nitrates", "Sodium chloride", "Calcium and magnesium salts", "Iron only"]', 2, 'Civil Engineering', 'Medium', 'Temporary hardness is due to bicarbonates.', NOW(), NOW()),
(@ce1, 'Temporary hardness can be removed by:', '["Boiling", "Adding alum", "Filtration", "Chlorination"]', 0, 'Civil Engineering', 'Medium', 'Bicarbonates precipitate on boiling.', NOW(), NOW()),
(@ce1, 'Coagulation in water treatment commonly uses:', '["Fluoride", "Chlorine", "Lime only", "Alum"]', 3, 'Civil Engineering', 'Medium', 'It clumps fine particles into flocs.', NOW(), NOW()),
(@ce1, 'The most widely used disinfectant in water supply is:', '["Ozone only", "Alum", "Chlorine", "Lime"]', 2, 'Civil Engineering', 'Medium', 'Residual chlorine protects the distribution system.', NOW(), NOW()),
(@ce1, 'WHO guideline for drinking-water pH is about:', '["6.5–8.5", "4–5", "2–3", "9–11"]', 0, 'Civil Engineering', 'Medium', 'pH outside this range affects taste and pipes.', NOW(), NOW()),
(@ce1, 'Arsenic contamination of groundwater is a problem in parts of:', '["Northern Areas only", "No part of Pakistan", "Balochistan coast only", "Punjab and Sindh"]', 3, 'Civil Engineering', 'Medium', 'WHO guideline value is 10 µg/L.', NOW(), NOW()),
(@ce1, 'A septic tank provides:', '["Complete purification", "Primary treatment of sewage by settling and anaerobic digestion", "Aerobic treatment only", "Chlorination"]', 1, 'Civil Engineering', 'Medium', 'Effluent goes to a soak pit or drain field.', NOW(), NOW()),
(@ce1, 'The activated sludge process is a:', '["Secondary aerobic biological treatment", "Chemical treatment", "Disinfection method", "Primary treatment"]', 0, 'Civil Engineering', 'Medium', 'It uses aeration and recycled sludge.', NOW(), NOW()),
(@ce1, 'Flexible pavements transfer load mainly by:', '["Grain-to-grain contact through layers", "Beam action", "Tension", "Slab action"]', 0, 'Civil Engineering', 'Medium', 'Rigid (concrete) pavements use slab action.', NOW(), NOW()),
(@ce1, 'Rigid pavements are made of:', '["Earth", "Asphalt", "Gravel only", "Portland cement concrete"]', 3, 'Civil Engineering', 'Medium', 'They have higher initial cost but longer life.', NOW(), NOW()),
(@ce1, 'Bitumen penetration test measures its:', '["Softening point", "Hardness (consistency)", "Ductility", "Flash point"]', 1, 'Civil Engineering', 'Medium', 'Lower penetration means harder bitumen.', NOW(), NOW()),
(@ce1, 'The ring and ball test is used to find the:', '["Ductility", "Viscosity of cement", "Penetration", "Softening point of bitumen"]', 3, 'Civil Engineering', 'Medium', 'It indicates temperature susceptibility.', NOW(), NOW()),
(@ce1, 'Marshall stability test is used for:', '["Steel testing", "Soil compaction", "Concrete mix design", "Design of bituminous (asphalt) mixes"]', 3, 'Civil Engineering', 'Medium', 'It determines optimum bitumen content.', NOW(), NOW()),
(@ce1, 'Camber in a road is provided to:', '["Drain rainwater from the road surface", "Reduce cost", "Improve appearance", "Increase speed"]', 0, 'Civil Engineering', 'Medium', 'Typical values are 2–3% for bituminous roads.', NOW(), NOW()),
(@ce1, 'Super-elevation on a horizontal curve is provided to:', '["Drain water only", "Counteract centrifugal force", "Reduce cost", "Increase friction only"]', 1, 'Civil Engineering', 'Medium', 'e + f = V²/(gR).', NOW(), NOW()),
(@ce1, 'Sight distance needed for a driver to stop safely is the:', '["Headlight distance", "Stopping sight distance", "Overtaking sight distance", "Intermediate distance"]', 1, 'Civil Engineering', 'Medium', 'It includes reaction and braking distance.', NOW(), NOW()),
(@ce1, 'The standard rail gauge mainly used by Pakistan Railways is:', '["Standard gauge (1,435 mm)", "Metre gauge (1,000 mm)", "Narrow gauge (762 mm)", "Broad gauge (1,676 mm)"]', 3, 'Civil Engineering', 'Medium', 'ML-1 is broad gauge.', NOW(), NOW()),
(@ce1, 'ML-1 railway project in Pakistan runs between:', '["Karachi and Gwadar", "Islamabad and Gilgit", "Karachi and Peshawar", "Lahore and Quetta"]', 2, 'Civil Engineering', 'Medium', 'It is part of CPEC.', NOW(), NOW()),
(@ce1, 'Coning of wheels in railways is provided to:', '["Make noise", "Increase friction", "Help the vehicle negotiate curves and keep it centred", "Reduce weight"]', 2, 'Civil Engineering', 'Medium', 'Wheel treads are tapered.', NOW(), NOW()),
(@ce1, 'Ballast in railway track is provided to:', '["Distribute load, provide drainage and hold sleepers", "Decorate", "Hold rails directly", "Increase noise"]', 0, 'Civil Engineering', 'Medium', 'Broken stone is the usual ballast.', NOW(), NOW()),
(@ce1, 'Sleepers in railway track are used to:', '["Generate power", "Provide drainage only", "Hold rails to gauge and transfer load to ballast", "Store tools"]', 2, 'Civil Engineering', 'Medium', 'They may be wooden, steel or concrete.', NOW(), NOW()),
(@ce1, 'Creep of rails means:', '["Rail wear", "Longitudinal movement of rails along the track", "Rail bending", "Rail painting"]', 1, 'Civil Engineering', 'Medium', 'It is caused by wave action and braking.', NOW(), NOW()),
(@ce1, 'A switch (points) in railways is used to:', '["Signal drivers", "Divert trains from one track to another", "Stop trains", "Measure speed"]', 1, 'Civil Engineering', 'Medium', 'Turnouts include switches and crossings.', NOW(), NOW()),
(@ce1, 'Expansion gaps are left between rails to:', '["Reduce weight", "Make noise", "Allow thermal expansion", "Improve drainage"]', 2, 'Civil Engineering', 'Medium', 'Long welded rails use special stress management.', NOW(), NOW()),
(@ce1, 'Cant (super-elevation) on railway curves is the:', '["Distance between sleepers", "Wear of rails", "Gap between rails", "Raising of the outer rail above the inner rail"]', 3, 'Civil Engineering', 'Medium', 'It balances centrifugal force.', NOW(), NOW()),
(@ce1, 'The Khyber Pass railway and Bolan Pass railway are notable for:', '["Elevated metro lines", "Steep mountain gradients and tunnels", "Flat desert routes", "Underwater tunnels"]', 1, 'Civil Engineering', 'Medium', 'The Khojak tunnel is on the Quetta–Chaman line.', NOW(), NOW()),
(@ce1, 'The Khojak Tunnel is located in:', '["Khyber Pakhtunkhwa", "Balochistan", "Gilgit-Baltistan", "Punjab"]', 1, 'Civil Engineering', 'Medium', 'Completed in 1891, it is about 3.9 km long.', NOW(), NOW()),
(@ce1, 'In estimation, the "long wall short wall" method is used for:', '["Steel design", "Calculating quantities of brickwork and foundations", "Levelling", "Concrete mix"]', 1, 'Civil Engineering', 'Medium', 'Centre-line method is an alternative.', NOW(), NOW()),
(@ce1, 'Brickwork is usually measured in:', '["Cubic units (m³ or cft)", "Linear units", "Square units only", "Numbers only"]', 0, 'Civil Engineering', 'Medium', 'Thin partitions may be measured in area.', NOW(), NOW()),
(@ce1, 'Plastering is measured in:', '["Kilograms", "Cubic units", "Square units (m² or sft)", "Linear units"]', 2, 'Civil Engineering', 'Medium', 'Deductions are made for large openings.', NOW(), NOW()),
(@ce1, 'Steel reinforcement is measured by:', '["Volume", "Length only", "Area", "Weight (kg or tonnes)"]', 3, 'Civil Engineering', 'Medium', 'Weight per metre = d²/162 kg (d in mm).', NOW(), NOW()),
(@ce1, 'The weight per metre of a steel bar of diameter d mm is approximately:', '["d²/162 kg", "d²/100 kg", "d/162 kg", "d³/162 kg"]', 0, 'Civil Engineering', 'Medium', 'A 16 mm bar weighs about 1.58 kg/m.', NOW(), NOW()),
(@ce1, 'A Bill of Quantities (BOQ) contains:', '["The contractor''s profit only", "Only the drawings", "Itemised quantities and descriptions of work", "Site photographs"]', 2, 'Civil Engineering', 'Medium', 'Contractors price the BOQ in tenders.', NOW(), NOW()),
(@ce1, 'Rate analysis determines:', '["The project duration", "Only the cost of cement", "The cost of a unit quantity of work including materials, labour and overheads", "The structural strength"]', 2, 'Civil Engineering', 'Medium', 'Contractor''s profit is included.', NOW(), NOW()),
(@ce1, 'Market Rate System (MRS) and Composite Schedule of Rates are used in Pakistan for:', '["Traffic control", "Estimating costs of government works", "Railway signalling", "Design of bridges"]', 1, 'Civil Engineering', 'Medium', 'They are periodically revised.', NOW(), NOW()),
(@ce1, 'PEC stands for:', '["Public Engineering Corporation", "Pakistan Engineering Council", "Planning and Engineering Commission", "Pakistan Electrical Company"]', 1, 'Civil Engineering', 'Medium', 'Registration with PEC is required to practise engineering.', NOW(), NOW()),
(@ce1, 'PEC was established under the:', '["PPRA Ordinance 2002", "Engineers Act 1947", "PEC Act 1976", "Companies Act 2017"]', 2, 'Civil Engineering', 'Medium', 'It regulates the engineering profession.', NOW(), NOW()),
(@ce1, 'The FIDIC conditions of contract are:', '["Soil testing standards", "Internationally used standard forms for construction contracts", "Pakistan tax rules", "Design codes for concrete"]', 1, 'Civil Engineering', 'Medium', 'FIDIC = International Federation of Consulting Engineers.', NOW(), NOW()),
(@ce1, 'In construction management, CPM stands for:', '["Cost Per Metre", "Critical Path Method", "Contract Price Mechanism", "Construction Project Management only"]', 1, 'Civil Engineering', 'Medium', 'Activities on the critical path have zero float.', NOW(), NOW()),
(@ce1, 'PERT uses three time estimates:', '["Fast, slow and average", "Start, middle and end", "Optimistic, most likely and pessimistic", "Day, week and month"]', 2, 'Civil Engineering', 'Medium', 'Expected time = (to + 4tm + tp)/6.', NOW(), NOW()),
(@ce1, 'Float (slack) of an activity means:', '["Its cost", "Its total duration", "The time it can be delayed without delaying the project", "Its resources"]', 2, 'Civil Engineering', 'Medium', 'Critical activities have zero float.', NOW(), NOW()),
(@ce1, 'A Gantt chart is a:', '["Network diagram", "Cost estimate", "Bar chart showing activities against time", "Drawing"]', 2, 'Civil Engineering', 'Medium', 'It was developed by Henry Gantt.', NOW(), NOW()),
(@ce1, 'The Building Code of Pakistan (Seismic Provisions) was first issued in:', '["2020", "2007", "1947", "1990"]', 1, 'Civil Engineering', 'Medium', 'It followed the 2005 earthquake.', NOW(), NOW()),
(@ce1, 'The October 2005 earthquake mainly affected:', '["Karachi", "Quetta only", "Gwadar", "Azad Kashmir and Khyber Pakhtunkhwa"]', 3, 'Civil Engineering', 'Medium', 'It killed over 80,000 people.', NOW(), NOW()),
(@ce1, 'Base shear in seismic design depends on:', '["Seismic zone, building weight, importance and response factors", "Only colour", "Paint quality", "Only roof type"]', 0, 'Civil Engineering', 'Medium', 'Codes give the formula V = CsW.', NOW(), NOW()),
(@ce1, 'Shear walls in buildings are provided mainly to resist:', '["Water pressure", "Lateral loads from wind and earthquakes", "Heat", "Gravity loads only"]', 1, 'Civil Engineering', 'Medium', 'They increase lateral stiffness.', NOW(), NOW()),
(@ce1, 'A soft storey in a building is:', '["A storey made of wood", "A storey with much lower stiffness than others, often an open ground floor", "A roof", "A basement"]', 1, 'Civil Engineering', 'Medium', 'It is a common cause of earthquake collapse.', NOW(), NOW()),
(@ce1, 'Strong column-weak beam design ensures that:', '["Beams yield before columns in an earthquake", "Columns are made of steel only", "No beam is used", "Columns fail first"]', 0, 'Civil Engineering', 'Medium', 'It prevents storey collapse.', NOW(), NOW()),
(@ce1, 'Dead load on a structure is:', '["Wind load", "Earthquake load", "Its own permanent weight", "Movable loads"]', 2, 'Civil Engineering', 'Medium', 'Live load includes people and furniture.', NOW(), NOW()),
(@ce1, 'Live load on a structure includes:', '["Self-weight of slabs", "Occupants, furniture and movable equipment", "Earth pressure only", "Wind only"]', 1, 'Civil Engineering', 'Medium', 'Codes specify minimum live loads by occupancy.', NOW(), NOW()),
(@ce1, 'Unit weight of reinforced concrete is about:', '["24–25 kN/m³ (about 150 lb/ft³)", "5 kN/m³", "50 kN/m³", "10 kN/m³"]', 0, 'Civil Engineering', 'Medium', 'Plain concrete is about 23–24 kN/m³.', NOW(), NOW()),
(@ce1, 'Unit weight of steel is about:', '["25 kN/m³", "10 kN/m³", "150 kN/m³", "78.5 kN/m³ (7,850 kg/m³)"]', 3, 'Civil Engineering', 'Medium', 'It is about 3.3 times concrete.', NOW(), NOW()),
(@ce1, 'Unit weight of water is:', '["78.5 kN/m³", "1 kN/m³", "25 kN/m³", "9.81 kN/m³ (1,000 kg/m³)"]', 3, 'Civil Engineering', 'Medium', 'It is used in hydrostatic calculations.', NOW(), NOW()),
(@ce1, 'Steel structures connect members by:', '["Bolts, rivets or welds", "Glue", "Mortar only", "Nails"]', 0, 'Civil Engineering', 'Medium', 'Welding is common in modern practice.', NOW(), NOW()),
(@ce1, 'A fillet weld is designed for:', '["Shear on its throat", "Compression only", "Pure tension only", "Torsion only"]', 0, 'Civil Engineering', 'Medium', 'Throat thickness ≈ 0.7 x leg size.', NOW(), NOW()),
(@ce1, 'A plate girder is a:', '["Built-up I-section beam made of plates", "Truss joint", "Column base", "Foundation"]', 0, 'Civil Engineering', 'Medium', 'It is used for long spans and heavy loads.', NOW(), NOW()),
(@ce1, 'Lacing and battening are used in:', '["Built-up steel columns", "Foundations", "Concrete slabs", "Roads"]', 0, 'Civil Engineering', 'Medium', 'They tie component sections together.', NOW(), NOW()),
(@ce1, 'The yield strength of mild steel (A36) is about:', '["250 MPa", "1,000 MPa", "50 MPa", "2,500 MPa"]', 0, 'Civil Engineering', 'Medium', 'Its ultimate strength is about 400 MPa.', NOW(), NOW()),
(@ce1, 'A bridge carrying a road over another road is called a:', '["Culvert", "Causeway", "Aqueduct", "Flyover (overpass)"]', 3, 'Civil Engineering', 'Medium', 'An aqueduct carries a canal over a river or drain.', NOW(), NOW()),
(@ce1, 'A culvert is:', '["A small structure allowing water to pass under a road or railway", "A tunnel for trains", "A dam", "A large suspension bridge"]', 0, 'Civil Engineering', 'Medium', 'Box and pipe culverts are common.', NOW(), NOW()),
(@ce1, 'A causeway is:', '["A high-level bridge", "A submersible road crossing over a shallow stream", "A railway signal", "A tunnel"]', 1, 'Civil Engineering', 'Medium', 'It may be overtopped in floods.', NOW(), NOW()),
(@ce1, 'The Karakoram Highway (N-35), a major engineering feat through the mountains, links Pakistan to:', '["India", "Iran", "Afghanistan", "China"]', 3, 'Civil Engineering', 'Medium', 'It crosses the Khunjerab Pass.', NOW(), NOW()),
(@ce1, 'The Lowari Tunnel connects Dir with:', '["Chitral", "Gilgit", "Peshawar", "Swat"]', 0, 'Civil Engineering', 'Medium', 'It provides all-weather access to Chitral.', NOW(), NOW()),
(@ce1, 'Kohat Tunnel is on the:', '["Indus Highway (N-55)", "Karakoram Highway", "Motorway M-2", "GT Road"]', 0, 'Civil Engineering', 'Medium', 'It was built with Japanese assistance.', NOW(), NOW()),
(@ce1, 'The first motorway in Pakistan was the:', '["M-9 (Karachi–Hyderabad)", "M-2 (Lahore–Islamabad)", "M-1 (Peshawar–Islamabad)", "M-5 (Multan–Sukkur)"]', 1, 'Civil Engineering', 'Medium', 'It opened in 1997.', NOW(), NOW()),
(@ce1, 'In GB''s mountainous terrain, roads are threatened most by:', '["Landslides, rockfall and glacial floods", "Sand dunes", "Frost-free conditions", "Sea waves"]', 0, 'Civil Engineering', 'Medium', 'Slope stabilisation is vital.', NOW(), NOW()),
(@ce1, 'Retaining walls in hilly roads are commonly built as:', '["Timber walls only", "Glass walls", "Steel sheet piles only", "Gravity walls of stone masonry or gabions"]', 3, 'Civil Engineering', 'Medium', 'Gabions are wire baskets filled with stone.', NOW(), NOW()),
(@ce1, 'Gabions are:', '["Timber logs", "Concrete blocks", "Wire mesh baskets filled with stones", "Rubber tyres"]', 2, 'Civil Engineering', 'Medium', 'They are flexible and permeable.', NOW(), NOW()),
(@ce1, 'The angle of repose is:', '["The angle of a roof", "The maximum slope at which loose material remains stable", "The angle of a staircase", "A survey angle"]', 1, 'Civil Engineering', 'Medium', 'For dry sand it is about 30–35°.', NOW(), NOW()),
(@ce1, 'In architecture and building planning, orientation of a building affects mainly:', '["The legal title", "Only the colour", "Cement quality", "Sunlight, ventilation and energy use"]', 3, 'Civil Engineering', 'Medium', 'In Pakistan, south-facing windows gain winter sun.', NOW(), NOW()),
(@ce1, 'The riser in a staircase is the:', '["Handrail", "Horizontal part of a step", "Vertical part of a step", "Landing"]', 2, 'Civil Engineering', 'Medium', 'The tread is the horizontal part.', NOW(), NOW()),
(@ce1, 'A common rule for comfortable stairs is:', '["R + T = 1,000 mm", "R = 2T", "R = T", "2R + T = about 600–640 mm"]', 3, 'Civil Engineering', 'Medium', 'R = riser, T = tread.', NOW(), NOW()),
(@ce1, 'A building''s floor area ratio (FAR) is:', '["Height ÷ width", "Number of rooms", "Total floor area ÷ plot area", "Plot area ÷ floor area"]', 2, 'Civil Engineering', 'Medium', 'Building regulations limit FAR.', NOW(), NOW()),
(@ce1, 'Setbacks in building bye-laws are:', '["Minimum open spaces required between building and plot boundaries", "Foundation depths", "Window sizes", "Roof slopes"]', 0, 'Civil Engineering', 'Medium', 'They ensure light, air and fire safety.', NOW(), NOW()),
(@ce1, 'Fire exits in public buildings should:', '["Open outwards in the direction of escape", "Open inwards only", "Be locked during use", "Be hidden"]', 0, 'Civil Engineering', 'Medium', 'This prevents crushing during evacuation.', NOW(), NOW()),
(@ce1, 'Thermal insulation in buildings reduces:', '["Natural light", "Ventilation", "Heat transfer through walls and roofs", "Strength"]', 2, 'Civil Engineering', 'Medium', 'It cuts cooling and heating energy.', NOW(), NOW()),
(@ce1, 'Cavity walls are provided to:', '["Save bricks only", "Increase noise", "Increase load capacity only", "Improve thermal insulation and prevent dampness"]', 3, 'Civil Engineering', 'Medium', 'Two leaves are separated by an air gap.', NOW(), NOW()),
(@ce1, 'Lime mortar sets mainly by:', '["Hydration only", "Drying in sunlight only", "Freezing", "Carbonation (absorbing CO₂ from the air)"]', 3, 'Civil Engineering', 'Medium', 'Hydraulic limes also set by hydration.', NOW(), NOW()),
(@ce1, 'Efflorescence on brick walls is caused by:', '["Soluble salts carried to the surface by water", "Termites", "Excess cement", "Paint"]', 0, 'Civil Engineering', 'Medium', 'White deposits appear after drying.', NOW(), NOW()),
(@ce1, 'Termite-proofing of buildings is done by:', '["Using glass bricks", "Painting walls", "Treating the soil with chemicals before construction", "Using more cement"]', 2, 'Civil Engineering', 'Medium', 'Anti-termite treatment protects timber.', NOW(), NOW()),
(@ce1, 'A sunshade (chajja) is provided to:', '["Store water", "Strengthen the foundation", "Hold up the roof", "Protect openings from sun and rain"]', 3, 'Civil Engineering', 'Medium', 'It is usually a cantilever projection.', NOW(), NOW()),
(@ce1, 'A parapet wall is:', '["A partition", "A low wall along the edge of a roof or balcony", "A boundary wall only", "A foundation wall"]', 1, 'Civil Engineering', 'Medium', 'It provides safety.', NOW(), NOW()),
(@ce1, 'Ferrocement consists of:', '["Cement mortar reinforced with closely spaced wire mesh", "Brick and lime", "Concrete without steel", "Steel and timber"]', 0, 'Civil Engineering', 'Medium', 'It is used for thin shells and water tanks.', NOW(), NOW()),
(@ce1, 'Precast concrete elements are:', '["Temporary only", "Cast in place", "Made only of steel", "Cast in a factory or yard and then installed"]', 3, 'Civil Engineering', 'Medium', 'They offer quality control and speed.', NOW(), NOW()),
(@ce1, 'Shotcrete (gunite) is concrete that is:', '["Poured into forms", "Sprayed pneumatically onto a surface", "Made without cement", "Precast"]', 1, 'Civil Engineering', 'Medium', 'It is used in tunnels and slope protection.', NOW(), NOW()),
(@ce1, 'Formwork (shuttering) should be:', '["Flexible and leaky", "Rigid, watertight and easy to remove", "Made only of glass", "Permanent always"]', 1, 'Civil Engineering', 'Medium', 'Slab soffits are usually removed after 7–14 days.', NOW(), NOW()),
(@ce1, 'Honeycombing in concrete is caused by:', '["Too much cement", "Excess curing", "Use of plasticiser", "Inadequate compaction or segregation"]', 3, 'Civil Engineering', 'Medium', 'Vibration reduces honeycombing.', NOW(), NOW()),
(@ce1, 'The water pressure at a depth of 20 m (γ = 9.81 kN/m³) is:', '["20 kPa", "98.1 kPa", "196.2 kPa", "1,962 kPa"]', 2, 'Civil Engineering', 'Easy', 'p = γh.', NOW(), NOW()),
(@ce1, 'The water pressure at a depth of 15 m (γ = 9.81 kN/m³) is:', '["1,471.5 kPa", "15 kPa", "73.58 kPa", "147.15 kPa"]', 3, 'Civil Engineering', 'Easy', 'p = γh.', NOW(), NOW()),
(@ce1, 'In PERT, optimistic, most likely and pessimistic times are 2, 5 and 14 days. The expected time is:', '["7 days", "5 days", "8 days", "6 days"]', 3, 'Civil Engineering', 'Medium', 'te = (to + 4tm + tp)/6.', NOW(), NOW()),
(@ce1, 'An axial load of 100 kN acts on a bar of cross-sectional area 2000 mm². The stress is:', '["5 MPa", "0.05 MPa", "500 MPa", "50 MPa"]', 3, 'Civil Engineering', 'Easy', 'σ = P/A = 100000 N / 2000 mm² = 50 MPa.', NOW(), NOW()),
(@ce1, 'A wall is 12 m long, 0.23 m thick and 4 m high. Its volume of masonry is:', '["11.04 m³", "48 m³", "22.08 m³", "16.23 m³"]', 0, 'Civil Engineering', 'Easy', 'Volume = length x thickness x height.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 8 m carries a central point load of 80 kN. The maximum bending moment is:', '["640 kN·m", "80 kN·m", "320 kN·m", "160 kN·m"]', 3, 'Civil Engineering', 'Medium', 'M = WL/4 = 160 kN·m.', NOW(), NOW()),
(@ce1, 'The water pressure at a depth of 30 m (γ = 9.81 kN/m³) is:', '["2,943 kPa", "294.3 kPa", "30 kPa", "147.15 kPa"]', 1, 'Civil Engineering', 'Easy', 'p = γh.', NOW(), NOW()),
(@ce1, 'An axial load of 300 kN acts on a bar of cross-sectional area 500 mm². The stress is:', '["0.6 MPa", "60 MPa", "6,000 MPa", "600 MPa"]', 3, 'Civil Engineering', 'Easy', 'σ = P/A = 300000 N / 500 mm² = 600 MPa.', NOW(), NOW()),
(@ce1, 'A cantilever 2 m long carries a point load of 10 kN at its free end. The maximum bending moment is:', '["10 kN·m", "5 kN·m", "20 kN·m", "40 kN·m"]', 2, 'Civil Engineering', 'Medium', 'M = WL = 20 kN·m at the fixed end.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 10 m carries a UDL of 30 kN/m. The maximum bending moment is:', '["375 kN·m", "750 kN·m", "250 kN·m", "150 kN·m"]', 0, 'Civil Engineering', 'Medium', 'M = wL²/8 = 30 x 10² / 8 = 375 kN·m.', NOW(), NOW()),
(@ce1, 'Point A has RL 250 m and point B, 500 m away, has RL 252 m. The gradient from A to B is:', '["4 %", "0.4 %", "250 %", "0.04 %"]', 1, 'Civil Engineering', 'Medium', 'Gradient = 2/500 x 100.', NOW(), NOW()),
(@ce1, 'A concrete mix contains 180 kg of water and 400 kg of cement per m³. The water-cement ratio is:', '["0.55", "0.35", "0.45", "2.22"]', 2, 'Civil Engineering', 'Easy', 'w/c = 180/400 = 0.45.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 4 m carries a UDL of 25 kN/m. The maximum bending moment is:', '["33.33 kN·m", "200 kN·m", "100 kN·m", "50 kN·m"]', 3, 'Civil Engineering', 'Medium', 'M = wL²/8 = 25 x 4² / 8 = 50 kN·m.', NOW(), NOW()),
(@ce1, 'Using d²/162, the weight of 100 m of 20 mm steel bar is about:', '["493.82 kg", "246.91 kg", "400 kg", "12.35 kg"]', 1, 'Civil Engineering', 'Medium', '20²/162 = 2.469 kg/m x 100 m.', NOW(), NOW()),
(@ce1, 'A cantilever 4 m long carries a point load of 40 kN at its free end. The maximum bending moment is:', '["160 kN·m", "640 kN·m", "80 kN·m", "40 kN·m"]', 0, 'Civil Engineering', 'Medium', 'M = WL = 160 kN·m at the fixed end.', NOW(), NOW()),
(@ce1, 'Point A has RL 150 m and point B, 500 m away, has RL 152.5 m. The gradient from A to B is:', '["5 %", "0.5 %", "200 %", "0.05 %"]', 1, 'Civil Engineering', 'Medium', 'Gradient = 2.5/500 x 100.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 12 m carries a UDL of 5 kN/m. The maximum bending moment is:', '["30 kN·m", "90 kN·m", "60 kN·m", "180 kN·m"]', 1, 'Civil Engineering', 'Medium', 'M = wL²/8 = 5 x 12² / 8 = 90 kN·m.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 5 m carries a UDL of 18 kN/m. Each support reaction is:', '["56.25 kN", "90 kN", "45 kN", "22.5 kN"]', 2, 'Civil Engineering', 'Easy', 'R = wL/2 = 45 kN.', NOW(), NOW()),
(@ce1, 'A wall is 20 m long, 0.23 m thick and 3 m high. Its volume of masonry is:', '["13.8 m³", "27.6 m³", "60 m³", "23.23 m³"]', 0, 'Civil Engineering', 'Easy', 'Volume = length x thickness x height.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 6 m carries a UDL of 10 kN/m. The maximum bending moment is:', '["180 kN·m", "90 kN·m", "45 kN·m", "30 kN·m"]', 2, 'Civil Engineering', 'Medium', 'M = wL²/8 = 10 x 6² / 8 = 45 kN·m.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 8 m carries a central point load of 60 kN. The maximum bending moment is:', '["60 kN·m", "120 kN·m", "480 kN·m", "240 kN·m"]', 1, 'Civil Engineering', 'Medium', 'M = WL/4 = 120 kN·m.', NOW(), NOW()),
(@ce1, 'A soil has a void ratio of 0.6. Its porosity is:', '["0.96", "0.3", "0.38", "0.4"]', 2, 'Civil Engineering', 'Hard', 'n = e/(1 + e).', NOW(), NOW()),
(@ce1, 'A cantilever 3 m long carries a point load of 30 kN at its free end. The maximum bending moment is:', '["22.5 kN·m", "45 kN·m", "90 kN·m", "270 kN·m"]', 2, 'Civil Engineering', 'Medium', 'M = WL = 90 kN·m at the fixed end.', NOW(), NOW()),
(@ce1, 'Using d²/162, the weight of 6 m of 16 mm steel bar is about:', '["15.36 kg", "9.48 kg", "18.96 kg", "0.59 kg"]', 1, 'Civil Engineering', 'Medium', '16²/162 = 1.580 kg/m x 6 m.', NOW(), NOW()),
(@ce1, 'A wall is 15 m long, 0.23 m thick and 3.5 m high. Its volume of masonry is:', '["24.16 m³", "18.73 m³", "52.5 m³", "12.08 m³"]', 3, 'Civil Engineering', 'Easy', 'Volume = length x thickness x height.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 6 m carries a UDL of 12 kN/m. Each support reaction is:', '["36 kN", "54 kN", "72 kN", "18 kN"]', 0, 'Civil Engineering', 'Easy', 'R = wL/2 = 36 kN.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 5 m carries a UDL of 10 kN/m. Each support reaction is:', '["25 kN", "12.5 kN", "31.25 kN", "50 kN"]', 0, 'Civil Engineering', 'Easy', 'R = wL/2 = 25 kN.', NOW(), NOW()),
(@ce1, 'An axial load of 400 kN acts on a bar of cross-sectional area 2500 mm². The stress is:', '["160 MPa", "16 MPa", "0.16 MPa", "1,600 MPa"]', 0, 'Civil Engineering', 'Easy', 'σ = P/A = 400000 N / 2500 mm² = 160 MPa.', NOW(), NOW()),
(@ce1, 'A soil has a void ratio of 0.25. Its porosity is:', '["0.75", "0.31", "0.12", "0.2"]', 3, 'Civil Engineering', 'Hard', 'n = e/(1 + e).', NOW(), NOW()),
(@ce1, 'A wall is 10 m long, 0.23 m thick and 3 m high. Its volume of masonry is:', '["13.8 m³", "6.9 m³", "13.23 m³", "30 m³"]', 1, 'Civil Engineering', 'Easy', 'Volume = length x thickness x height.', NOW(), NOW()),
(@ce1, 'A soil has a void ratio of 0.75. Its porosity is:', '["0.43", "0.38", "1.31", "0.25"]', 0, 'Civil Engineering', 'Hard', 'n = e/(1 + e).', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 6 m carries a UDL of 10 kN/m. Each support reaction is:', '["45 kN", "15 kN", "60 kN", "30 kN"]', 3, 'Civil Engineering', 'Easy', 'R = wL/2 = 30 kN.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 12 m carries a UDL of 30 kN/m. The maximum bending moment is:', '["540 kN·m", "180 kN·m", "360 kN·m", "1,080 kN·m"]', 0, 'Civil Engineering', 'Medium', 'M = wL²/8 = 30 x 12² / 8 = 540 kN·m.', NOW(), NOW()),
(@ce1, 'Point A has RL 200 m and point B, 400 m away, has RL 201 m. The gradient from A to B is:', '["400 %", "0.25 %", "0.03 %", "2.5 %"]', 1, 'Civil Engineering', 'Medium', 'Gradient = 1/400 x 100.', NOW(), NOW()),
(@ce1, 'A cantilever 3 m long carries a point load of 10 kN at its free end. The maximum bending moment is:', '["15 kN·m", "90 kN·m", "7.5 kN·m", "30 kN·m"]', 3, 'Civil Engineering', 'Medium', 'M = WL = 30 kN·m at the fixed end.', NOW(), NOW()),
(@ce1, 'A concrete mix contains 160 kg of water and 380 kg of cement per m³. The water-cement ratio is:', '["0.52", "2.38", "0.42", "0.32"]', 2, 'Civil Engineering', 'Easy', 'w/c = 160/380 = 0.42.', NOW(), NOW()),
(@ce1, 'The RL of a benchmark is 250.25 m. Back sight on it is 1.5 m and fore sight on point P is 3.05 m. The RL of P is:', '["248.7 m", "251.8 m", "254.8 m", "251.75 m"]', 0, 'Civil Engineering', 'Medium', 'HI = 250.25 + 1.5; RL = HI - 3.05 = 248.7.', NOW(), NOW()),
(@ce1, 'In PERT, optimistic, most likely and pessimistic times are 6, 9 and 18 days. The expected time is:', '["10 days", "9 days", "12 days", "11 days"]', 0, 'Civil Engineering', 'Medium', 'te = (to + 4tm + tp)/6.', NOW(), NOW()),
(@ce1, 'The moment of inertia of a rectangular beam 300 mm wide and 400 mm deep about its centroidal axis is:', '["1,600 x 10⁶ mm⁴", "8 x 10⁶ mm⁴", "900 x 10⁶ mm⁴", "6,400 x 10⁶ mm⁴"]', 0, 'Civil Engineering', 'Hard', 'I = bd³/12.', NOW(), NOW()),
(@ce1, 'The moment of inertia of a rectangular beam 250 mm wide and 400 mm deep about its centroidal axis is:', '["6.7 x 10⁶ mm⁴", "520.8 x 10⁶ mm⁴", "5,333.3 x 10⁶ mm⁴", "1,333.3 x 10⁶ mm⁴"]', 3, 'Civil Engineering', 'Hard', 'I = bd³/12.', NOW(), NOW()),
(@ce1, 'A concrete mix contains 175 kg of water and 350 kg of cement per m³. The water-cement ratio is:', '["0.6", "2", "0.4", "0.5"]', 3, 'Civil Engineering', 'Easy', 'w/c = 175/350 = 0.5.', NOW(), NOW()),
(@ce1, 'A cantilever 2 m long carries a point load of 25 kN at its free end. The maximum bending moment is:', '["12.5 kN·m", "100 kN·m", "50 kN·m", "25 kN·m"]', 2, 'Civil Engineering', 'Medium', 'M = WL = 50 kN·m at the fixed end.', NOW(), NOW()),
(@ce1, 'Using d²/162, the weight of 50 m of 12 mm steel bar is about:', '["44.44 kg", "3.7 kg", "72 kg", "88.88 kg"]', 0, 'Civil Engineering', 'Medium', '12²/162 = 0.889 kg/m x 50 m.', NOW(), NOW()),
(@ce1, 'In PERT, optimistic, most likely and pessimistic times are 4, 7 and 16 days. The expected time is:', '["7 days", "10 days", "8 days", "9 days"]', 2, 'Civil Engineering', 'Medium', 'te = (to + 4tm + tp)/6.', NOW(), NOW()),
(@ce1, 'An axial load of 400 kN acts on a bar of cross-sectional area 500 mm². The stress is:', '["80 MPa", "0.8 MPa", "8,000 MPa", "800 MPa"]', 3, 'Civil Engineering', 'Easy', 'σ = P/A = 400000 N / 500 mm² = 800 MPa.', NOW(), NOW()),
(@ce1, 'The moment of inertia of a rectangular beam 230 mm wide and 500 mm deep about its centroidal axis is:', '["9.6 x 10⁶ mm⁴", "2,395.8 x 10⁶ mm⁴", "507 x 10⁶ mm⁴", "9,583.3 x 10⁶ mm⁴"]', 1, 'Civil Engineering', 'Hard', 'I = bd³/12.', NOW(), NOW()),
(@ce1, 'A cantilever 3 m long carries a point load of 20 kN at its free end. The maximum bending moment is:', '["60 kN·m", "180 kN·m", "30 kN·m", "15 kN·m"]', 0, 'Civil Engineering', 'Medium', 'M = WL = 60 kN·m at the fixed end.', NOW(), NOW()),
(@ce1, 'Using d²/162, the weight of 50 m of 20 mm steel bar is about:', '["246.92 kg", "200 kg", "123.46 kg", "6.17 kg"]', 2, 'Civil Engineering', 'Medium', '20²/162 = 2.469 kg/m x 50 m.', NOW(), NOW()),
(@ce1, 'A concrete mix contains 160 kg of water and 320 kg of cement per m³. The water-cement ratio is:', '["0.6", "0.5", "0.4", "2"]', 1, 'Civil Engineering', 'Easy', 'w/c = 160/320 = 0.5.', NOW(), NOW()),
(@ce1, 'An axial load of 200 kN acts on a bar of cross-sectional area 1250 mm². The stress is:', '["160 MPa", "16 MPa", "0.16 MPa", "1,600 MPa"]', 0, 'Civil Engineering', 'Easy', 'σ = P/A = 200000 N / 1250 mm² = 160 MPa.', NOW(), NOW()),
(@ce1, 'The moment of inertia of a rectangular beam 200 mm wide and 450 mm deep about its centroidal axis is:', '["6,075 x 10⁶ mm⁴", "300 x 10⁶ mm⁴", "6.8 x 10⁶ mm⁴", "1,518.8 x 10⁶ mm⁴"]', 3, 'Civil Engineering', 'Hard', 'I = bd³/12.', NOW(), NOW()),
(@ce1, 'The moment of inertia of a rectangular beam 300 mm wide and 450 mm deep about its centroidal axis is:', '["2,278.1 x 10⁶ mm⁴", "10.1 x 10⁶ mm⁴", "1,012.5 x 10⁶ mm⁴", "9,112.5 x 10⁶ mm⁴"]', 0, 'Civil Engineering', 'Hard', 'I = bd³/12.', NOW(), NOW()),
(@ce1, 'The moment of inertia of a rectangular beam 200 mm wide and 300 mm deep about its centroidal axis is:', '["3 x 10⁶ mm⁴", "1,800 x 10⁶ mm⁴", "450 x 10⁶ mm⁴", "200 x 10⁶ mm⁴"]', 2, 'Civil Engineering', 'Hard', 'I = bd³/12.', NOW(), NOW()),
(@ce1, 'A wall is 10 m long, 0.23 m thick and 4 m high. Its volume of masonry is:', '["14.23 m³", "40 m³", "9.2 m³", "18.4 m³"]', 2, 'Civil Engineering', 'Easy', 'Volume = length x thickness x height.', NOW(), NOW()),
(@ce1, 'A wall is 15 m long, 0.23 m thick and 3 m high. Its volume of masonry is:', '["20.7 m³", "18.23 m³", "10.35 m³", "45 m³"]', 2, 'Civil Engineering', 'Easy', 'Volume = length x thickness x height.', NOW(), NOW()),
(@ce1, 'A cantilever 4 m long carries a point load of 25 kN at its free end. The maximum bending moment is:', '["400 kN·m", "100 kN·m", "50 kN·m", "25 kN·m"]', 1, 'Civil Engineering', 'Medium', 'M = WL = 100 kN·m at the fixed end.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 5 m carries a central point load of 100 kN. The maximum bending moment is:', '["125 kN·m", "500 kN·m", "250 kN·m", "62.5 kN·m"]', 0, 'Civil Engineering', 'Medium', 'M = WL/4 = 125 kN·m.', NOW(), NOW()),
(@ce1, 'Point A has RL 200 m and point B, 100 m away, has RL 204 m. The gradient from A to B is:', '["4 %", "25 %", "40 %", "0.4 %"]', 0, 'Civil Engineering', 'Medium', 'Gradient = 4/100 x 100.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 10 m carries a UDL of 20 kN/m. The maximum bending moment is:', '["166.67 kN·m", "250 kN·m", "100 kN·m", "500 kN·m"]', 1, 'Civil Engineering', 'Medium', 'M = wL²/8 = 20 x 10² / 8 = 250 kN·m.', NOW(), NOW()),
(@ce1, 'A simply supported beam of span 4 m carries a UDL of 20 kN/m. The maximum bending moment is:', '["80 kN·m", "26.67 kN·m", "160 kN·m", "40 kN·m"]', 3, 'Civil Engineering', 'Medium', 'M = wL²/8 = 20 x 4² / 8 = 40 kN·m.', NOW(), NOW()),
(@ce1, 'Using d²/162, the weight of 12 m of 20 mm steel bar is about:', '["48 kg", "59.26 kg", "29.63 kg", "1.48 kg"]', 2, 'Civil Engineering', 'Medium', '20²/162 = 2.469 kg/m x 12 m.', NOW(), NOW()),
(@ce1, 'A soil has a void ratio of 1.0. Its porosity is:', '["0", "0.6", "0.5", "2"]', 2, 'Civil Engineering', 'Hard', 'n = e/(1 + e).', NOW(), NOW()),
(@ce1, 'A cantilever 2 m long carries a point load of 30 kN at its free end. The maximum bending moment is:', '["60 kN·m", "15 kN·m", "120 kN·m", "30 kN·m"]', 0, 'Civil Engineering', 'Medium', 'M = WL = 60 kN·m at the fixed end.', NOW(), NOW()),
(@ce1, 'A wall is 10 m long, 0.3 m thick and 3 m high. Its volume of masonry is:', '["18 m³", "30 m³", "13.3 m³", "9 m³"]', 3, 'Civil Engineering', 'Easy', 'Volume = length x thickness x height.', NOW(), NOW());
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT t.`job_posting_id`, t.`question`, t.`options`, t.`correct`, t.`subject`, t.`difficulty`, t.`explanation`, t.`created_at`, t.`updated_at` FROM `tmp_new_mcqs` t
WHERE t.`job_posting_id` IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = t.`job_posting_id` AND x.`question` = t.`question`);
DROP TEMPORARY TABLE `tmp_new_mcqs`;

-- Assistant Mechanical Engineer (Railways): new MCQ set(s)
SET @me1 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-mechanical-engineer-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@me1 IS NULL, 'NOT FOUND: Assistant Mechanical Engineer (Railways)', CONCAT('Assistant Mechanical Engineer (Railways): job id ', @me1)) AS status;
SET @has_new := (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @me1 AND `subject` = 'Mechanical Engineering');
SELECT IF(@has_new > 0, 'Mechanical Engineering already present - existing questions will be skipped (safe to re-run)', 'Adding 300 Mechanical Engineering MCQs') AS status;
DROP TEMPORARY TABLE IF EXISTS `tmp_new_mcqs`;
CREATE TEMPORARY TABLE `tmp_new_mcqs` LIKE `mcqs`;
INSERT INTO `tmp_new_mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`) VALUES
(@me1, 'The zeroth law of thermodynamics is the basis of:', '["Energy conservation", "Absolute zero", "Entropy", "Temperature measurement"]', 3, 'Mechanical Engineering', 'Medium', 'Two bodies each in equilibrium with a third are in equilibrium with each other.', NOW(), NOW()),
(@me1, 'The first law of thermodynamics is the law of:', '["Absolute zero", "Entropy increase", "Conservation of energy", "Thermal equilibrium"]', 2, 'Mechanical Engineering', 'Medium', 'Q = ΔU + W.', NOW(), NOW()),
(@me1, 'The second law of thermodynamics states that:', '["Heat cannot flow spontaneously from a colder to a hotter body", "Energy is conserved", "Temperature is measurable", "Entropy of a perfect crystal at 0 K is zero"]', 0, 'Mechanical Engineering', 'Medium', 'It forbids 100% conversion of heat into work in a cycle.', NOW(), NOW()),
(@me1, 'The Kelvin-Planck statement says it is impossible to build a heat engine that:', '["Rejects heat", "Converts all heat from a single reservoir into work in a cycle", "Produces any work", "Uses two reservoirs"]', 1, 'Mechanical Engineering', 'Medium', 'A PMM2 is impossible.', NOW(), NOW()),
(@me1, 'The Clausius statement says it is impossible to:', '["Store energy", "Transfer heat from cold to hot without external work", "Compress gases", "Convert work into heat"]', 1, 'Mechanical Engineering', 'Medium', 'Refrigerators need work input.', NOW(), NOW()),
(@me1, 'Entropy of an isolated system:', '["Remains constant in all processes", "Always decreases", "Never decreases", "Is always zero"]', 2, 'Mechanical Engineering', 'Medium', 'It increases in irreversible processes.', NOW(), NOW()),
(@me1, 'A perpetual motion machine of the first kind violates the:', '["Zeroth law", "Third law", "Second law", "First law of thermodynamics"]', 3, 'Mechanical Engineering', 'Medium', 'It would create energy from nothing.', NOW(), NOW()),
(@me1, 'The efficiency of a Carnot engine depends on:', '["Working substance", "Fuel type", "Engine size", "Temperatures of the source and sink only"]', 3, 'Mechanical Engineering', 'Medium', 'η = 1 - T₂/T₁.', NOW(), NOW()),
(@me1, 'A process in which no heat is transferred is called:', '["Isochoric", "Isobaric", "Adiabatic", "Isothermal"]', 2, 'Mechanical Engineering', 'Medium', 'For gases, PV^γ = constant in reversible adiabatic processes.', NOW(), NOW()),
(@me1, 'A process at constant temperature is called:', '["Isothermal", "Isentropic", "Isochoric", "Adiabatic"]', 0, 'Mechanical Engineering', 'Medium', 'PV = constant for an ideal gas.', NOW(), NOW()),
(@me1, 'A process at constant volume is called:', '["Adiabatic", "Isochoric (isometric)", "Isothermal", "Isobaric"]', 1, 'Mechanical Engineering', 'Medium', 'No boundary work is done.', NOW(), NOW()),
(@me1, 'A process at constant pressure is called:', '["Polytropic", "Isothermal", "Isochoric", "Isobaric"]', 3, 'Mechanical Engineering', 'Medium', 'Heat added equals change in enthalpy.', NOW(), NOW()),
(@me1, 'A reversible adiabatic process is also called:', '["Isentropic", "Isobaric", "Isothermal", "Throttling"]', 0, 'Mechanical Engineering', 'Medium', 'Entropy remains constant.', NOW(), NOW()),
(@me1, 'Throttling is a process in which:', '["Temperature remains constant always", "Work is done", "Pressure increases", "Enthalpy remains constant"]', 3, 'Mechanical Engineering', 'Medium', 'It occurs through valves and porous plugs.', NOW(), NOW()),
(@me1, 'The ratio of specific heats (γ = Cp/Cv) for air is about:', '["2.0", "1.0", "1.4", "1.67"]', 2, 'Mechanical Engineering', 'Medium', 'For monatomic gases it is 1.67.', NOW(), NOW()),
(@me1, 'The characteristic gas constant of air is about:', '["8,314 J/kg·K", "287 J/kg·K", "4,180 J/kg·K", "1,005 J/kg·K"]', 1, 'Mechanical Engineering', 'Medium', 'R = universal constant ÷ molar mass.', NOW(), NOW()),
(@me1, 'The universal gas constant is:', '["8.314 kJ/kmol·K", "287 J/kg·K", "1.4", "9.81 m/s²"]', 0, 'Mechanical Engineering', 'Medium', 'It is the same for all gases.', NOW(), NOW()),
(@me1, 'The Otto cycle is the ideal cycle for:', '["Spark ignition (petrol) engines", "Gas turbines", "Diesel engines", "Steam plants"]', 0, 'Mechanical Engineering', 'Medium', 'Heat is added at constant volume.', NOW(), NOW()),
(@me1, 'The Diesel cycle adds heat at:', '["Constant pressure", "Constant volume", "Constant entropy", "Constant temperature"]', 0, 'Mechanical Engineering', 'Medium', 'It is the ideal cycle for CI engines.', NOW(), NOW()),
(@me1, 'The Brayton cycle is the ideal cycle for:', '["Petrol engines", "Gas turbines", "Steam power plants", "Refrigerators"]', 1, 'Mechanical Engineering', 'Medium', 'Heat is added at constant pressure.', NOW(), NOW()),
(@me1, 'The Rankine cycle is the ideal cycle for:', '["Petrol engines", "Steam power plants", "Gas turbines", "Diesel engines"]', 1, 'Mechanical Engineering', 'Medium', 'It includes a pump, boiler, turbine and condenser.', NOW(), NOW()),
(@me1, 'The efficiency of an Otto cycle increases with:', '["Decreasing compression ratio", "Higher exhaust temperature", "Compression ratio", "Lower γ"]', 2, 'Mechanical Engineering', 'Medium', 'η = 1 - 1/r^(γ-1).', NOW(), NOW()),
(@me1, 'For the same compression ratio, the more efficient cycle is the:', '["Otto cycle", "Both equal", "Diesel cycle", "Neither"]', 0, 'Mechanical Engineering', 'Medium', 'But diesel engines operate at higher compression ratios.', NOW(), NOW()),
(@me1, 'Compression ratio of diesel engines is typically:', '["6–10", "30–40", "2–4", "14–22"]', 3, 'Mechanical Engineering', 'Medium', 'Petrol engines use about 8–12.', NOW(), NOW()),
(@me1, 'In a four-stroke engine, the crankshaft makes how many revolutions per power stroke?', '["One", "Half", "Four", "Two"]', 3, 'Mechanical Engineering', 'Medium', 'In a two-stroke engine, one revolution per power stroke.', NOW(), NOW()),
(@me1, 'In a four-stroke engine, the sequence of strokes is:', '["Compression, suction, exhaust, power", "Exhaust, power, compression, suction", "Suction, compression, power, exhaust", "Power, suction, compression, exhaust"]', 2, 'Mechanical Engineering', 'Medium', 'Each stroke is half a revolution.', NOW(), NOW()),
(@me1, 'Spark plugs are used in:', '["Steam engines", "Gas turbines only", "Petrol (SI) engines", "Diesel engines"]', 2, 'Mechanical Engineering', 'Medium', 'Diesel engines use compression ignition.', NOW(), NOW()),
(@me1, 'In diesel engines, fuel is ignited by:', '["A glow plug at all times", "Heat of highly compressed air", "Electric arc", "A spark plug"]', 1, 'Mechanical Engineering', 'Medium', 'Glow plugs help cold starting.', NOW(), NOW()),
(@me1, 'Knocking in petrol engines is reduced by using fuel with a higher:', '["Octane number", "Cetane number", "Viscosity", "Density"]', 0, 'Mechanical Engineering', 'Medium', 'Octane rating measures resistance to knock.', NOW(), NOW()),
(@me1, 'The ignition quality of diesel fuel is measured by its:', '["Cetane number", "Octane number", "Flash point only", "Pour point"]', 0, 'Mechanical Engineering', 'Medium', 'Higher cetane means shorter ignition delay.', NOW(), NOW()),
(@me1, 'A carburettor is used in:', '["Petrol engines (older types) to mix air and fuel", "Diesel engines", "Gas turbines", "Steam boilers"]', 0, 'Mechanical Engineering', 'Medium', 'Modern engines use fuel injection.', NOW(), NOW()),
(@me1, 'A turbocharger is driven by:', '["Exhaust gases", "Hydraulic pump", "Electric motor only", "The crankshaft directly via belts"]', 0, 'Mechanical Engineering', 'Medium', 'A supercharger is mechanically driven.', NOW(), NOW()),
(@me1, 'The function of a flywheel is to:', '["Control mean speed", "Cool the engine", "Reduce speed fluctuations within a cycle", "Lubricate parts"]', 2, 'Mechanical Engineering', 'Medium', 'A governor controls mean speed.', NOW(), NOW()),
(@me1, 'A governor in an engine:', '["Reduces friction", "Cools the engine", "Regulates mean speed with changes in load", "Stores energy"]', 2, 'Mechanical Engineering', 'Medium', 'Watt and Porter are types of governors.', NOW(), NOW()),
(@me1, 'The firing order of a typical four-cylinder inline engine is:', '["1-4-2-3", "1-2-3-4", "4-3-2-1", "1-3-4-2"]', 3, 'Mechanical Engineering', 'Medium', 'It balances crankshaft loads.', NOW(), NOW()),
(@me1, 'Brake power of an engine is measured with a:', '["Anemometer", "Hygrometer", "Dynamometer", "Manometer"]', 2, 'Mechanical Engineering', 'Medium', 'Indicated power is from cylinder pressure.', NOW(), NOW()),
(@me1, 'Mechanical efficiency of an engine is:', '["Indicated power ÷ brake power", "Fuel energy ÷ brake power", "Brake power ÷ indicated power", "Brake power ÷ fuel energy"]', 2, 'Mechanical Engineering', 'Medium', 'The difference is friction power.', NOW(), NOW()),
(@me1, 'Specific fuel consumption is the:', '["Fuel density", "Fuel tank size", "Fuel used per unit power per hour", "Fuel price"]', 2, 'Mechanical Engineering', 'Medium', 'Lower SFC means better efficiency.', NOW(), NOW()),
(@me1, 'The main locomotive type used by Pakistan Railways today is the:', '["Gas turbine locomotive", "Electric locomotive on all routes", "Steam locomotive", "Diesel-electric locomotive"]', 3, 'Mechanical Engineering', 'Medium', 'Lahore–Khanewal electrification was abandoned.', NOW(), NOW()),
(@me1, 'In a diesel-electric locomotive, the diesel engine drives a:', '["Generator (alternator) that powers traction motors", "Steam boiler", "Hydraulic pump only", "Direct mechanical gearbox to wheels"]', 0, 'Mechanical Engineering', 'Medium', 'Traction motors drive the axles.', NOW(), NOW()),
(@me1, 'Dynamic braking in diesel-electric locomotives uses:', '["Hand brakes", "Traction motors as generators, dissipating energy in resistors", "Air brakes only", "Sand"]', 1, 'Mechanical Engineering', 'Medium', 'It reduces wear on brake shoes.', NOW(), NOW()),
(@me1, 'Most railway trains use air brakes in which brakes apply when:', '["Pressure is increased", "The driver pulls a cable", "Electricity is cut", "Brake pipe pressure is reduced"]', 3, 'Mechanical Engineering', 'Medium', 'Loss of pressure applies brakes, making them fail-safe.', NOW(), NOW()),
(@me1, 'Pakistan Railways locomotive manufacturing and rebuilding is done at:', '["Karachi Shipyard", "Taxila Heavy Mechanical Complex only", "Wah Cantt", "Pakistan Locomotive Factory, Risalpur"]', 3, 'Mechanical Engineering', 'Medium', 'It was established in the early 1990s.', NOW(), NOW()),
(@me1, 'Carriage Factory of Pakistan Railways is at:', '["Quetta", "Lahore", "Islamabad", "Multan"]', 2, 'Mechanical Engineering', 'Medium', 'It builds passenger coaches.', NOW(), NOW()),
(@me1, 'Mughalpura Workshops of Pakistan Railways are located in:', '["Lahore", "Rawalpindi", "Sukkur", "Karachi"]', 0, 'Mechanical Engineering', 'Medium', 'They are among the oldest railway workshops in the region.', NOW(), NOW()),
(@me1, 'Bogies (trucks) on railway vehicles provide:', '["Only braking", "Support, guidance and suspension for the car body", "Ventilation", "Electrical power"]', 1, 'Mechanical Engineering', 'Medium', 'Each bogie has two or more axles.', NOW(), NOW()),
(@me1, 'A wheel-set consists of:', '["One wheel and a bearing", "Two wheels rigidly fixed to an axle", "Wheels with separate axles", "Four wheels on a frame"]', 1, 'Mechanical Engineering', 'Medium', 'Both wheels rotate together.', NOW(), NOW()),
(@me1, 'Wheel flange is provided on railway wheels to:', '["Reduce noise only", "Increase speed", "Guide the wheel and prevent derailment", "Carry the load"]', 2, 'Mechanical Engineering', 'Medium', 'The flange is on the inside.', NOW(), NOW()),
(@me1, 'Heat transfer by conduction follows:', '["Newton''s law of cooling", "Fourier''s law", "Kirchhoff''s law", "Stefan-Boltzmann law"]', 1, 'Mechanical Engineering', 'Medium', 'q = -kA dT/dx.', NOW(), NOW()),
(@me1, 'Heat transfer by convection is described by:', '["Newton''s law of cooling", "Fourier''s law", "Wien''s law", "Stefan-Boltzmann law"]', 0, 'Mechanical Engineering', 'Medium', 'q = hAΔT.', NOW(), NOW()),
(@me1, 'Heat radiated by a black body is proportional to:', '["Temperature", "The fourth power of absolute temperature", "Square root of temperature", "Square of temperature"]', 1, 'Mechanical Engineering', 'Medium', 'Stefan-Boltzmann law.', NOW(), NOW()),
(@me1, 'The thermal conductivity of metals is high mainly due to:', '["Low density", "Large molecules", "Air gaps", "Free electrons"]', 3, 'Mechanical Engineering', 'Medium', 'Silver and copper are excellent conductors.', NOW(), NOW()),
(@me1, 'An ideal insulator should have:', '["High emissivity", "High thermal conductivity", "Low thermal conductivity", "High density"]', 2, 'Mechanical Engineering', 'Medium', 'Glass wool and polyurethane are examples.', NOW(), NOW()),
(@me1, 'In a counterflow heat exchanger, the two fluids flow:', '["At right angles", "In opposite directions", "In the same direction", "Not at all"]', 1, 'Mechanical Engineering', 'Medium', 'Counterflow is more effective than parallel flow.', NOW(), NOW()),
(@me1, 'LMTD in heat exchangers stands for:', '["Log mean temperature difference", "Latent mean temperature", "Linear mean thermal diffusivity", "Lowest mean temperature drop"]', 0, 'Mechanical Engineering', 'Medium', 'It is used to size heat exchangers.', NOW(), NOW()),
(@me1, 'The Nusselt number represents:', '["Ratio of convective to conductive heat transfer", "Ratio of inertia to viscous forces", "Ratio of momentum to thermal diffusivity", "Ratio of gravity to inertia"]', 0, 'Mechanical Engineering', 'Medium', 'Prandtl number relates momentum and thermal diffusivity.', NOW(), NOW()),
(@me1, 'The refrigerant commonly used in domestic refrigerators today is:', '["R-12 only", "R-134a or R-600a (isobutane)", "Ammonia only", "Water"]', 1, 'Mechanical Engineering', 'Medium', 'R-12 (a CFC) was phased out to protect the ozone layer.', NOW(), NOW()),
(@me1, 'The vapour compression refrigeration cycle consists of:', '["Compressor and turbine only", "Fan and heater", "Boiler, turbine, condenser and pump", "Compressor, condenser, expansion valve and evaporator"]', 3, 'Mechanical Engineering', 'Medium', 'Heat is absorbed in the evaporator.', NOW(), NOW()),
(@me1, 'In a refrigerator, heat is absorbed from the cold space in the:', '["Compressor", "Condenser", "Evaporator", "Expansion valve"]', 2, 'Mechanical Engineering', 'Medium', 'The condenser rejects heat outside.', NOW(), NOW()),
(@me1, 'One ton of refrigeration is equal to about:', '["10 kW", "3.5 kW (12,000 BTU/h)", "1 hp", "1 kW"]', 1, 'Mechanical Engineering', 'Medium', 'It is based on melting one ton of ice in 24 hours.', NOW(), NOW()),
(@me1, 'Relative humidity is the ratio of:', '["Dry bulb to wet bulb temperature", "Actual vapour pressure to saturation vapour pressure at the same temperature", "Pressure to temperature", "Mass of water to mass of air"]', 1, 'Mechanical Engineering', 'Medium', 'It is expressed as a percentage.', NOW(), NOW()),
(@me1, 'When dry-bulb and wet-bulb temperatures are equal, relative humidity is:', '["50%", "0%", "100%", "Unknown"]', 2, 'Mechanical Engineering', 'Medium', 'Air is saturated.', NOW(), NOW()),
(@me1, 'The psychrometric chart is used in:', '["Electrical design", "Structural design", "Surveying", "Air conditioning design"]', 3, 'Mechanical Engineering', 'Medium', 'It shows properties of moist air.', NOW(), NOW()),
(@me1, 'Evaporative (desert) coolers work best in:', '["Humid coastal climates", "Hot, dry climates", "Cold climates", "Rainy seasons"]', 1, 'Mechanical Engineering', 'Medium', 'Evaporation cools the air.', NOW(), NOW()),
(@me1, 'Viscosity of liquids generally:', '["Decreases with increasing temperature", "Becomes zero at boiling", "Increases with temperature", "Is constant"]', 0, 'Mechanical Engineering', 'Medium', 'Gas viscosity increases with temperature.', NOW(), NOW()),
(@me1, 'A Newtonian fluid has:', '["Shear stress proportional to rate of shear strain", "Infinite viscosity", "No viscosity", "Constant shear stress"]', 0, 'Mechanical Engineering', 'Medium', 'Water and air are Newtonian.', NOW(), NOW()),
(@me1, 'The unit of dynamic viscosity in SI is:', '["Pa·s", "N/m", "m²/s", "kg/m³"]', 0, 'Mechanical Engineering', 'Medium', 'Kinematic viscosity is in m²/s.', NOW(), NOW()),
(@me1, 'Kinematic viscosity equals:', '["Density ÷ viscosity", "Dynamic viscosity ÷ density", "Viscosity x density", "Pressure ÷ density"]', 1, 'Mechanical Engineering', 'Medium', 'Unit: m²/s or stokes.', NOW(), NOW()),
(@me1, 'Cavitation in pumps is caused by:', '["Low temperature", "Excess lubrication", "Local pressure falling below vapour pressure", "High pressure"]', 2, 'Mechanical Engineering', 'Medium', 'Collapsing vapour bubbles damage impellers.', NOW(), NOW()),
(@me1, 'NPSH stands for:', '["Nominal Pump Speed Head", "Normal Pressure Supply Head", "Net Positive Suction Head", "Net Power Shaft Horsepower"]', 2, 'Mechanical Engineering', 'Medium', 'Available NPSH must exceed required NPSH.', NOW(), NOW()),
(@me1, 'Centrifugal pumps must be primed because:', '["They cannot lift water when filled with air", "Priming increases speed", "They are self-priming", "Priming reduces noise"]', 0, 'Mechanical Engineering', 'Medium', 'Air has too low density to create suction.', NOW(), NOW()),
(@me1, 'A reciprocating pump is best suited for:', '["Air only", "High head and low discharge", "Slurry only", "Low head and high discharge"]', 1, 'Mechanical Engineering', 'Medium', 'Centrifugal pumps suit higher discharge.', NOW(), NOW()),
(@me1, 'The Pelton wheel is an:', '["Impulse turbine for high heads", "Axial flow pump", "Reaction turbine for low heads", "Gas turbine"]', 0, 'Mechanical Engineering', 'Medium', 'It uses jets striking buckets.', NOW(), NOW()),
(@me1, 'The Kaplan turbine is suited for:', '["High head", "Steam only", "Medium head and low discharge", "Low head and high discharge"]', 3, 'Mechanical Engineering', 'Medium', 'It is an axial flow reaction turbine.', NOW(), NOW()),
(@me1, 'The Francis turbine is a:', '["Axial pump", "Mixed flow reaction turbine for medium heads", "Pure impulse turbine", "Steam turbine"]', 1, 'Mechanical Engineering', 'Medium', 'Tarbela and Mangla use Francis turbines.', NOW(), NOW()),
(@me1, 'Specific speed of a turbine helps in:', '["Finding efficiency", "Measuring power", "Selecting the type of turbine", "Calculating head"]', 2, 'Mechanical Engineering', 'Medium', 'Low specific speed suits Pelton; high suits Kaplan.', NOW(), NOW()),
(@me1, 'Stress is defined as:', '["Force per unit area", "Force x distance", "Change in length per unit length", "Mass per unit volume"]', 0, 'Mechanical Engineering', 'Medium', 'Unit: Pa or N/mm².', NOW(), NOW()),
(@me1, 'Strain is:', '["Change in dimension ÷ original dimension", "Stress x area", "Load x length", "Force ÷ area"]', 0, 'Mechanical Engineering', 'Medium', 'It is dimensionless.', NOW(), NOW()),
(@me1, 'Young''s modulus is the ratio of:', '["Volumetric stress to volumetric strain", "Normal stress to normal strain", "Load to extension", "Shear stress to shear strain"]', 1, 'Mechanical Engineering', 'Medium', 'For steel it is about 200 GPa.', NOW(), NOW()),
(@me1, 'Modulus of rigidity (G) relates:', '["Normal stress to strain", "Load to deflection", "Bulk stress to volume strain", "Shear stress to shear strain"]', 3, 'Mechanical Engineering', 'Medium', 'E = 2G(1 + μ).', NOW(), NOW()),
(@me1, 'Bulk modulus relates:', '["Shear stress to strain", "Normal stress to strain", "Volumetric stress to volumetric strain", "Torque to twist"]', 2, 'Mechanical Engineering', 'Medium', 'It measures resistance to compression.', NOW(), NOW()),
(@me1, 'The relation between E, G and Poisson''s ratio μ is:', '["E = 3G", "E = G(1 - μ)", "E = 2G(1 + μ)", "G = 2E(1 + μ)"]', 2, 'Mechanical Engineering', 'Medium', 'E = 3K(1 - 2μ) relates E and K.', NOW(), NOW()),
(@me1, 'Ductile materials usually fail under tension by:', '["Crushing", "Necking and cup-and-cone fracture", "Shattering", "Sudden brittle fracture"]', 1, 'Mechanical Engineering', 'Medium', 'Mild steel is ductile.', NOW(), NOW()),
(@me1, 'Brittle materials such as cast iron are:', '["Highly ductile", "Strong in tension", "Elastic only", "Strong in compression but weak in tension"]', 3, 'Mechanical Engineering', 'Medium', 'They fail with little deformation.', NOW(), NOW()),
(@me1, 'The torsion formula is:', '["F = kx", "T/J = τ/r = Gθ/L", "M/I = σ/y", "P = 2πNT/60 only"]', 1, 'Mechanical Engineering', 'Medium', 'J is the polar moment of inertia.', NOW(), NOW()),
(@me1, 'The polar moment of inertia of a solid shaft of diameter d is:', '["πd²/4", "πd³/16", "πd⁴/32", "πd⁴/64"]', 2, 'Mechanical Engineering', 'Medium', 'For bending, I = πd⁴/64.', NOW(), NOW()),
(@me1, 'For the same weight, a hollow shaft compared to a solid shaft is:', '["Heavier", "Equal", "Stronger and stiffer in torsion", "Weaker"]', 2, 'Mechanical Engineering', 'Medium', 'Material near the centre carries little stress.', NOW(), NOW()),
(@me1, 'Fatigue failure occurs under:', '["Constant temperature", "A single static load", "Repeated or fluctuating loads", "No load"]', 2, 'Mechanical Engineering', 'Medium', 'The endurance limit is the stress below which no fatigue failure occurs (for steel).', NOW(), NOW()),
(@me1, 'Creep is:', '["Elastic recovery", "Instant fracture", "Corrosion", "Slow permanent deformation under constant load at high temperature"]', 3, 'Mechanical Engineering', 'Medium', 'It is important in turbine blades and boilers.', NOW(), NOW()),
(@me1, 'Hardness of a material can be measured by:', '["Slump test", "Charpy test", "Brinell, Rockwell and Vickers tests", "Tensile test only"]', 2, 'Mechanical Engineering', 'Medium', 'Charpy and Izod measure impact toughness.', NOW(), NOW()),
(@me1, 'The Charpy test measures:', '["Fatigue strength", "Creep", "Hardness", "Impact toughness"]', 3, 'Mechanical Engineering', 'Medium', 'A notched specimen is struck by a pendulum.', NOW(), NOW()),
(@me1, 'Steel is an alloy of iron with carbon up to about:', '["0.01% only", "25%", "2%", "10%"]', 2, 'Mechanical Engineering', 'Medium', 'Cast iron has 2–4% carbon.', NOW(), NOW()),
(@me1, 'Mild steel contains carbon of about:', '["3–4%", "1.5–2%", "5–6%", "0.05–0.25%"]', 3, 'Mechanical Engineering', 'Medium', 'It is ductile and weldable.', NOW(), NOW()),
(@me1, 'Stainless steel contains a minimum of about:', '["10.5% chromium", "1% nickel", "50% manganese", "5% carbon"]', 0, 'Mechanical Engineering', 'Medium', 'Chromium forms a protective oxide film.', NOW(), NOW()),
(@me1, 'Annealing of steel is done to:', '["Coat it", "Make it very hard", "Soften it and relieve internal stresses", "Increase brittleness"]', 2, 'Mechanical Engineering', 'Medium', 'It involves slow cooling in the furnace.', NOW(), NOW()),
(@me1, 'Quenching of steel (rapid cooling in water or oil) produces:', '["Pearlite", "Martensite, which is very hard", "Austenite at room temperature", "Ferrite"]', 1, 'Mechanical Engineering', 'Medium', 'Tempering then reduces brittleness.', NOW(), NOW()),
(@me1, 'Tempering is done after hardening to:', '["Soften completely", "Remove carbon", "Reduce brittleness and improve toughness", "Increase hardness further"]', 2, 'Mechanical Engineering', 'Medium', 'Steel is reheated below the critical temperature.', NOW(), NOW()),
(@me1, 'Case hardening produces:', '["A hard outer surface with a tough core", "A soft surface", "A brittle core", "Uniform hardness"]', 0, 'Mechanical Engineering', 'Medium', 'Carburising and nitriding are methods.', NOW(), NOW()),
(@me1, 'Normalising differs from annealing in that cooling is done in:', '["Still air", "The furnace", "Oil", "Water"]', 0, 'Mechanical Engineering', 'Medium', 'It gives finer grain structure.', NOW(), NOW()),
(@me1, 'Brass is an alloy of:', '["Aluminium and copper", "Iron and carbon", "Copper and tin", "Copper and zinc"]', 3, 'Mechanical Engineering', 'Medium', 'Bronze is copper and tin.', NOW(), NOW()),
(@me1, 'Bronze is an alloy of:', '["Lead and tin", "Iron and nickel", "Copper and tin", "Copper and zinc"]', 2, 'Mechanical Engineering', 'Medium', 'It is used in bearings and bushes.', NOW(), NOW()),
(@me1, 'Babbitt metal (white metal) is used for:', '["Cutting tools", "Bearings", "Springs", "Gears"]', 1, 'Mechanical Engineering', 'Medium', 'It is a tin- or lead-based alloy.', NOW(), NOW()),
(@me1, 'Duralumin is an alloy of:', '["Lead and tin", "Copper and zinc", "Aluminium with copper, magnesium and manganese", "Iron and chromium"]', 2, 'Mechanical Engineering', 'Medium', 'It is used in aircraft.', NOW(), NOW()),
(@me1, 'High-speed steel (HSS) cutting tools contain mainly:', '["Copper and zinc", "Tungsten, chromium and vanadium", "Lead", "Aluminium"]', 1, 'Mechanical Engineering', 'Medium', '18-4-1 is a common HSS composition.', NOW(), NOW()),
(@me1, 'Welding in which no filler metal is used and pieces are joined by pressure and heat is:', '["Gas welding", "Brazing", "Arc welding", "Resistance welding (e.g. spot welding)"]', 3, 'Mechanical Engineering', 'Medium', 'It is common in sheet metal.', NOW(), NOW()),
(@me1, 'In arc welding, the flux coating on electrodes:', '["Increases current", "Adds colour", "Shields the weld from atmospheric contamination", "Cools the weld"]', 2, 'Mechanical Engineering', 'Medium', 'It forms slag and gas shield.', NOW(), NOW()),
(@me1, 'TIG welding uses:', '["A non-consumable tungsten electrode with inert gas", "No shielding", "A consumable wire", "Oxy-acetylene flame"]', 0, 'Mechanical Engineering', 'Medium', 'It gives high-quality welds.', NOW(), NOW()),
(@me1, 'MIG welding uses:', '["Pressure only", "A continuously fed consumable wire with shielding gas", "A gas flame", "A tungsten electrode"]', 1, 'Mechanical Engineering', 'Medium', 'It is fast and widely used.', NOW(), NOW()),
(@me1, 'The temperature of an oxy-acetylene flame is about:', '["1,000 °C", "500 °C", "3,200 °C", "6,000 °C"]', 2, 'Mechanical Engineering', 'Medium', 'It is the hottest common gas flame.', NOW(), NOW()),
(@me1, 'Brazing differs from soldering because brazing uses filler metal melting above:', '["1,500 °C", "50 °C", "450 °C", "100 °C"]', 2, 'Mechanical Engineering', 'Medium', 'Soldering uses fillers below 450 °C.', NOW(), NOW()),
(@me1, 'Casting is a process in which:', '["Metal is cut", "Metal is welded", "Molten metal is poured into a mould", "Metal is hammered"]', 2, 'Mechanical Engineering', 'Medium', 'Sand casting is the most common.', NOW(), NOW()),
(@me1, 'Forging is a process of:', '["Joining metal", "Cutting metal", "Pouring molten metal", "Shaping metal by compressive forces, usually when hot"]', 3, 'Mechanical Engineering', 'Medium', 'It improves grain flow and strength.', NOW(), NOW()),
(@me1, 'Extrusion is a process in which metal is:', '["Hammered", "Poured into moulds", "Rolled into sheets only", "Forced through a die to form a long product"]', 3, 'Mechanical Engineering', 'Medium', 'Aluminium sections are extruded.', NOW(), NOW()),
(@me1, 'A lathe is mainly used for:', '["Welding", "Drilling holes only", "Turning cylindrical workpieces", "Grinding flat surfaces"]', 2, 'Mechanical Engineering', 'Medium', 'The workpiece rotates against a stationary tool.', NOW(), NOW()),
(@me1, 'A milling machine uses:', '["A grinding wheel only", "A single-point stationary tool", "A saw blade only", "A rotating multi-point cutter"]', 3, 'Mechanical Engineering', 'Medium', 'Workpiece is fed against the cutter.', NOW(), NOW()),
(@me1, 'A shaper produces:', '["Threads only", "Flat surfaces with a reciprocating single-point tool", "Cylindrical surfaces", "Holes"]', 1, 'Mechanical Engineering', 'Medium', 'The tool cuts on the forward stroke.', NOW(), NOW()),
(@me1, 'Grinding is used mainly for:', '["Casting", "Rough cutting only", "Welding", "Fine finishing and accuracy"]', 3, 'Mechanical Engineering', 'Medium', 'Abrasive wheels remove small amounts of material.', NOW(), NOW()),
(@me1, 'CNC stands for:', '["Cutting and Nesting Control", "Computer Network Connection", "Computer Numerical Control", "Central Network Computer"]', 2, 'Mechanical Engineering', 'Medium', 'CNC machines follow programmed instructions.', NOW(), NOW()),
(@me1, 'G-code is used to:', '["Control traffic lights", "Program CNC machines", "Write web pages", "Design buildings"]', 1, 'Mechanical Engineering', 'Medium', 'It specifies tool movements.', NOW(), NOW()),
(@me1, 'Tolerance in manufacturing is:', '["The surface finish", "The permissible variation in a dimension", "The hardness", "The nominal size"]', 1, 'Mechanical Engineering', 'Medium', 'It allows for practical manufacturing accuracy.', NOW(), NOW()),
(@me1, 'A clearance fit means:', '["The shaft is always larger than the hole", "The shaft is always smaller than the hole", "They may overlap", "They are welded"]', 1, 'Mechanical Engineering', 'Medium', 'Interference fits have the shaft larger than the hole.', NOW(), NOW()),
(@me1, 'An interference (press) fit means:', '["The shaft is larger than the hole", "There is free play", "It is a sliding fit", "The shaft is smaller than the hole"]', 0, 'Mechanical Engineering', 'Medium', 'Parts are pressed or shrunk together.', NOW(), NOW()),
(@me1, 'A vernier calliper typically measures to an accuracy of:', '["0.5 mm", "0.02 mm", "0.001 mm", "1 mm"]', 1, 'Mechanical Engineering', 'Medium', 'Micrometers measure to 0.01 mm.', NOW(), NOW()),
(@me1, 'A dial indicator is used to measure:', '["Weight", "Small linear displacements and run-out", "Temperature", "Voltage"]', 1, 'Mechanical Engineering', 'Medium', 'It is used for alignment checks.', NOW(), NOW()),
(@me1, 'Gears that transmit motion between parallel shafts are:', '["Spur gears", "Worm gears", "Bevel gears", "Spiral gears only"]', 0, 'Mechanical Engineering', 'Medium', 'Helical gears are also used for parallel shafts.', NOW(), NOW()),
(@me1, 'Bevel gears transmit motion between:', '["Shafts in the same line", "Parallel shafts", "Intersecting shafts", "Non-intersecting non-parallel shafts only"]', 2, 'Mechanical Engineering', 'Medium', 'They are often at 90°.', NOW(), NOW()),
(@me1, 'A worm and worm wheel is used for:', '["Parallel shafts", "Large speed reduction between non-intersecting perpendicular shafts", "Small speed changes", "Increasing speed greatly"]', 1, 'Mechanical Engineering', 'Medium', 'It can be self-locking.', NOW(), NOW()),
(@me1, 'The law of gearing requires that the common normal at the point of contact passes through the:', '["Centre of the gear", "Addendum", "Pitch point", "Base circle"]', 2, 'Mechanical Engineering', 'Medium', 'This ensures a constant velocity ratio.', NOW(), NOW()),
(@me1, 'Involute gear teeth are preferred because:', '["They are quieter always", "They need no lubrication", "Centre distance variation does not affect velocity ratio", "They are cheaper only"]', 2, 'Mechanical Engineering', 'Medium', 'Involute profiles are standard.', NOW(), NOW()),
(@me1, 'The module of a gear is:', '["Addendum x 2", "Number of teeth ÷ diameter", "Circular pitch x π", "Pitch circle diameter ÷ number of teeth"]', 3, 'Mechanical Engineering', 'Medium', 'It is used in metric gear sizing.', NOW(), NOW()),
(@me1, 'A belt drive with crossed belt causes the driven pulley to rotate:', '["In the same direction", "Faster always", "Not at all", "In the opposite direction"]', 3, 'Mechanical Engineering', 'Medium', 'An open belt gives the same direction.', NOW(), NOW()),
(@me1, 'Slip in belt drives causes:', '["Loss of speed of the driven pulley", "Less wear", "Increase in speed", "More power"]', 0, 'Mechanical Engineering', 'Medium', 'V-belts slip less than flat belts.', NOW(), NOW()),
(@me1, 'Chain drives are used where:', '["Silent operation is essential", "Shafts are very far apart only", "A positive drive without slip is needed", "Very high speeds are needed"]', 2, 'Mechanical Engineering', 'Medium', 'Bicycles use chain drives.', NOW(), NOW()),
(@me1, 'A clutch is used to:', '["Brake the vehicle", "Reduce weight", "Engage and disengage power transmission", "Increase speed"]', 2, 'Mechanical Engineering', 'Medium', 'Friction clutches are common in vehicles.', NOW(), NOW()),
(@me1, 'A universal joint (Hooke''s joint) connects:', '["Parallel shafts", "Gears", "Pulleys", "Two shafts at an angle"]', 3, 'Mechanical Engineering', 'Medium', 'It is used in vehicle propeller shafts.', NOW(), NOW()),
(@me1, 'A differential in a vehicle allows:', '["Gear changes", "Drive wheels to turn at different speeds on curves", "All wheels to stop", "The engine to cool"]', 1, 'Mechanical Engineering', 'Medium', 'Outer wheel travels further on a turn.', NOW(), NOW()),
(@me1, 'Ball bearings are an example of:', '["Rolling contact bearings", "Journal bearings only", "Sliding contact bearings", "Thrust collars"]', 0, 'Mechanical Engineering', 'Medium', 'They have low starting friction.', NOW(), NOW()),
(@me1, 'Journal bearings support:', '["Axial loads only", "Electrical loads", "Radial loads on rotating shafts", "No loads"]', 2, 'Mechanical Engineering', 'Medium', 'They work with a lubricant film.', NOW(), NOW()),
(@me1, 'Thrust bearings are designed to carry:', '["Bending", "Radial loads only", "Torsion", "Axial loads"]', 3, 'Mechanical Engineering', 'Medium', 'Tapered roller bearings carry both.', NOW(), NOW()),
(@me1, 'The main function of lubrication is to:', '["Reduce friction and wear", "Increase temperature", "Add weight", "Increase friction"]', 0, 'Mechanical Engineering', 'Medium', 'It also cools and prevents corrosion.', NOW(), NOW()),
(@me1, 'Viscosity index of a lubricant indicates:', '["Its colour", "How much its viscosity changes with temperature", "Its density", "Its price"]', 1, 'Mechanical Engineering', 'Medium', 'A high VI means less change with temperature.', NOW(), NOW()),
(@me1, 'SAE 20W-50 indicates an oil that:', '["Is multi-grade, with winter viscosity 20W and hot viscosity 50", "Is for gearboxes only", "Contains 20% water", "Is single grade only"]', 0, 'Mechanical Engineering', 'Medium', 'Multi-grade oils suit a range of temperatures.', NOW(), NOW()),
(@me1, 'A cam converts:', '["Heat into work", "Rotary motion into reciprocating motion", "Electrical into mechanical energy", "Linear into rotary motion only"]', 1, 'Mechanical Engineering', 'Medium', 'Engine valves are operated by cams.', NOW(), NOW()),
(@me1, 'The slider-crank mechanism is used in:', '["Belts", "IC engines and reciprocating pumps", "Clutches", "Gears only"]', 1, 'Mechanical Engineering', 'Medium', 'It converts reciprocating to rotary motion.', NOW(), NOW()),
(@me1, 'Degrees of freedom of a rigid body in space are:', '["Six", "Three", "One", "Twelve"]', 0, 'Mechanical Engineering', 'Medium', 'Three translations and three rotations.', NOW(), NOW()),
(@me1, 'Grashof''s law is used to determine:', '["Gear ratios", "Whether a four-bar linkage can make a full rotation", "Fluid flow", "Belt tension"]', 1, 'Mechanical Engineering', 'Medium', 's + l ≤ p + q for continuous rotation.', NOW(), NOW()),
(@me1, 'Resonance occurs when:', '["Damping is high", "The frequency is zero", "The system is at rest", "The forcing frequency equals the natural frequency"]', 3, 'Mechanical Engineering', 'Medium', 'Amplitude becomes very large.', NOW(), NOW()),
(@me1, 'Natural frequency of a spring-mass system is:', '["ω = k/m", "ω = km", "ω = √(k/m)", "ω = √(m/k)"]', 2, 'Mechanical Engineering', 'Medium', 'f = (1/2π)√(k/m).', NOW(), NOW()),
(@me1, 'Damping in vibrating systems:', '["Has no effect", "Increases frequency greatly", "Dissipates energy and reduces amplitude", "Increases amplitude"]', 2, 'Mechanical Engineering', 'Medium', 'Shock absorbers provide damping.', NOW(), NOW()),
(@me1, 'Balancing of rotating masses is done to:', '["Reduce vibration and bearing loads", "Reduce weight", "Increase speed", "Improve colour"]', 0, 'Mechanical Engineering', 'Medium', 'Unbalance produces centrifugal forces.', NOW(), NOW()),
(@me1, 'Static balancing ensures that:', '["Speed is constant", "There is no friction", "There is no couple", "The centre of mass lies on the axis of rotation"]', 3, 'Mechanical Engineering', 'Medium', 'Dynamic balancing also eliminates couples.', NOW(), NOW()),
(@me1, 'A boiler that has water inside the tubes and hot gases outside is a:', '["Fire-tube boiler", "Cochran boiler", "Locomotive boiler", "Water-tube boiler"]', 3, 'Mechanical Engineering', 'Medium', 'Water-tube boilers suit high pressure.', NOW(), NOW()),
(@me1, 'The Lancashire and Cochran boilers are:', '["Electric boilers", "Fire-tube boilers", "Nuclear boilers", "Water-tube boilers"]', 1, 'Mechanical Engineering', 'Medium', 'Hot gases pass through tubes surrounded by water.', NOW(), NOW()),
(@me1, 'A safety valve on a boiler:', '["Feeds water", "Releases steam when pressure exceeds the safe limit", "Measures water level", "Increases pressure"]', 1, 'Mechanical Engineering', 'Medium', 'It is a mandatory mounting.', NOW(), NOW()),
(@me1, 'A fusible plug in a boiler melts when:', '["The water level falls too low and the plate overheats", "The fire goes out", "Steam is wet", "Pressure is too high"]', 0, 'Mechanical Engineering', 'Medium', 'It puts out the fire with steam and water.', NOW(), NOW()),
(@me1, 'An economiser in a steam plant heats:', '["Air for combustion", "Feed water using flue gases", "Fuel oil", "Steam after the turbine"]', 1, 'Mechanical Engineering', 'Medium', 'It improves overall efficiency.', NOW(), NOW()),
(@me1, 'A superheater is used to:', '["Heat feed water", "Raise the temperature of steam above saturation", "Cool steam", "Remove ash"]', 1, 'Mechanical Engineering', 'Medium', 'Superheated steam reduces turbine blade erosion.', NOW(), NOW()),
(@me1, 'A condenser in a steam plant:', '["Heats water", "Burns fuel", "Generates steam", "Condenses exhaust steam and creates low back pressure"]', 3, 'Mechanical Engineering', 'Medium', 'Lower back pressure increases turbine work.', NOW(), NOW()),
(@me1, 'A cooling tower is used to:', '["Heat water", "Cool condenser water by evaporation", "Store steam", "Filter air"]', 1, 'Mechanical Engineering', 'Medium', 'Natural draft towers have a hyperbolic shape.', NOW(), NOW()),
(@me1, 'A steam turbine in which pressure drops only in the nozzles is:', '["A Kaplan turbine", "A gas turbine", "An impulse turbine", "A reaction turbine"]', 2, 'Mechanical Engineering', 'Medium', 'De Laval is a simple impulse turbine.', NOW(), NOW()),
(@me1, 'In a reaction turbine, pressure drops in:', '["Both fixed and moving blades", "Only nozzles", "No blades", "Only the condenser"]', 0, 'Mechanical Engineering', 'Medium', 'Parsons turbine is a reaction turbine.', NOW(), NOW()),
(@me1, 'Combined cycle power plants combine:', '["Hydro and solar", "Two diesel engines", "Wind and nuclear", "A gas turbine and a steam turbine using waste heat"]', 3, 'Mechanical Engineering', 'Medium', 'They achieve efficiencies above 55–60%.', NOW(), NOW()),
(@me1, 'A gas turbine works on the:', '["Diesel cycle", "Brayton (Joule) cycle", "Rankine cycle", "Otto cycle"]', 1, 'Mechanical Engineering', 'Medium', 'Compressor, combustor and turbine.', NOW(), NOW()),
(@me1, 'Regeneration in a gas turbine improves efficiency by:', '["Removing the compressor", "Adding more fuel", "Using exhaust heat to preheat compressed air", "Reducing pressure ratio"]', 2, 'Mechanical Engineering', 'Medium', 'It saves fuel.', NOW(), NOW()),
(@me1, 'Intercooling in multi-stage compressors:', '["Reduces compression work", "Increases compression work", "Has no effect", "Raises outlet temperature"]', 0, 'Mechanical Engineering', 'Medium', 'Air is cooled between stages.', NOW(), NOW()),
(@me1, 'An air compressor''s volumetric efficiency decreases with:', '["Decreased clearance", "Increased clearance volume and pressure ratio", "More cooling", "Lower pressure ratio"]', 1, 'Mechanical Engineering', 'Medium', 'Re-expansion of clearance air reduces intake.', NOW(), NOW()),
(@me1, 'A hydraulic jack works on:', '["Archimedes'' principle", "Bernoulli''s principle", "Newton''s law of cooling", "Pascal''s law"]', 3, 'Mechanical Engineering', 'Medium', 'Small force on small piston lifts a large load.', NOW(), NOW()),
(@me1, 'Hydraulic systems commonly use:', '["Air", "Mineral oil-based fluids", "Mercury", "Water only"]', 1, 'Mechanical Engineering', 'Medium', 'Oil also lubricates components.', NOW(), NOW()),
(@me1, 'Pneumatic systems use:', '["Water", "Compressed air", "Steam", "Oil"]', 1, 'Mechanical Engineering', 'Medium', 'They are clean and fast but less powerful than hydraulics.', NOW(), NOW()),
(@me1, 'A pressure relief valve in a hydraulic system:', '["Increases pressure", "Filters oil", "Stores fluid", "Protects the system from excessive pressure"]', 3, 'Mechanical Engineering', 'Medium', 'It returns excess flow to the tank.', NOW(), NOW()),
(@me1, 'An accumulator in a hydraulic system:', '["Filters fluid", "Stores hydraulic energy under pressure", "Measures flow", "Cools oil"]', 1, 'Mechanical Engineering', 'Medium', 'It smooths pressure and provides emergency power.', NOW(), NOW()),
(@me1, 'ISO 9001 is a standard for:', '["Environmental management", "Occupational safety", "Quality management systems", "Information security"]', 2, 'Mechanical Engineering', 'Medium', 'ISO 14001 covers environmental management.', NOW(), NOW()),
(@me1, 'Preventive maintenance is carried out:', '["At scheduled intervals before failure", "Randomly", "Never", "Only after breakdown"]', 0, 'Mechanical Engineering', 'Medium', 'Breakdown maintenance happens after failure.', NOW(), NOW()),
(@me1, 'Predictive (condition-based) maintenance uses:', '["Monitoring such as vibration and oil analysis to predict failure", "Guesswork", "Fixed time intervals only", "Repair after failure only"]', 0, 'Mechanical Engineering', 'Medium', 'It reduces unnecessary maintenance.', NOW(), NOW()),
(@me1, 'MTBF stands for:', '["Minimum Time Between Faults", "Mean Total Breakdown Frequency", "Mean Time Between Failures", "Maximum Time Before Fixing"]', 2, 'Mechanical Engineering', 'Medium', 'Higher MTBF means better reliability.', NOW(), NOW()),
(@me1, 'Total Productive Maintenance (TPM) originated in:', '["Germany", "Japan", "USA", "Pakistan"]', 1, 'Mechanical Engineering', 'Medium', 'It involves all employees in maintenance.', NOW(), NOW()),
(@me1, 'The 5S methodology includes Sort, Set in order, Shine, Standardise and:', '["Save", "Sustain", "Supply", "Sell"]', 1, 'Mechanical Engineering', 'Medium', 'It improves workplace organisation.', NOW(), NOW()),
(@me1, 'In engineering drawing, first-angle projection is used mainly in:', '["Nowhere", "Japan only", "Europe and Pakistan (traditionally)", "USA only"]', 2, 'Mechanical Engineering', 'Medium', 'Third-angle projection is used in the USA.', NOW(), NOW()),
(@me1, 'In first-angle projection, the top view is placed:', '["To the left", "Above the front view", "Below the front view", "Not drawn"]', 2, 'Mechanical Engineering', 'Medium', 'In third-angle projection, it is above.', NOW(), NOW()),
(@me1, 'A hidden edge in engineering drawing is shown by:', '["Chain lines", "Thick continuous lines", "Wavy lines", "Dashed lines"]', 3, 'Mechanical Engineering', 'Medium', 'Centre lines are thin chain lines.', NOW(), NOW()),
(@me1, 'CAD stands for:', '["Common Architectural Design", "Central Automated Drafting", "Computer-Aided Design", "Computer Assisted Drilling"]', 2, 'Mechanical Engineering', 'Medium', 'AutoCAD and SolidWorks are CAD software.', NOW(), NOW()),
(@me1, 'Fluid pressure at a point acts:', '["Equally in all directions", "Only horizontally", "Only upwards", "Only downwards"]', 0, 'Mechanical Engineering', 'Medium', 'This is Pascal''s law.', NOW(), NOW()),
(@me1, 'A manometer measures:', '["Temperature", "Viscosity", "Pressure difference using a liquid column", "Flow velocity directly"]', 2, 'Mechanical Engineering', 'Medium', 'U-tube manometers often use mercury.', NOW(), NOW()),
(@me1, 'A Bourdon tube gauge measures:', '["Absolute pressure only", "Gauge pressure", "Flow", "Temperature"]', 1, 'Mechanical Engineering', 'Medium', 'The curved tube straightens under pressure.', NOW(), NOW()),
(@me1, 'Absolute pressure equals:', '["Vacuum pressure only", "Gauge pressure + atmospheric pressure", "Gauge pressure - atmospheric pressure", "Atmospheric pressure only"]', 1, 'Mechanical Engineering', 'Medium', 'Vacuum pressure is below atmospheric.', NOW(), NOW()),
(@me1, 'Buoyant force on a submerged body equals the:', '["Weight of the body", "Volume of the body", "Density of the fluid", "Weight of fluid displaced"]', 3, 'Mechanical Engineering', 'Medium', 'This is Archimedes'' principle.', NOW(), NOW()),
(@me1, 'Stokes'' law gives the drag on a:', '["Large ship", "Car", "Aircraft wing", "Small sphere moving slowly in a viscous fluid"]', 3, 'Mechanical Engineering', 'Medium', 'F = 6πμrv.', NOW(), NOW()),
(@me1, 'Laminar flow in a pipe has a velocity profile that is:', '["Random", "Linear", "Flat", "Parabolic"]', 3, 'Mechanical Engineering', 'Medium', 'Maximum velocity at centre is twice the mean.', NOW(), NOW()),
(@me1, 'Head loss in laminar pipe flow is given by the:', '["Bernoulli equation only", "Hagen-Poiseuille equation", "Chezy formula", "Manning equation"]', 1, 'Mechanical Engineering', 'Medium', 'Friction factor f = 64/Re.', NOW(), NOW()),
(@me1, 'The Moody chart gives:', '["Pump curves", "Steam properties", "Friction factor against Reynolds number and relative roughness", "Gear ratios"]', 2, 'Mechanical Engineering', 'Medium', 'It is used for pipe flow calculations.', NOW(), NOW()),
(@me1, 'Minor losses in pipes occur due to:', '["Pipe length only", "Temperature", "Bends, valves, fittings and sudden changes in area", "Friction only"]', 2, 'Mechanical Engineering', 'Medium', 'They are expressed as K x V²/2g.', NOW(), NOW()),
(@me1, 'An orifice meter measures:', '["Density", "Viscosity", "Flow rate using a pressure drop across a plate with a hole", "Temperature"]', 2, 'Mechanical Engineering', 'Medium', 'It is cheaper but less efficient than a venturi.', NOW(), NOW()),
(@me1, 'A rotameter measures flow using:', '["A turbine", "A weir", "A float in a tapered tube", "A pitot tube"]', 2, 'Mechanical Engineering', 'Medium', 'Higher flow raises the float.', NOW(), NOW()),
(@me1, 'The coefficient of discharge of an orifice is the product of:', '["Velocity and area", "Pressure and velocity", "Head and area", "Coefficient of velocity and coefficient of contraction"]', 3, 'Mechanical Engineering', 'Medium', 'Cd is typically about 0.6 for sharp-edged orifices.', NOW(), NOW()),
(@me1, 'Mach number less than 1 indicates:', '["Hypersonic flow", "Sonic flow", "Supersonic flow", "Subsonic flow"]', 3, 'Mechanical Engineering', 'Medium', 'At Mach 1, flow is sonic.', NOW(), NOW()),
(@me1, 'A convergent-divergent nozzle is used to obtain:', '["Zero velocity", "Only subsonic flow", "Supersonic flow", "Laminar flow"]', 2, 'Mechanical Engineering', 'Medium', 'Rocket engines use such nozzles.', NOW(), NOW()),
(@me1, 'Steam tables are used to find:', '["Electrical resistance", "Gear ratios", "Concrete strength", "Properties of water and steam"]', 3, 'Mechanical Engineering', 'Medium', 'Enthalpy, entropy and specific volume are listed.', NOW(), NOW()),
(@me1, 'Dryness fraction of steam is:', '["Mass of dry steam ÷ total mass of wet steam", "Mass of water ÷ mass of steam", "Pressure ratio", "Temperature ratio"]', 0, 'Mechanical Engineering', 'Medium', 'It is 1 for dry saturated steam.', NOW(), NOW()),
(@me1, 'A throttling calorimeter is used to measure:', '["Calorific value of fuel", "Dryness fraction of steam", "Pressure", "Temperature"]', 1, 'Mechanical Engineering', 'Medium', 'A separating calorimeter is also used.', NOW(), NOW()),
(@me1, 'The calorific value of a fuel is measured with a:', '["Hydrometer", "Bomb calorimeter", "Throttling calorimeter", "Manometer"]', 1, 'Mechanical Engineering', 'Medium', 'Higher calorific value includes latent heat of water vapour.', NOW(), NOW()),
(@me1, 'Higher calorific value differs from lower calorific value by the:', '["Ash content", "Latent heat of water vapour formed in combustion", "Moisture of air", "Sulphur content"]', 1, 'Mechanical Engineering', 'Medium', 'LCV is used in engine calculations.', NOW(), NOW()),
(@me1, 'Stoichiometric air-fuel ratio for petrol is about:', '["1:1", "14.7:1", "5:1", "30:1"]', 1, 'Mechanical Engineering', 'Medium', 'Lean mixtures have more air.', NOW(), NOW()),
(@me1, 'Complete combustion of carbon produces:', '["Carbon monoxide", "Soot only", "Methane", "Carbon dioxide"]', 3, 'Mechanical Engineering', 'Medium', 'Incomplete combustion produces CO.', NOW(), NOW()),
(@me1, 'The main pollutants from diesel engines include:', '["NOx and particulate matter (soot)", "Only CO₂", "Only water vapour", "Ozone only"]', 0, 'Mechanical Engineering', 'Medium', 'Euro standards limit these emissions.', NOW(), NOW()),
(@me1, 'A catalytic converter reduces emissions of:', '["CO₂ only", "Water vapour", "CO, HC and NOx", "Oxygen"]', 2, 'Mechanical Engineering', 'Medium', 'Three-way converters are used in petrol cars.', NOW(), NOW()),
(@me1, 'In an automobile, ABS stands for:', '["Automatic Brake Shoe", "Anti-lock Braking System", "Axle Balance System", "Air Brake Supply"]', 1, 'Mechanical Engineering', 'Medium', 'It prevents wheel lock-up.', NOW(), NOW()),
(@me1, 'Disc brakes compared to drum brakes:', '["Fade more", "Do not use friction", "Are always cheaper", "Dissipate heat better and fade less"]', 3, 'Mechanical Engineering', 'Medium', 'They are common on front wheels.', NOW(), NOW()),
(@me1, 'The function of a radiator in a car is to:', '["Cool the engine coolant", "Heat the cabin only", "Charge the battery", "Filter fuel"]', 0, 'Mechanical Engineering', 'Medium', 'Coolant passes through finned tubes.', NOW(), NOW()),
(@me1, 'A thermostat in the engine cooling system:', '["Controls coolant flow to maintain operating temperature", "Measures oil pressure", "Ignites fuel", "Charges the battery"]', 0, 'Mechanical Engineering', 'Medium', 'It stays closed until the engine warms up.', NOW(), NOW()),
(@me1, 'The device that converts reciprocating motion of pistons into rotary motion is the:', '["Flywheel", "Connecting rod only", "Camshaft", "Crankshaft"]', 3, 'Mechanical Engineering', 'Medium', 'The connecting rod links piston and crank.', NOW(), NOW()),
(@me1, 'The camshaft in a four-stroke engine rotates at:', '["Twice the crankshaft speed", "Half the crankshaft speed", "The same speed", "One-quarter speed"]', 1, 'Mechanical Engineering', 'Medium', 'Each valve opens once per two revolutions.', NOW(), NOW()),
(@me1, 'Piston rings are used to:', '["Connect piston and crank", "Cool the cylinder head", "Increase compression ratio only", "Seal the combustion chamber and control oil"]', 3, 'Mechanical Engineering', 'Medium', 'Compression and oil rings are fitted.', NOW(), NOW()),
(@me1, 'Valve timing diagrams show:', '["When intake and exhaust valves open and close", "Fuel consumption", "Spark plug gap", "Gear ratios"]', 0, 'Mechanical Engineering', 'Medium', 'Valve overlap occurs near TDC.', NOW(), NOW()),
(@me1, 'Scavenging in two-stroke engines means:', '["Removing exhaust gases using incoming fresh charge", "Adding fuel", "Cooling", "Lubrication"]', 0, 'Mechanical Engineering', 'Medium', 'Some fresh charge escapes, reducing efficiency.', NOW(), NOW()),
(@me1, 'Gear ratios in a gearbox allow:', '["Cooling", "Only reverse motion", "The engine to run efficiently over a range of road speeds", "The engine to stop"]', 2, 'Mechanical Engineering', 'Medium', 'Low gears give high torque.', NOW(), NOW()),
(@me1, 'Torque converters are used in:', '["Brakes", "Steering", "Manual gearboxes only", "Automatic transmissions"]', 3, 'Mechanical Engineering', 'Medium', 'They use fluid coupling.', NOW(), NOW()),
(@me1, 'The specific heat at constant pressure of air is about:', '["4.18 kJ/kg·K", "1.005 kJ/kg·K", "0.718 kJ/kg·K", "2.0 kJ/kg·K"]', 1, 'Mechanical Engineering', 'Medium', 'Cv is about 0.718 kJ/kg·K.', NOW(), NOW()),
(@me1, 'Enthalpy is defined as:', '["H = U + PV", "H = TS", "H = Q - W", "H = U - PV"]', 0, 'Mechanical Engineering', 'Medium', 'It is useful for flow processes.', NOW(), NOW()),
(@me1, 'Exergy (availability) is:', '["Entropy", "Heat rejected", "Total energy", "The maximum useful work obtainable from a system"]', 3, 'Mechanical Engineering', 'Medium', 'It accounts for second-law limits.', NOW(), NOW()),
(@me1, 'The SI unit of power is the watt, where 1 hp is about:', '["550 W", "1,000 W", "746 W", "100 W"]', 2, 'Mechanical Engineering', 'Medium', '1 hp = 550 ft·lbf/s.', NOW(), NOW()),
(@me1, 'Torque is measured in:', '["Joules per second", "Pascals", "Newtons", "Newton-metres"]', 3, 'Mechanical Engineering', 'Medium', 'Power = torque x angular velocity.', NOW(), NOW()),
(@me1, 'Moment of inertia in rotational motion plays the role of:', '["Mass in linear motion", "Force", "Energy", "Velocity"]', 0, 'Mechanical Engineering', 'Medium', 'Torque = Iα.', NOW(), NOW()),
(@me1, 'Centrifugal force on a rotating mass is:', '["mω²r", "mωr", "mr/ω²", "mω/r"]', 0, 'Mechanical Engineering', 'Medium', 'It increases with the square of speed.', NOW(), NOW()),
(@me1, 'The coefficient of friction is the ratio of:', '["Friction force to normal reaction", "Weight to mass", "Load to area", "Normal force to friction"]', 0, 'Mechanical Engineering', 'Medium', 'It is usually less than 1.', NOW(), NOW()),
(@me1, 'Static friction compared with kinetic friction is generally:', '["Smaller", "Zero", "Greater", "Equal"]', 2, 'Mechanical Engineering', 'Medium', 'It is harder to start motion than to maintain it.', NOW(), NOW()),
(@me1, 'Mechanical advantage of a machine is:', '["Distance moved by effort ÷ load", "Effort ÷ load", "Output power ÷ time", "Load ÷ effort"]', 3, 'Mechanical Engineering', 'Medium', 'Velocity ratio relates distances moved.', NOW(), NOW()),
(@me1, 'Efficiency of a machine equals:', '["Effort ÷ load", "Velocity ratio ÷ MA", "Mechanical advantage ÷ velocity ratio", "Load x effort"]', 2, 'Mechanical Engineering', 'Medium', 'It is less than 100% due to friction.', NOW(), NOW()),
(@me1, 'A self-locking machine has efficiency:', '["More than 100%", "More than 50%", "Exactly 100%", "Less than 50%"]', 3, 'Mechanical Engineering', 'Medium', 'Screw jacks are often self-locking.', NOW(), NOW()),
(@me1, 'A screw jack works on the principle of:', '["Pulley", "Lever only", "An inclined plane wrapped around a cylinder", "Pascal''s law"]', 2, 'Mechanical Engineering', 'Medium', 'A small effort lifts a heavy load.', NOW(), NOW()),
(@me1, 'The welding defect caused by trapped gas is:', '["Undercut", "Porosity", "Spatter", "Overlap"]', 1, 'Mechanical Engineering', 'Medium', 'Moisture and contamination cause porosity.', NOW(), NOW()),
(@me1, 'Non-destructive testing of welds can be done by:', '["Radiography, ultrasonic testing and dye penetrant", "Tensile testing to failure", "Bend test to fracture", "Cutting the weld"]', 0, 'Mechanical Engineering', 'Medium', 'NDT keeps the part usable.', NOW(), NOW()),
(@me1, 'Magnetic particle testing detects:', '["Thickness only", "Internal voids in aluminium", "Surface and near-surface cracks in ferromagnetic materials", "Hardness"]', 2, 'Mechanical Engineering', 'Medium', 'Iron particles gather at leakage fields.', NOW(), NOW()),
(@me1, 'Corrosion of iron is an example of:', '["Erosion only", "Electrochemical oxidation", "Physical change", "Nuclear reaction"]', 1, 'Mechanical Engineering', 'Medium', 'Rust is hydrated iron oxide.', NOW(), NOW()),
(@me1, 'Galvanising protects steel by coating it with:', '["Zinc", "Copper", "Lead", "Tin"]', 0, 'Mechanical Engineering', 'Medium', 'Zinc corrodes preferentially (sacrificial protection).', NOW(), NOW()),
(@me1, 'Cathodic protection of pipelines uses:', '["Heating", "Sacrificial anodes or impressed current", "Paint only", "Plastic wrapping only"]', 1, 'Mechanical Engineering', 'Medium', 'It makes the structure the cathode.', NOW(), NOW()),
(@me1, 'Occupational safety: lockout/tagout procedures are used to:', '["Increase production", "Lock the factory", "Track attendance", "Prevent accidental start-up of machinery during maintenance"]', 3, 'Mechanical Engineering', 'Medium', 'They isolate energy sources.', NOW(), NOW()),
(@me1, 'The colour code for fire extinguisher containing CO₂ (in many standards) is:', '["Blue", "Red only", "Cream", "Black label/band"]', 3, 'Mechanical Engineering', 'Medium', 'Water is red, foam cream, powder blue (UK system).', NOW(), NOW()),
(@me1, 'Pakistan''s national standards body is the:', '["PPRA", "PEC", "Pakistan Standards and Quality Control Authority (PSQCA)", "SECP"]', 2, 'Mechanical Engineering', 'Medium', 'It issues Pakistan Standards (PS).', NOW(), NOW()),
(@me1, 'Heavy Mechanical Complex (HMC) is located at:', '["Taxila", "Lahore", "Karachi", "Quetta"]', 0, 'Mechanical Engineering', 'Medium', 'It manufactures industrial machinery and equipment.', NOW(), NOW()),
(@me1, 'The Kinetic energy of a rotating body is:', '["½mv only", "½Iω²", "mgh", "Iω"]', 1, 'Mechanical Engineering', 'Medium', 'I is the moment of inertia.', NOW(), NOW()),
(@me1, 'Kinematic pair formed by a piston and cylinder is a:', '["Sliding pair", "Turning pair", "Screw pair", "Rolling pair"]', 0, 'Mechanical Engineering', 'Medium', 'A shaft in a bearing is a turning pair.', NOW(), NOW()),
(@me1, 'A shaft transmits a torque of 100 N·m at 600 rpm. The power transmitted is about:', '["6.28 kW", "376.99 kW", "12.56 kW", "1 kW"]', 0, 'Mechanical Engineering', 'Hard', 'P = 2πNT/60.', NOW(), NOW()),
(@me1, 'An engine cylinder has swept volume 600 cc and clearance volume 50 cc. The compression ratio is:', '["15", "0.08", "13", "12"]', 2, 'Mechanical Engineering', 'Medium', 'r = (Vs + Vc)/Vc.', NOW(), NOW()),
(@me1, 'A body starts at 0 m/s and accelerates at 4 m/s² for 4 s. Its final velocity is:', '["17 m/s", "64 m/s", "16 m/s", "4 m/s"]', 2, 'Mechanical Engineering', 'Easy', 'v = u + at.', NOW(), NOW()),
(@me1, 'A driving gear with 25 teeth runs at 1200 rpm and meshes with a gear of 40 teeth. The speed of the driven gear is:', '["750 rpm", "1,500 rpm", "1,200 rpm", "1,920 rpm"]', 0, 'Mechanical Engineering', 'Medium', 'N₁T₁ = N₂T₂.', NOW(), NOW()),
(@me1, 'An engine cylinder has swept volume 450 cc and clearance volume 75 cc. The compression ratio is:', '["0.17", "7", "6", "9"]', 1, 'Mechanical Engineering', 'Medium', 'r = (Vs + Vc)/Vc.', NOW(), NOW()),
(@me1, 'A body starts at 0 m/s and accelerates at 2 m/s² for 10 s. Its final velocity is:', '["20 m/s", "21 m/s", "200 m/s", "2 m/s"]', 0, 'Mechanical Engineering', 'Easy', 'v = u + at.', NOW(), NOW()),
(@me1, 'A body of mass 10 kg moves at 10 m/s. Its kinetic energy is:', '["500 J", "100 J", "50 J", "1,000 J"]', 0, 'Mechanical Engineering', 'Easy', 'KE = ½mv².', NOW(), NOW()),
(@me1, 'A driving gear with 24 teeth runs at 600 rpm and meshes with a gear of 40 teeth. The speed of the driven gear is:', '["360 rpm", "720 rpm", "600 rpm", "1,000 rpm"]', 0, 'Mechanical Engineering', 'Medium', 'N₁T₁ = N₂T₂.', NOW(), NOW()),
(@me1, 'A body starts at 5 m/s and accelerates at 4 m/s² for 5 s. Its final velocity is:', '["20 m/s", "46 m/s", "105 m/s", "25 m/s"]', 3, 'Mechanical Engineering', 'Easy', 'v = u + at.', NOW(), NOW()),
(@me1, 'A shaft transmits a torque of 200 N·m at 1200 rpm. The power transmitted is about:', '["4 kW", "1,507.96 kW", "50.26 kW", "25.13 kW"]', 3, 'Mechanical Engineering', 'Hard', 'P = 2πNT/60.', NOW(), NOW()),
(@me1, 'A train moving at 108 km/h has a speed of:', '["388.8 m/s", "30 m/s", "3 m/s", "1.8 m/s"]', 1, 'Mechanical Engineering', 'Easy', '108 ÷ 3.6.', NOW(), NOW()),
(@me1, 'A shaft transmits a torque of 150 N·m at 1200 rpm. The power transmitted is about:', '["18.85 kW", "3 kW", "1,130.97 kW", "37.7 kW"]', 0, 'Mechanical Engineering', 'Hard', 'P = 2πNT/60.', NOW(), NOW()),
(@me1, 'A machine has input 1000 kW and output 700 kW. Its efficiency is:', '["75 %", "143 %", "30 %", "70 %"]', 3, 'Mechanical Engineering', 'Easy', 'η = output/input x 100.', NOW(), NOW()),
(@me1, 'A Carnot engine works between 1000 K and 350 K. Its efficiency is:', '["35 %", "185.7 %", "65 %", "100 %"]', 2, 'Mechanical Engineering', 'Medium', 'η = 1 - T₂/T₁.', NOW(), NOW()),
(@me1, 'A 6-cylinder engine has bore 90 mm and stroke 110 mm. Its swept volume is about:', '["4,199 cm³", "699 cm³", "8,398 cm³", "186 cm³"]', 0, 'Mechanical Engineering', 'Hard', 'V = (π/4)D²L x n.', NOW(), NOW()),
(@me1, 'A machine has input 500 kW and output 350 kW. Its efficiency is:', '["70 %", "143 %", "30 %", "75 %"]', 0, 'Mechanical Engineering', 'Easy', 'η = output/input x 100.', NOW(), NOW()),
(@me1, 'An engine cylinder has swept volume 500 cc and clearance volume 75 cc. The compression ratio is:', '["0.15", "6.7", "9.7", "7.7"]', 3, 'Mechanical Engineering', 'Medium', 'r = (Vs + Vc)/Vc.', NOW(), NOW()),
(@me1, 'An engine cylinder has swept volume 400 cc and clearance volume 60 cc. The compression ratio is:', '["6.7", "7.7", "9.7", "0.15"]', 1, 'Mechanical Engineering', 'Medium', 'r = (Vs + Vc)/Vc.', NOW(), NOW()),
(@me1, 'An engine cylinder has swept volume 600 cc and clearance volume 75 cc. The compression ratio is:', '["9", "8", "0.12", "11"]', 0, 'Mechanical Engineering', 'Medium', 'r = (Vs + Vc)/Vc.', NOW(), NOW()),
(@me1, 'A Carnot refrigerator works between 280 K and 300 K. Its COP is:', '["15", "0.93", "14", "0.07"]', 2, 'Mechanical Engineering', 'Hard', 'COP(ref) = T_L/(T_H - T_L).', NOW(), NOW()),
(@me1, 'Heat required to raise 1 kg of water by 50 °C (c = 4.18 kJ/kg·K) is:', '["418 kJ", "209 kJ", "50 kJ", "104.5 kJ"]', 1, 'Mechanical Engineering', 'Medium', 'Q = mcΔT.', NOW(), NOW()),
(@me1, 'A train moving at 90 km/h has a speed of:', '["2.5 m/s", "1.5 m/s", "25 m/s", "324 m/s"]', 2, 'Mechanical Engineering', 'Easy', '90 ÷ 3.6.', NOW(), NOW()),
(@me1, 'A Carnot engine works between 600 K and 400 K. Its efficiency is:', '["66.7 %", "100 %", "50 %", "33.3 %"]', 3, 'Mechanical Engineering', 'Medium', 'η = 1 - T₂/T₁.', NOW(), NOW()),
(@me1, 'A driving gear with 30 teeth runs at 600 rpm and meshes with a gear of 40 teeth. The speed of the driven gear is:', '["450 rpm", "900 rpm", "600 rpm", "800 rpm"]', 0, 'Mechanical Engineering', 'Medium', 'N₁T₁ = N₂T₂.', NOW(), NOW()),
(@me1, 'A 10 mm diameter rod carries an axial load of 20 kN. The stress is about:', '["636.6 MPa", "63.6 MPa", "1,018.4 MPa", "254.6 MPa"]', 3, 'Mechanical Engineering', 'Hard', 'σ = P/(πd²/4).', NOW(), NOW()),
(@me1, 'A Carnot engine works between 1200 K and 350 K. Its efficiency is:', '["29.2 %", "70.8 %", "100 %", "242.9 %"]', 1, 'Mechanical Engineering', 'Medium', 'η = 1 - T₂/T₁.', NOW(), NOW()),
(@me1, 'Heat required to raise 2 kg of water by 25 °C (c = 4.18 kJ/kg·K) is:', '["104.5 kJ", "418 kJ", "50 kJ", "209 kJ"]', 3, 'Mechanical Engineering', 'Medium', 'Q = mcΔT.', NOW(), NOW()),
(@me1, 'Heat required to raise 2 kg of water by 50 °C (c = 4.18 kJ/kg·K) is:', '["836 kJ", "209 kJ", "100 kJ", "418 kJ"]', 3, 'Mechanical Engineering', 'Medium', 'Q = mcΔT.', NOW(), NOW()),
(@me1, 'A Carnot engine works between 500 K and 400 K. Its efficiency is:', '["20 %", "80 %", "100 %", "25 %"]', 0, 'Mechanical Engineering', 'Medium', 'η = 1 - T₂/T₁.', NOW(), NOW()),
(@me1, 'A Carnot engine works between 600 K and 350 K. Its efficiency is:', '["41.7 %", "100 %", "58.3 %", "71.4 %"]', 0, 'Mechanical Engineering', 'Medium', 'η = 1 - T₂/T₁.', NOW(), NOW()),
(@me1, 'A Carnot engine works between 500 K and 350 K. Its efficiency is:', '["30 %", "70 %", "42.9 %", "100 %"]', 0, 'Mechanical Engineering', 'Medium', 'η = 1 - T₂/T₁.', NOW(), NOW()),
(@me1, 'A body starts at 10 m/s and accelerates at 3 m/s² for 10 s. Its final velocity is:', '["310 m/s", "131 m/s", "30 m/s", "40 m/s"]', 3, 'Mechanical Engineering', 'Easy', 'v = u + at.', NOW(), NOW()),
(@me1, 'A body of mass 100 kg moves at 10 m/s. Its kinetic energy is:', '["1,000 J", "10,000 J", "5,000 J", "500 J"]', 2, 'Mechanical Engineering', 'Easy', 'KE = ½mv².', NOW(), NOW()),
(@me1, 'A 25 mm diameter rod carries an axial load of 10 kN. The stress is about:', '["81.6 MPa", "20.4 MPa", "5.1 MPa", "127.3 MPa"]', 1, 'Mechanical Engineering', 'Hard', 'σ = P/(πd²/4).', NOW(), NOW()),
(@me1, 'A body starts at 5 m/s and accelerates at 2 m/s² for 10 s. Its final velocity is:', '["25 m/s", "20 m/s", "205 m/s", "71 m/s"]', 0, 'Mechanical Engineering', 'Easy', 'v = u + at.', NOW(), NOW()),
(@me1, 'A shaft transmits a torque of 300 N·m at 1200 rpm. The power transmitted is about:', '["37.7 kW", "2,261.95 kW", "6 kW", "75.4 kW"]', 0, 'Mechanical Engineering', 'Hard', 'P = 2πNT/60.', NOW(), NOW()),
(@me1, 'A machine has input 500 kW and output 300 kW. Its efficiency is:', '["167 %", "40 %", "65 %", "60 %"]', 3, 'Mechanical Engineering', 'Easy', 'η = output/input x 100.', NOW(), NOW()),
(@me1, 'A body starts at 5 m/s and accelerates at 3 m/s² for 4 s. Its final velocity is:', '["17 m/s", "12 m/s", "53 m/s", "33 m/s"]', 0, 'Mechanical Engineering', 'Easy', 'v = u + at.', NOW(), NOW()),
(@me1, 'A Carnot refrigerator works between 270 K and 300 K. Its COP is:', '["9", "10", "0.11", "0.9"]', 0, 'Mechanical Engineering', 'Hard', 'COP(ref) = T_L/(T_H - T_L).', NOW(), NOW()),
(@me1, 'A machine has input 200 kW and output 120 kW. Its efficiency is:', '["65 %", "40 %", "167 %", "60 %"]', 3, 'Mechanical Engineering', 'Easy', 'η = output/input x 100.', NOW(), NOW()),
(@me1, 'A 4-cylinder engine has bore 90 mm and stroke 110 mm. Its swept volume is about:', '["5,598 cm³", "124 cm³", "699 cm³", "2,799 cm³"]', 3, 'Mechanical Engineering', 'Hard', 'V = (π/4)D²L x n.', NOW(), NOW()),
(@me1, 'A shaft transmits a torque of 50 N·m at 1200 rpm. The power transmitted is about:', '["376.99 kW", "6.28 kW", "1 kW", "12.56 kW"]', 1, 'Mechanical Engineering', 'Hard', 'P = 2πNT/60.', NOW(), NOW()),
(@me1, 'A train moving at 36 km/h has a speed of:', '["129.6 m/s", "1 m/s", "0.6 m/s", "10 m/s"]', 3, 'Mechanical Engineering', 'Easy', '36 ÷ 3.6.', NOW(), NOW()),
(@me1, 'A gas at 200 kPa occupies 2 m³. At constant temperature it is compressed to 800 kPa. The new volume is:', '["8 m³", "0.5 m³", "4 m³", "1 m³"]', 1, 'Mechanical Engineering', 'Medium', 'P₁V₁ = P₂V₂.', NOW(), NOW()),
(@me1, 'A 4-cylinder engine has bore 80 mm and stroke 80 mm. Its swept volume is about:', '["402 cm³", "3,216 cm³", "80 cm³", "1,608 cm³"]', 3, 'Mechanical Engineering', 'Hard', 'V = (π/4)D²L x n.', NOW(), NOW()),
(@me1, 'A gas at 300 kPa occupies 2 m³. At constant temperature it is compressed to 400 kPa. The new volume is:', '["2.67 m³", "3 m³", "4 m³", "1.5 m³"]', 3, 'Mechanical Engineering', 'Medium', 'P₁V₁ = P₂V₂.', NOW(), NOW()),
(@me1, 'A driving gear with 30 teeth runs at 600 rpm and meshes with a gear of 75 teeth. The speed of the driven gear is:', '["600 rpm", "1,500 rpm", "240 rpm", "480 rpm"]', 2, 'Mechanical Engineering', 'Medium', 'N₁T₁ = N₂T₂.', NOW(), NOW()),
(@me1, 'A 10 mm diameter rod carries an axial load of 50 kN. The stress is about:', '["636.6 MPa", "159.2 MPa", "2,546.4 MPa", "1,591.5 MPa"]', 0, 'Mechanical Engineering', 'Hard', 'σ = P/(πd²/4).', NOW(), NOW()),
(@me1, 'A driving gear with 20 teeth runs at 600 rpm and meshes with a gear of 60 teeth. The speed of the driven gear is:', '["200 rpm", "1,800 rpm", "600 rpm", "400 rpm"]', 0, 'Mechanical Engineering', 'Medium', 'N₁T₁ = N₂T₂.', NOW(), NOW()),
(@me1, 'A machine has input 200 kW and output 180 kW. Its efficiency is:', '["111 %", "90 %", "10 %", "95 %"]', 1, 'Mechanical Engineering', 'Easy', 'η = output/input x 100.', NOW(), NOW()),
(@me1, 'A shaft transmits a torque of 150 N·m at 600 rpm. The power transmitted is about:', '["18.84 kW", "1.5 kW", "565.49 kW", "9.42 kW"]', 3, 'Mechanical Engineering', 'Hard', 'P = 2πNT/60.', NOW(), NOW()),
(@me1, 'A Carnot engine works between 1000 K and 300 K. Its efficiency is:', '["100 %", "70 %", "233.3 %", "30 %"]', 1, 'Mechanical Engineering', 'Medium', 'η = 1 - T₂/T₁.', NOW(), NOW()),
(@me1, 'An engine cylinder has swept volume 500 cc and clearance volume 40 cc. The compression ratio is:', '["12.5", "15.5", "0.08", "13.5"]', 3, 'Mechanical Engineering', 'Medium', 'r = (Vs + Vc)/Vc.', NOW(), NOW()),
(@me1, 'A 20 mm diameter rod carries an axial load of 10 kN. The stress is about:', '["127.2 MPa", "159.2 MPa", "31.8 MPa", "8 MPa"]', 2, 'Mechanical Engineering', 'Hard', 'σ = P/(πd²/4).', NOW(), NOW()),
(@me1, 'A driving gear with 30 teeth runs at 1500 rpm and meshes with a gear of 50 teeth. The speed of the driven gear is:', '["1,800 rpm", "2,500 rpm", "900 rpm", "1,500 rpm"]', 2, 'Mechanical Engineering', 'Medium', 'N₁T₁ = N₂T₂.', NOW(), NOW()),
(@me1, 'A 6-cylinder engine has bore 90 mm and stroke 90 mm. Its swept volume is about:', '["572 cm³", "152 cm³", "6,870 cm³", "3,435 cm³"]', 3, 'Mechanical Engineering', 'Hard', 'V = (π/4)D²L x n.', NOW(), NOW()),
(@me1, 'Heat required to raise 5 kg of water by 10 °C (c = 4.18 kJ/kg·K) is:', '["50 kJ", "418 kJ", "41.8 kJ", "209 kJ"]', 3, 'Mechanical Engineering', 'Medium', 'Q = mcΔT.', NOW(), NOW()),
(@me1, 'A body starts at 5 m/s and accelerates at 2 m/s² for 4 s. Its final velocity is:', '["13 m/s", "37 m/s", "8 m/s", "29 m/s"]', 0, 'Mechanical Engineering', 'Easy', 'v = u + at.', NOW(), NOW()),
(@me1, 'A 6-cylinder engine has bore 100 mm and stroke 100 mm. Its swept volume is about:', '["785 cm³", "188 cm³", "9,424 cm³", "4,712 cm³"]', 3, 'Mechanical Engineering', 'Hard', 'V = (π/4)D²L x n.', NOW(), NOW());
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT t.`job_posting_id`, t.`question`, t.`options`, t.`correct`, t.`subject`, t.`difficulty`, t.`explanation`, t.`created_at`, t.`updated_at` FROM `tmp_new_mcqs` t
WHERE t.`job_posting_id` IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = t.`job_posting_id` AND x.`question` = t.`question`);
DROP TEMPORARY TABLE `tmp_new_mcqs`;

-- Assistant Signal / Telecom Engineer (Railways): new MCQ set(s)
SET @ee1 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-signal-telecom-engineer-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@ee1 IS NULL, 'NOT FOUND: Assistant Signal / Telecom Engineer (Railways)', CONCAT('Assistant Signal / Telecom Engineer (Railways): job id ', @ee1)) AS status;
SET @has_new := (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @ee1 AND `subject` = 'Electrical & Telecom Engineering');
SELECT IF(@has_new > 0, 'Electrical & Telecom Engineering already present - existing questions will be skipped (safe to re-run)', 'Adding 300 Electrical & Telecom Engineering MCQs') AS status;
DROP TEMPORARY TABLE IF EXISTS `tmp_new_mcqs`;
CREATE TEMPORARY TABLE `tmp_new_mcqs` LIKE `mcqs`;
INSERT INTO `tmp_new_mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`) VALUES
(@ee1, 'Kirchhoff''s current law is based on conservation of:', '["Momentum", "Mass", "Charge", "Energy"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'The sum of currents entering a node equals the sum leaving.', NOW(), NOW()),
(@ee1, 'Kirchhoff''s voltage law is based on conservation of:', '["Charge", "Momentum", "Energy", "Flux"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'The sum of voltages around a closed loop is zero.', NOW(), NOW()),
(@ee1, 'Thevenin''s theorem replaces a network with:', '["A capacitor", "A single resistor", "A voltage source in series with a resistance", "A current source in parallel with a resistance"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Norton''s theorem uses a current source in parallel.', NOW(), NOW()),
(@ee1, 'Maximum power is transferred to a load when the load resistance equals the:', '["Twice the source resistance", "Zero", "Source (Thevenin) resistance", "Infinity"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Efficiency is then 50%.', NOW(), NOW()),
(@ee1, 'The superposition theorem applies to:', '["Non-linear circuits only", "Linear circuits", "Power calculations directly", "Only DC magnetic circuits"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Power is not linear and cannot be superposed.', NOW(), NOW()),
(@ee1, 'The resistance of a conductor is:', '["Independent of material", "Independent of length", "Directly proportional to length and inversely proportional to area", "Proportional to area"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'R = ρL/A.', NOW(), NOW()),
(@ee1, 'The resistance of metals generally:', '["Becomes zero at room temperature", "Decreases with temperature", "Increases with temperature", "Is unaffected by temperature"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Semiconductors decrease in resistance with temperature.', NOW(), NOW()),
(@ee1, 'The unit of resistivity is:', '["Ohm per metre", "Ohm-metre", "Siemens", "Ohm"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Conductivity is in siemens per metre.', NOW(), NOW()),
(@ee1, 'The colour code band colours black, brown, red stand for:', '["1, 2, 3", "0, 2, 4", "2, 1, 0", "0, 1, 2"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Orange is 3, yellow 4, green 5.', NOW(), NOW()),
(@ee1, 'In a series RLC circuit at resonance:', '["Current is minimum", "Impedance is maximum", "Impedance is minimum and equals R", "Power factor is zero"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'XL = XC at resonance.', NOW(), NOW()),
(@ee1, 'The resonant frequency of an LC circuit is:', '["1/(LC)", "1/(2π√LC)", "√(L/C)", "2π√LC"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It is the same for series and ideal parallel circuits.', NOW(), NOW()),
(@ee1, 'In a purely inductive AC circuit, current:', '["Lags by 180°", "Is in phase with voltage", "Lags voltage by 90°", "Leads voltage by 90°"]', 2, 'Electrical & Telecom Engineering', 'Medium', '"ELI the ICE man".', NOW(), NOW()),
(@ee1, 'In a purely capacitive AC circuit, current:', '["Is zero", "Is in phase", "Lags voltage by 90°", "Leads voltage by 90°"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Capacitive reactance XC = 1/(2πfC).', NOW(), NOW()),
(@ee1, 'Power factor is defined as:', '["tan φ", "Reactive power ÷ real power", "sin φ", "cos φ, the ratio of real power to apparent power"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'A low power factor increases current and losses.', NOW(), NOW()),
(@ee1, 'Power factor can be improved by connecting:', '["Fuses", "Capacitors in parallel with inductive loads", "Inductors in parallel", "Resistors in series"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Synchronous condensers are also used.', NOW(), NOW()),
(@ee1, 'The unit of reactive power is:', '["Joule", "Watt", "VAR", "VA"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Apparent power is in VA.', NOW(), NOW()),
(@ee1, 'In a balanced three-phase star connection, line voltage equals:', '["√3 x phase voltage", "3 x phase voltage", "Phase voltage ÷ √3", "Phase voltage"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Line current equals phase current.', NOW(), NOW()),
(@ee1, 'In a delta connection, line current equals:', '["3 x phase current", "Phase current", "√3 x phase current", "Zero"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Line voltage equals phase voltage.', NOW(), NOW()),
(@ee1, 'Total power in a balanced three-phase system is:', '["VL IL", "3 VL IL", "√3 VL IL cos φ", "VL IL cos φ"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'VL and IL are line values.', NOW(), NOW()),
(@ee1, 'The standard domestic supply voltage in Pakistan is:', '["110 V, 60 Hz", "120 V, 50 Hz", "230 V (nominal 220 V), 50 Hz", "400 V, 60 Hz"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Three-phase supply is 400 V line-to-line.', NOW(), NOW()),
(@ee1, 'The RMS value of a sinusoidal voltage is:', '["Twice the peak", "Peak value ÷ √2", "Peak ÷ 2", "Peak value x √2"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It equals the DC value producing the same heating.', NOW(), NOW()),
(@ee1, 'The average value of a full sine wave over one complete cycle is:', '["Peak ÷ √2", "Zero", "0.637 x peak", "Peak"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Over half a cycle it is 0.637 x peak.', NOW(), NOW()),
(@ee1, 'Form factor of a sine wave is about:', '["1.11", "1.414", "0.707", "2"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Form factor = RMS ÷ average.', NOW(), NOW()),
(@ee1, 'Faraday''s law of electromagnetic induction states that induced emf is proportional to the:', '["Rate of change of magnetic flux linkage", "Resistance", "Current", "Magnetic flux itself"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'e = -N dΦ/dt.', NOW(), NOW()),
(@ee1, 'Lenz''s law states that the induced current:', '["Opposes the change producing it", "Is always zero", "Aids the change", "Has no direction"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It explains the negative sign in Faraday''s law.', NOW(), NOW()),
(@ee1, 'The unit of magnetic flux is the:', '["Weber", "Tesla", "Gauss", "Henry"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Flux density is in tesla.', NOW(), NOW()),
(@ee1, 'The unit of inductance is the:', '["Ohm", "Henry", "Farad", "Weber"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Capacitance is in farads.', NOW(), NOW()),
(@ee1, 'Energy stored in an inductor is:', '["½LI²", "½CV²", "LI", "LI²"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Energy in a capacitor is ½CV².', NOW(), NOW()),
(@ee1, 'The time constant of an RC circuit is:', '["1/RC", "RC", "R/C", "C/R"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It is the time to reach about 63% of the final value.', NOW(), NOW()),
(@ee1, 'The time constant of an RL circuit is:', '["LR", "1/LR", "L/R", "R/L"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'The current reaches 63% of its final value in one time constant.', NOW(), NOW()),
(@ee1, 'Hysteresis loss in a magnetic core depends on:', '["The area of the B-H loop and frequency", "Only temperature", "Only resistance", "Only voltage"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Silicon steel reduces hysteresis loss.', NOW(), NOW()),
(@ee1, 'Eddy current losses in transformer cores are reduced by:', '["Removing insulation", "Using thin laminations", "Using a solid core", "Increasing frequency"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Losses are proportional to lamination thickness squared.', NOW(), NOW()),
(@ee1, 'A transformer works on the principle of:', '["Mutual induction", "Thermionic emission", "Self-induction only", "Electrostatic induction"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It requires AC.', NOW(), NOW()),
(@ee1, 'The copper losses of a transformer vary with:', '["They are constant", "The square of load current", "Voltage only", "Frequency only"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Iron losses are nearly constant.', NOW(), NOW()),
(@ee1, 'Maximum efficiency of a transformer occurs when:', '["Copper losses equal iron losses", "Iron losses are zero", "Copper losses are zero", "Load is zero"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'This often occurs at 50–75% load in distribution transformers.', NOW(), NOW()),
(@ee1, 'The open-circuit test on a transformer measures:', '["Winding resistance only", "Core (iron) losses", "Copper losses", "Insulation strength"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It is done at rated voltage on the LV side.', NOW(), NOW()),
(@ee1, 'The short-circuit test on a transformer measures:', '["Copper losses and equivalent impedance", "Insulation", "Iron losses", "Turns ratio"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It is done at reduced voltage with rated current.', NOW(), NOW()),
(@ee1, 'Transformer oil serves to:', '["Increase losses", "Insulate and cool the windings", "Conduct current", "Lubricate the core"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It must be kept dry.', NOW(), NOW()),
(@ee1, 'A Buchholz relay protects:', '["Generators against overspeed", "Oil-immersed transformers against internal faults", "Lines against lightning", "Motors against overload only"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It detects gas accumulation.', NOW(), NOW()),
(@ee1, 'The speed of a DC shunt motor is nearly:', '["Highly variable", "Infinite at full load", "Zero at no load", "Constant with load"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It suits constant-speed drives.', NOW(), NOW()),
(@ee1, 'A DC series motor should never be started:', '["With a starter", "With load", "At low voltage", "Without load"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It may run to dangerously high speed at no load.', NOW(), NOW()),
(@ee1, 'DC series motors are traditionally used for:', '["Traction because of high starting torque", "Precision drives", "Clocks", "Constant-speed fans"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Older electric locomotives used them.', NOW(), NOW()),
(@ee1, 'Back emf in a DC motor:', '["Increases current", "Aids the applied voltage", "Is zero at full speed", "Opposes the applied voltage"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Eb = V - IaRa.', NOW(), NOW()),
(@ee1, 'A commutator in a DC machine:', '["Converts AC induced in the armature to DC at the terminals", "Cools the machine", "Converts DC to AC in the supply", "Measures speed"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Brushes ride on the commutator.', NOW(), NOW()),
(@ee1, 'The most widely used motor in industry is the:', '["Synchronous motor", "Three-phase squirrel cage induction motor", "DC series motor", "Stepper motor"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It is rugged, cheap and low-maintenance.', NOW(), NOW()),
(@ee1, 'An induction motor can never run at:', '["Synchronous speed", "Below synchronous speed", "Any speed", "Half speed"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Slip is needed to induce rotor current.', NOW(), NOW()),
(@ee1, 'The direction of rotation of a three-phase induction motor can be reversed by:', '["Changing frequency", "Reversing all three phases", "Interchanging any two supply phases", "Reducing voltage"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'This reverses the rotating field.', NOW(), NOW()),
(@ee1, 'Star-delta starters are used to:', '["Brake motors", "Improve power factor", "Increase starting torque", "Reduce starting current of induction motors"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Starting voltage per phase is reduced by √3.', NOW(), NOW()),
(@ee1, 'A synchronous motor runs at:', '["Synchronous speed only", "Below synchronous speed", "Variable speed with load", "Zero speed"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It is not self-starting.', NOW(), NOW()),
(@ee1, 'An over-excited synchronous motor operates at:', '["Leading power factor", "Lagging power factor", "Zero power factor always", "Unity only"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It can improve system power factor.', NOW(), NOW()),
(@ee1, 'An alternator is a:', '["Transformer", "Synchronous generator producing AC", "DC generator", "Induction motor"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Large power stations use alternators.', NOW(), NOW()),
(@ee1, 'The frequency of an alternator is given by:', '["f = 120N/P", "f = PN/120", "f = N/P", "f = P/N"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'P = poles, N = speed in rpm.', NOW(), NOW()),
(@ee1, 'A single-phase induction motor needs an auxiliary winding or capacitor because:', '["It cannot carry load", "It runs too fast", "It is not self-starting", "It needs DC"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'A single winding produces a pulsating field.', NOW(), NOW()),
(@ee1, 'A stepper motor is used where:', '["Constant speed drives are needed only", "Precise position control is required", "Only for fans", "Very high power is needed"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It moves in discrete steps.', NOW(), NOW()),
(@ee1, 'A VFD (variable frequency drive) controls motor speed by varying:', '["Number of poles physically", "Supply frequency and voltage", "Only resistance", "Load only"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It saves energy in pumps and fans.', NOW(), NOW()),
(@ee1, 'Pakistan''s national electricity transmission company is:', '["PEPCO only", "WAPDA only", "NTDC (National Transmission and Despatch Company)", "K-Electric only"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It operates 500 kV and 220 kV networks.', NOW(), NOW()),
(@ee1, 'The highest transmission voltage commonly used in Pakistan''s AC grid is:', '["66 kV", "500 kV", "11 kV", "132 kV"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'The Matiari–Lahore HVDC line operates at ±660 kV.', NOW(), NOW()),
(@ee1, 'Electricity is transmitted at high voltage to:', '["Reduce line losses (I²R)", "Increase current", "Make it safer for homes", "Increase losses"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'For the same power, higher voltage means lower current.', NOW(), NOW()),
(@ee1, 'Ferranti effect is:', '["Receiving-end voltage exceeding sending-end voltage on lightly loaded long lines", "Voltage drop under load", "Corona discharge", "Lightning"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It is caused by line capacitance.', NOW(), NOW()),
(@ee1, 'Corona in transmission lines is:', '["Insulator breakdown", "Conductor sag", "Earth fault", "Ionisation of air around conductors at high voltage"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It causes power loss and radio interference.', NOW(), NOW()),
(@ee1, 'Bundled conductors in EHV lines are used to reduce:', '["Insulator size", "Corona loss and line reactance", "Sag", "Weight"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'They increase effective conductor diameter.', NOW(), NOW()),
(@ee1, 'ACSR conductor stands for:', '["Aluminium Coated Steel Rod", "All Copper Stranded Rod", "Aluminium Conductor Steel Reinforced", "Alloy Conductor Solid Round"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'The steel core provides strength.', NOW(), NOW()),
(@ee1, 'Suspension insulators are used for line voltages above about:', '["1 kV", "33 kV", "440 V", "11 V"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Pin insulators are used at lower voltages.', NOW(), NOW()),
(@ee1, 'String efficiency of suspension insulators is improved by using a:', '["Larger conductor", "Guard ring", "Higher tower", "Shorter string"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It equalises voltage distribution across discs.', NOW(), NOW()),
(@ee1, 'A circuit breaker differs from a fuse because it:', '["Cannot interrupt fault current", "Melts on fault", "Works only on DC", "Can be reset and reused"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Fuses must be replaced after operating.', NOW(), NOW()),
(@ee1, 'SF₆ circuit breakers use:', '["Sulphur hexafluoride gas for arc quenching", "Oil", "Air at atmospheric pressure", "Vacuum only"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'SF₆ has excellent dielectric properties.', NOW(), NOW()),
(@ee1, 'A miniature circuit breaker (MCB) protects against:', '["Low voltage", "Lightning", "Overload and short circuit", "Earth leakage only"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'An RCD/ELCB protects against earth leakage.', NOW(), NOW()),
(@ee1, 'A residual current device (RCD) trips when:', '["Current is exactly balanced", "There is an imbalance between live and neutral currents", "Voltage is low", "Load is light"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It protects people from electric shock.', NOW(), NOW()),
(@ee1, 'A differential relay is mainly used to protect:', '["Batteries", "Street lights", "Small motors only", "Transformers and generators"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It compares currents entering and leaving the zone.', NOW(), NOW()),
(@ee1, 'Distance (impedance) relays are mainly used to protect:', '["Transmission lines", "Motors", "Transformers only", "Capacitors"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'They measure impedance to the fault.', NOW(), NOW()),
(@ee1, 'A lightning arrester protects equipment by:', '["Increasing voltage", "Storing charge", "Diverting surge current to earth", "Blocking all current"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Metal-oxide arresters are common.', NOW(), NOW()),
(@ee1, 'The purpose of earthing (grounding) is to:', '["Increase voltage", "Provide a safe path for fault current and protect people", "Save energy", "Reduce resistance of the load"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It also stabilises system voltage.', NOW(), NOW()),
(@ee1, 'Earth resistance of a substation should be kept:', '["As low as possible (typically below 1 ohm for large substations)", "Exactly 50 ohms", "Infinite", "Above 100 ohms"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Low resistance ensures fault clearing.', NOW(), NOW()),
(@ee1, 'A per-unit system is used in power systems to:', '["Measure current only", "Measure frequency", "Simplify calculations across voltage levels", "Increase voltage"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Quantities are expressed as fractions of base values.', NOW(), NOW()),
(@ee1, 'A symmetrical fault in a power system is a:', '["Line-to-line fault", "Three-phase fault", "Single line-to-ground fault", "Open circuit"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It is rare but most severe.', NOW(), NOW()),
(@ee1, 'The most common fault in power systems is the:', '["Line-to-line fault", "Three-phase fault", "Single line-to-ground fault", "Double line-to-ground fault"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It accounts for about 70–80% of faults.', NOW(), NOW()),
(@ee1, 'Load flow (power flow) studies are used to find:', '["Voltages, currents and power flows in a network under normal conditions", "Insulator sizes", "Lightning paths", "Only fault currents"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Newton-Raphson and Gauss-Seidel methods are used.', NOW(), NOW()),
(@ee1, 'Spinning reserve is:', '["Generating capacity running but not loaded, ready to take load", "Batteries in homes", "Spare transformers", "Stored fuel"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It handles sudden generation loss.', NOW(), NOW()),
(@ee1, 'Load factor is the ratio of:', '["Average load to maximum demand", "Maximum demand to connected load", "Peak to average", "Energy to time"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'A high load factor improves plant utilisation.', NOW(), NOW()),
(@ee1, 'Diversity factor is:', '["Average ÷ peak", "Peak ÷ connected load", "Always less than 1", "Sum of individual maximum demands ÷ maximum demand of the whole system"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It is always 1 or more.', NOW(), NOW()),
(@ee1, 'Tarbela, Mangla and Ghazi Barotha are:', '["Hydropower stations", "Coal plants", "Nuclear plants", "Wind farms"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Tarbela is Pakistan''s largest hydropower station.', NOW(), NOW()),
(@ee1, 'Pakistan''s coal-fired power plants at Thar use:', '["Uranium", "Imported anthracite only", "Local lignite coal", "Natural gas"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Thar coalfield is in Sindh.', NOW(), NOW()),
(@ee1, 'A semiconductor''s conductivity:', '["Decreases with temperature", "Is constant", "Increases with temperature", "Is infinite"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'More electron-hole pairs form at higher temperature.', NOW(), NOW()),
(@ee1, 'An n-type semiconductor is produced by doping with:', '["Pentavalent impurities such as phosphorus", "Oxygen", "Copper", "Trivalent impurities such as boron"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Electrons are the majority carriers.', NOW(), NOW()),
(@ee1, 'A p-type semiconductor is produced by doping with:', '["Trivalent impurities such as boron", "Gold", "Pentavalent impurities", "Nitrogen"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Holes are the majority carriers.', NOW(), NOW()),
(@ee1, 'The forward voltage drop of a silicon diode is about:', '["5 V", "0.3 V", "0.7 V", "1.5 V"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Germanium diodes drop about 0.3 V.', NOW(), NOW()),
(@ee1, 'A Zener diode is mainly used as a:', '["Rectifier only", "Voltage regulator", "Amplifier", "Oscillator"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It operates in reverse breakdown.', NOW(), NOW()),
(@ee1, 'A bridge rectifier uses:', '["Four diodes", "One diode", "Six diodes", "Two diodes"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It gives full-wave rectification without a centre-tapped transformer.', NOW(), NOW()),
(@ee1, 'The ripple frequency of a full-wave rectifier on 50 Hz supply is:', '["50 Hz", "100 Hz", "150 Hz", "25 Hz"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Half-wave rectifier ripple is 50 Hz.', NOW(), NOW()),
(@ee1, 'A filter capacitor in a power supply:', '["Converts DC to AC", "Smooths the rectified output", "Increases ripple", "Amplifies voltage"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Larger capacitance gives less ripple.', NOW(), NOW()),
(@ee1, 'A BJT has three terminals:', '["Emitter, base and collector", "Input, output and ground", "Anode, cathode and gate", "Source, gate and drain"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'FETs have source, gate and drain.', NOW(), NOW()),
(@ee1, 'In a BJT, the relation between currents is:', '["IC = IB + IE", "IB = IC + IE", "IE = IC - IB", "IE = IB + IC"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'β = IC/IB.', NOW(), NOW()),
(@ee1, 'The common-emitter configuration provides:', '["No voltage gain", "No current gain", "Both voltage and current gain with phase inversion", "Unity gain"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It is the most widely used amplifier configuration.', NOW(), NOW()),
(@ee1, 'A MOSFET is controlled by:', '["Gate voltage", "Light only", "Collector current", "Base current"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It has very high input impedance.', NOW(), NOW()),
(@ee1, 'A thyristor (SCR) is turned on by:', '["Removing the anode", "Reverse voltage", "A gate pulse when forward biased", "Magnetic field"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It turns off when current falls below holding current.', NOW(), NOW()),
(@ee1, 'An inverter converts:', '["AC into AC at same frequency", "AC into DC", "DC into AC", "DC into DC"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'UPS systems use inverters.', NOW(), NOW()),
(@ee1, 'A chopper converts:', '["DC into AC", "AC into DC", "AC into AC", "Fixed DC into variable DC"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It is used in DC motor speed control.', NOW(), NOW()),
(@ee1, 'An operational amplifier ideally has:', '["Zero input impedance", "Infinite output impedance", "Unity gain only", "Infinite input impedance and infinite open-loop gain"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Practical op-amps approach these ideals.', NOW(), NOW()),
(@ee1, 'The gain of an inverting op-amp amplifier is:', '["Rf x Rin", "Rin/Rf", "1 + Rf/Rin", "-Rf/Rin"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'The minus sign shows phase inversion.', NOW(), NOW()),
(@ee1, 'The gain of a non-inverting op-amp amplifier is:', '["Rf/Rin", "-Rf/Rin", "Rin/Rf", "1 + Rf/Rin"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'A voltage follower has gain 1.', NOW(), NOW()),
(@ee1, 'Negative feedback in amplifiers:', '["Reduces bandwidth", "Reduces gain but improves stability and bandwidth", "Increases gain", "Causes oscillation"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It also reduces distortion.', NOW(), NOW()),
(@ee1, 'Positive feedback with loop gain of one and zero phase shift produces:', '["Amplification only", "Oscillation", "Attenuation", "Rectification"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'This is the Barkhausen criterion.', NOW(), NOW()),
(@ee1, 'A NAND gate outputs 0 only when:', '["All inputs are 0", "Any input is 1", "Any input is 0", "All inputs are 1"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'NAND is a universal gate.', NOW(), NOW()),
(@ee1, 'The universal logic gates are:', '["NOT and XOR", "NAND and NOR", "XOR and XNOR", "AND and OR"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Any logic function can be built using them.', NOW(), NOW()),
(@ee1, 'An XOR gate outputs 1 when:', '["Both inputs are 1", "Both inputs are 0", "All inputs are equal", "The inputs are different"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'XNOR outputs 1 when inputs are equal.', NOW(), NOW()),
(@ee1, 'A flip-flop is a:', '["Bistable memory element storing one bit", "Combinational circuit", "Oscillator only", "Amplifier"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'D, JK, T and SR are types.', NOW(), NOW()),
(@ee1, 'A multiplexer:', '["Stores data", "Adds numbers", "Splits one input to many outputs", "Selects one of many inputs to a single output"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'A demultiplexer does the reverse.', NOW(), NOW()),
(@ee1, 'The binary number 1010 equals decimal:', '["12", "10", "5", "8"]', 1, 'Electrical & Telecom Engineering', 'Medium', '1x8 + 0x4 + 1x2 + 0x1 = 10.', NOW(), NOW()),
(@ee1, 'An ADC converts:', '["AC into DC", "Digital into analogue", "DC into AC", "Analogue signals into digital form"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Resolution depends on the number of bits.', NOW(), NOW()),
(@ee1, 'A microcontroller differs from a microprocessor in that it:', '["Is used only in PCs", "Has no CPU", "Cannot be programmed", "Has memory and I/O peripherals on the same chip"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Arduino uses microcontrollers.', NOW(), NOW()),
(@ee1, 'A PLC (Programmable Logic Controller) is widely used for:', '["Word processing", "Mobile phones", "Industrial automation and control", "Television broadcasting"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Ladder logic is a common PLC language.', NOW(), NOW()),
(@ee1, 'Amplitude modulation (AM) varies the:', '["Amplitude of the carrier in proportion to the message", "Phase only", "Pulse width", "Frequency of the carrier"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'AM is simple but noise-prone.', NOW(), NOW()),
(@ee1, 'Frequency modulation (FM) varies the:', '["Pulse position", "Amplitude", "Power supply", "Frequency of the carrier"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'FM is less affected by noise.', NOW(), NOW()),
(@ee1, 'FM radio broadcasts in Pakistan use the band:', '["1–2 GHz", "530–1,600 kHz", "88–108 MHz", "3–30 MHz"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Medium-wave AM uses about 530–1,600 kHz.', NOW(), NOW()),
(@ee1, 'The bandwidth required for a standard AM broadcast signal is:', '["Equal to the carrier frequency", "Half the modulating frequency", "Zero", "Twice the highest modulating frequency"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Two sidebands carry the information.', NOW(), NOW()),
(@ee1, 'The Nyquist sampling theorem states that the sampling rate must be at least:', '["Half the highest frequency", "Equal to the highest frequency", "Ten times the lowest frequency", "Twice the highest signal frequency"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Undersampling causes aliasing.', NOW(), NOW()),
(@ee1, 'PCM stands for:', '["Phase Carrier Modulation", "Pulse Count Measurement", "Pulse Code Modulation", "Power Control Module"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Telephone voice is sampled at 8 kHz.', NOW(), NOW()),
(@ee1, 'Standard digital telephone voice channel rate is:', '["1 Mbps", "64 kbps", "8 kbps", "2 Mbps"]', 1, 'Electrical & Telecom Engineering', 'Medium', '8,000 samples x 8 bits.', NOW(), NOW()),
(@ee1, 'An E1 digital transmission link carries:', '["1.544 Mbps", "2.048 Mbps (30 voice channels)", "64 kbps", "10 Gbps"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'T1 (1.544 Mbps) is used in North America.', NOW(), NOW()),
(@ee1, 'Shannon''s theorem gives the maximum channel capacity as:', '["C = B log₂(1 + S/N)", "C = 2B", "C = B/N", "C = S/N"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'B is bandwidth and S/N is signal-to-noise ratio.', NOW(), NOW()),
(@ee1, 'Optical fibre communication works on the principle of:', '["Refraction only", "Total internal reflection", "Diffraction", "Polarisation"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It offers huge bandwidth and low loss.', NOW(), NOW()),
(@ee1, 'Single-mode optical fibre has a core diameter of about:', '["100 µm", "1 mm", "50–62.5 µm", "8–10 µm"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Multimode fibres have larger cores.', NOW(), NOW()),
(@ee1, 'Single-mode fibre is preferred for long distances because it has:', '["Very low dispersion", "Cheaper connectors", "Higher attenuation", "Larger core"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It allows only one propagation mode.', NOW(), NOW()),
(@ee1, 'The low-loss window commonly used in long-haul optical fibre is around:', '["850 nm", "10,000 nm", "1,550 nm", "400 nm"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Attenuation is about 0.2 dB/km.', NOW(), NOW()),
(@ee1, 'An OTDR is used to:', '["Test batteries", "Measure voltage", "Locate faults and measure loss along optical fibres", "Measure antenna gain"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'OTDR = Optical Time Domain Reflectometer.', NOW(), NOW()),
(@ee1, 'A dipole antenna''s total length at resonance is approximately:', '["Half a wavelength", "Quarter wavelength", "One wavelength", "Two wavelengths"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'A monopole is about a quarter wavelength.', NOW(), NOW()),
(@ee1, 'Antenna gain is expressed in:', '["dBi (relative to an isotropic radiator)", "Ohms", "Hertz", "Watts"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'dBd is relative to a dipole.', NOW(), NOW()),
(@ee1, 'A Yagi-Uda antenna is:', '["A loop antenna only", "A dish antenna", "A directional antenna with driven element, reflector and directors", "An omnidirectional antenna"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It is used for TV reception.', NOW(), NOW()),
(@ee1, 'Parabolic dish antennas are used for:', '["Low frequency navigation", "Microwave and satellite links", "Medium-wave radio", "AM broadcasting"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'They provide high gain and narrow beams.', NOW(), NOW()),
(@ee1, 'Microwave links require:', '["No alignment", "Ground-wave propagation", "Sky-wave reflection", "Line-of-sight between antennas"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Fresnel zone clearance is also needed.', NOW(), NOW()),
(@ee1, 'Sky-wave propagation using ionospheric reflection is used mainly in the:', '["Microwave band", "Optical band", "HF (3–30 MHz) band", "VHF band"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It allows long-distance shortwave communication.', NOW(), NOW()),
(@ee1, 'Ground-wave propagation is mainly used at:', '["Optical frequencies", "UHF only", "Microwave frequencies", "Low and medium frequencies"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Medium-wave AM broadcasting uses it.', NOW(), NOW()),
(@ee1, 'Geostationary satellites orbit at about:', '["500 km", "35,786 km above the equator", "384,000 km", "2,000 km"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'They appear stationary from Earth.', NOW(), NOW()),
(@ee1, 'Pakistan''s communication satellite PakSat-MM1 was launched in:', '["2011", "2018", "2005", "2024"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It was launched from China in May 2024.', NOW(), NOW()),
(@ee1, 'Pakistan''s first communication satellite PAKSAT-1R was launched in:', '["2018", "2011", "1990", "2001"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It was launched from China.', NOW(), NOW()),
(@ee1, 'The uplink frequency in a satellite link is usually:', '["Equal", "Lower than the downlink", "Zero", "Higher than the downlink frequency"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'For C-band, about 6 GHz up and 4 GHz down.', NOW(), NOW()),
(@ee1, 'The regulator of telecommunications in Pakistan is the:', '["NEPRA", "Pakistan Telecommunication Authority (PTA)", "PEMRA", "PEC"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It was established under the Telecom Reorganisation Act 1996.', NOW(), NOW()),
(@ee1, 'The regulator of electric power in Pakistan is:', '["NEPRA", "PEMRA", "OGRA", "PTA"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'NEPRA = National Electric Power Regulatory Authority.', NOW(), NOW()),
(@ee1, 'GSM stands for:', '["General Signal Mode", "Global System for Mobile communications", "Global Satellite Module", "Ground Station Management"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It is the 2G standard.', NOW(), NOW()),
(@ee1, 'In Pakistan, 4G LTE services were launched in:', '["2020", "2008", "2004", "2014"]', 3, 'Electrical & Telecom Engineering', 'Medium', '3G/4G spectrum was auctioned in 2014.', NOW(), NOW()),
(@ee1, 'LTE uses which modulation/access scheme in the downlink?', '["CDMA only", "TDMA only", "OFDMA", "FDMA only"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'SC-FDMA is used in the uplink.', NOW(), NOW()),
(@ee1, 'Cellular networks reuse frequencies by dividing an area into:', '["Squares", "Rings", "Districts", "Cells"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Frequency reuse increases capacity.', NOW(), NOW()),
(@ee1, 'Handover in mobile networks means:', '["Charging the battery", "Transferring an ongoing call from one cell to another", "Ending a call", "Registering a SIM"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It allows mobility.', NOW(), NOW()),
(@ee1, 'GSM-R is used in:', '["Aviation", "Maritime", "Railway communication systems", "Military radar"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It supports train control and voice.', NOW(), NOW()),
(@ee1, 'Railway signalling is mainly used to:', '["Ensure safe separation of trains", "Power locomotives", "Sell tickets", "Provide lighting"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It prevents collisions.', NOW(), NOW()),
(@ee1, 'Interlocking in railway signalling means:', '["Locking passenger doors", "Signals and points are mechanically or electrically linked to prevent conflicting movements", "Joining rails", "Coupling of wagons"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It is a fundamental safety principle.', NOW(), NOW()),
(@ee1, 'A track circuit detects:', '["Temperature", "Rail wear", "The presence of a train on a section of track", "Train speed only"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'The train''s axles short-circuit the rails.', NOW(), NOW()),
(@ee1, 'Axle counters detect:', '["Passenger numbers", "Fuel levels", "Trains by counting axles entering and leaving a section", "Speed only"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'They are used where track circuits are unreliable.', NOW(), NOW()),
(@ee1, 'Absolute block system means:', '["Trains run without drivers", "No signals are used", "Only one train is allowed in a block section at a time", "Any number of trains may enter"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It is the basis of railway safety.', NOW(), NOW()),
(@ee1, 'A distant signal gives:', '["Platform information", "Advance warning of the aspect of the next stop signal", "Final stop command", "Speed limit only"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It allows drivers to slow down in time.', NOW(), NOW()),
(@ee1, 'In colour-light signals, a red aspect means:', '["Caution", "Proceed at full speed", "Stop", "Proceed"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Yellow means caution; green means proceed.', NOW(), NOW()),
(@ee1, 'A double yellow aspect typically indicates:', '["Preliminary caution; next signal is showing single yellow", "Stop", "Shunting", "Clear"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It is used in four-aspect signalling.', NOW(), NOW()),
(@ee1, 'Fail-safe design in signalling means:', '["Signals fail often", "No backup exists", "Any failure results in the safest state (e.g. red signal)", "Failures go unnoticed"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It is a core railway principle.', NOW(), NOW()),
(@ee1, 'Electronic interlocking replaces relay interlocking with:', '["Mechanical levers", "Telephone only", "Manual flags", "Computer-based systems"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It is easier to modify and maintain.', NOW(), NOW()),
(@ee1, 'Automatic Train Protection (ATP) systems:', '["Provide Wi-Fi", "Sell tickets", "Light stations", "Automatically apply brakes if a train exceeds limits or passes a red signal"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'They reduce human error.', NOW(), NOW()),
(@ee1, 'ETCS stands for:', '["Electric Train Coupling System", "Emergency Track Control Signal", "European Train Control System", "Electronic Ticketing and Control System"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It is part of ERTMS.', NOW(), NOW()),
(@ee1, 'Level crossings are protected by:', '["Gates, barriers, warning lights and bells", "Nothing", "Only speed bumps", "Only police"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Unmanned crossings are a major safety risk in Pakistan.', NOW(), NOW()),
(@ee1, 'A relay used in railway signalling is designed to be:', '["Fail-safe, dropping to the safe state on failure", "Manually reset only", "Unprotected", "Always energised regardless of conditions"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Gravity-operated contacts are common.', NOW(), NOW()),
(@ee1, 'Point machines in railways are used to:', '["Issue tickets", "Measure train speed", "Move and lock switch blades", "Generate electricity"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'They can be electric or electro-hydraulic.', NOW(), NOW()),
(@ee1, 'Block instruments are used to:', '["Control air brakes", "Count passengers", "Measure rail temperature", "Communicate block section status between stations"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Tokenless block uses electrical instruments.', NOW(), NOW()),
(@ee1, 'Pakistan Railways operates its trains mainly on:', '["Standard gauge", "Narrow gauge only", "Metre gauge only", "Broad gauge lines"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'The main lines ML-1, ML-2 and ML-3 are broad gauge.', NOW(), NOW()),
(@ee1, 'An oscilloscope is used to:', '["Measure insulation", "Measure resistance only", "Measure light", "Display and analyse voltage waveforms"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It shows signals against time.', NOW(), NOW()),
(@ee1, 'A megger is used to measure:', '["Frequency", "Current", "Low resistance", "Insulation resistance"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It applies high DC voltage (e.g. 500–5,000 V).', NOW(), NOW()),
(@ee1, 'A multimeter can measure:', '["Voltage, current and resistance", "Only temperature", "Only frequency", "Only power"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Digital multimeters are standard tools.', NOW(), NOW()),
(@ee1, 'A wattmeter measures:', '["Real power", "Reactive power only", "Energy over time", "Apparent power"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'An energy meter measures kWh.', NOW(), NOW()),
(@ee1, 'The two-wattmeter method is used to measure:', '["Frequency", "Resistance", "Single-phase energy", "Three-phase power"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It works for balanced and unbalanced loads (three-wire).', NOW(), NOW()),
(@ee1, 'A current transformer (CT) is used to:', '["Store charge", "Step up voltage", "Supply power to homes", "Step down large currents for measurement and protection"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Its secondary must never be open-circuited while energised.', NOW(), NOW()),
(@ee1, 'A potential transformer (PT) is used to:', '["Step up current", "Step down high voltages for measurement", "Measure resistance", "Filter harmonics"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Standard secondary voltage is 110 V.', NOW(), NOW()),
(@ee1, 'A Wheatstone bridge is used to measure:', '["Capacitance only", "Voltage", "Inductance only", "Unknown resistance accurately"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'At balance, R1/R2 = R3/R4.', NOW(), NOW()),
(@ee1, 'A Kelvin double bridge is used to measure:', '["Very low resistances", "Frequency", "Capacitance", "High resistances"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It eliminates lead resistance effects.', NOW(), NOW()),
(@ee1, 'A thermocouple works on the:', '["Hall effect", "Piezoelectric effect", "Seebeck effect", "Peltier effect only"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It produces voltage from a temperature difference.', NOW(), NOW()),
(@ee1, 'An RTD measures temperature using:', '["Pressure", "Light intensity", "Change in resistance of a metal such as platinum", "Voltage from junctions"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'PT100 is a common RTD.', NOW(), NOW()),
(@ee1, 'A strain gauge works on the principle of:', '["Thermal expansion of liquids", "Change in resistance with deformation", "Change in capacitance only", "Magnetic induction"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It measures strain and force.', NOW(), NOW()),
(@ee1, 'An LVDT measures:', '["Sound", "Light", "Temperature", "Linear displacement"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'LVDT = Linear Variable Differential Transformer.', NOW(), NOW()),
(@ee1, 'Hall effect sensors detect:', '["Pressure", "Magnetic fields", "Humidity", "Temperature"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'They are used for speed and position sensing.', NOW(), NOW()),
(@ee1, 'A piezoelectric crystal produces voltage when:', '["Exposed to light", "Mechanical stress is applied", "Heated", "Placed in water"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Quartz is a common example.', NOW(), NOW()),
(@ee1, 'Lead-acid batteries have a nominal cell voltage of about:', '["2 V", "12 V", "3.7 V", "1.2 V"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'A 12 V battery has six cells.', NOW(), NOW()),
(@ee1, 'Lithium-ion cells have a nominal voltage of about:', '["2 V", "9 V", "3.6–3.7 V", "1.5 V"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'They have high energy density.', NOW(), NOW()),
(@ee1, 'Solar photovoltaic cells convert:', '["Wind into electricity", "Heat into electricity", "Chemical energy into electricity", "Light directly into electricity"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Most are made of silicon.', NOW(), NOW()),
(@ee1, 'Net metering allows consumers to:', '["Export surplus solar electricity to the grid and offset their bills", "Disconnect from the grid", "Avoid paying for meters", "Use free electricity"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'NEPRA introduced net metering regulations in 2015.', NOW(), NOW()),
(@ee1, 'Harmonics in power systems are caused mainly by:', '["Non-linear loads such as rectifiers and VFDs", "Incandescent lamps", "Transmission towers", "Resistive heaters"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'They cause overheating and interference.', NOW(), NOW()),
(@ee1, 'An uninterruptible power supply (UPS) provides:', '["Higher voltage always", "Backup power during supply failure", "Free energy", "Lightning protection only"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Batteries and inverters are used.', NOW(), NOW()),
(@ee1, 'Electric shock severity depends mainly on:', '["Frequency only", "Voltage colour", "Wire length", "Current through the body and its path"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Currents above about 30 mA can be dangerous.', NOW(), NOW()),
(@ee1, 'The first action when someone receives an electric shock is to:', '["Wait for help", "Switch off the supply or separate the person using non-conducting material", "Pull them with bare hands", "Pour water on them"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Then start CPR if needed.', NOW(), NOW()),
(@ee1, 'In Pakistan''s wiring colour code (IEC), the protective earth conductor is:', '["Blue", "Black", "Green-yellow", "Red"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'IEC: brown live, blue neutral.', NOW(), NOW()),
(@ee1, 'In IEC wiring colours, the neutral conductor is:', '["Green-yellow", "Brown", "Blue", "Red"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Older systems used black for neutral.', NOW(), NOW()),
(@ee1, 'A fuse is connected in the:', '["Live (phase) conductor", "Any conductor", "Neutral conductor", "Earth conductor"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Placing it in neutral leaves equipment live after it blows.', NOW(), NOW()),
(@ee1, 'A two-way switch is used to control a lamp from:', '["Three places", "Two different places", "No place", "One place only"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Staircases use two-way switching.', NOW(), NOW()),
(@ee1, 'The energy meter in homes measures:', '["Current only", "Voltage", "Electrical energy in kWh", "Power in kW only"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Bills are based on units (kWh).', NOW(), NOW()),
(@ee1, 'LED lamps are more efficient than incandescent lamps because they:', '["Use more power", "Last shorter", "Convert more electricity into light and less into heat", "Produce more heat"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'They use about 80% less energy.', NOW(), NOW()),
(@ee1, 'Luminous flux is measured in:', '["Candela", "Lumens", "Watts", "Lux"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Illuminance is measured in lux.', NOW(), NOW()),
(@ee1, 'Illuminance is measured in:', '["Lumens", "Candela", "Watts", "Lux (lumens per m²)"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Offices typically need about 300–500 lux.', NOW(), NOW()),
(@ee1, 'The skin effect in AC conductors causes:', '["Current to concentrate near the surface, increasing effective resistance", "Lower resistance", "No change", "Current to flow in the centre"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It increases with frequency.', NOW(), NOW()),
(@ee1, 'Superconductors have:', '["Constant resistance", "Negative resistance", "Very high resistance", "Zero electrical resistance below a critical temperature"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'They are used in MRI magnets.', NOW(), NOW()),
(@ee1, 'Dielectric strength of an insulating material is:', '["Its permittivity", "Its resistance", "Its thickness", "Maximum electric field it can withstand without breakdown"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It is measured in kV/mm.', NOW(), NOW()),
(@ee1, 'The permittivity of free space is about:', '["8.85 x 10⁻¹² F/m", "4π x 10⁻⁷ H/m", "1.6 x 10⁻¹⁹ C", "9 x 10⁹"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Permeability of free space is 4π x 10⁻⁷ H/m.', NOW(), NOW()),
(@ee1, 'Capacitors in series have a total capacitance:', '["Equal to the sum", "Less than the smallest individual capacitance", "Greater than the largest", "Equal to the average"]', 1, 'Electrical & Telecom Engineering', 'Medium', '1/C = 1/C₁ + 1/C₂ + ...', NOW(), NOW()),
(@ee1, 'Capacitors in parallel have a total capacitance equal to:', '["The product", "The smallest value", "The reciprocal sum", "The sum of individual capacitances"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'C = C₁ + C₂ + ...', NOW(), NOW()),
(@ee1, 'Inductors in series (no mutual coupling) add like:', '["Capacitors in parallel", "Resistors in series", "They cancel", "Capacitors in series"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'L = L₁ + L₂.', NOW(), NOW()),
(@ee1, 'A low-pass filter:', '["Blocks all frequencies", "Passes low frequencies and attenuates high frequencies", "Passes only high frequencies", "Amplifies all"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'An RC low-pass filter has cut-off fc = 1/(2πRC).', NOW(), NOW()),
(@ee1, 'A band-pass filter:', '["Passes only DC", "Rejects a narrow band only", "Passes all frequencies", "Passes a range of frequencies and rejects others"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Radio tuners use band-pass filters.', NOW(), NOW()),
(@ee1, 'Signal-to-noise ratio is usually expressed in:', '["Decibels", "Hertz", "Volts", "Watts"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Higher SNR means better signal quality.', NOW(), NOW()),
(@ee1, 'Attenuation of 3 dB corresponds to a power reduction of about:', '["One-quarter", "One-tenth", "Half", "Ninety per cent"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'A 10 dB loss reduces power to one-tenth.', NOW(), NOW()),
(@ee1, 'A balun is used to:', '["Amplify signals", "Match balanced and unbalanced lines", "Filter noise", "Rectify AC"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'For example, between a dipole and coaxial cable.', NOW(), NOW()),
(@ee1, 'Characteristic impedance of standard coaxial cable for TV is:', '["75 ohms", "50 ohms", "300 ohms", "600 ohms"]', 0, 'Electrical & Telecom Engineering', 'Medium', '50-ohm cable is used in radio and data equipment.', NOW(), NOW()),
(@ee1, 'VSWR of 1:1 indicates:', '["Open circuit", "Complete mismatch", "Perfect impedance matching", "Short circuit"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'High VSWR means reflected power.', NOW(), NOW()),
(@ee1, 'Twisted pair cables reduce:', '["Electromagnetic interference and crosstalk", "Bandwidth", "Cost only", "Length"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Cat-6 cables are twisted pair.', NOW(), NOW()),
(@ee1, 'The OSI model has how many layers?', '["5", "7", "9", "4"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'TCP/IP model has 4 layers.', NOW(), NOW()),
(@ee1, 'The OSI layer responsible for routing is the:', '["Transport layer", "Physical layer", "Network layer", "Data link layer"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'IP operates at the network layer.', NOW(), NOW()),
(@ee1, 'The device that forwards packets between different networks is a:', '["Repeater", "Router", "Modem only", "Hub"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Switches forward frames within a LAN.', NOW(), NOW()),
(@ee1, 'SCADA stands for:', '["Signal Control and Data Analysis", "Secure Communication and Data Access", "Supervisory Control and Data Acquisition", "System Control and Digital Automation"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It monitors and controls remote equipment such as substations.', NOW(), NOW()),
(@ee1, 'Telemetry means:', '["Data storage", "Voice calls", "Remote measurement and transmission of data", "Local measurement only"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'SCADA uses telemetry.', NOW(), NOW()),
(@ee1, 'A modem converts:', '["AC to DC", "DC to AC", "Light to sound", "Digital data to analogue signals and back"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Modem = modulator-demodulator.', NOW(), NOW()),
(@ee1, 'Bit error rate (BER) measures:', '["Power", "Bandwidth", "The fraction of bits received in error", "Voltage"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Lower BER means better link quality.', NOW(), NOW()),
(@ee1, 'Multiplexing allows:', '["Signals to be amplified", "Signals to be filtered", "Multiple signals to share one channel", "One signal to use many channels only"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'FDM, TDM and WDM are types.', NOW(), NOW()),
(@ee1, 'WDM is used in optical fibres to:', '["Convert light to electricity", "Split fibres", "Carry multiple wavelengths on one fibre", "Amplify light"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'DWDM can carry dozens of channels.', NOW(), NOW()),
(@ee1, 'EDFA is an:', '["Erbium-Doped Fibre Amplifier for optical signals", "Electric drive", "Electronic digital filter", "Earth fault detector"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It amplifies light directly without conversion.', NOW(), NOW()),
(@ee1, 'A radar system detects aircraft and ships using:', '["Radio waves reflected from objects to detect range and direction", "X-rays", "Sound waves", "Infrared only"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Range = c x time ÷ 2.', NOW(), NOW()),
(@ee1, 'The Doppler effect is used in radar to measure:', '["Target size only", "Temperature", "Target velocity", "Target colour"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Frequency shift depends on relative velocity.', NOW(), NOW()),
(@ee1, 'An electromagnetic wave consists of:', '["Only electric fields", "Mutually perpendicular electric and magnetic fields", "Sound and pressure", "Only magnetic fields"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It travels at the speed of light in vacuum.', NOW(), NOW()),
(@ee1, 'Ohm''s law is not valid for:', '["Metallic conductors at constant temperature", "Diodes and other non-linear devices", "Copper wires", "Resistors"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Their V-I curves are not straight lines.', NOW(), NOW()),
(@ee1, 'The power rating of a resistor indicates:', '["Its resistance", "Its tolerance", "The maximum power it can safely dissipate", "Its voltage"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'Exceeding it causes overheating.', NOW(), NOW()),
(@ee1, 'Electrical energy in joules equals:', '["Current x resistance", "Voltage ÷ current", "Charge ÷ time", "Power x time"]', 3, 'Electrical & Telecom Engineering', 'Medium', '1 kWh = 3.6 MJ.', NOW(), NOW()),
(@ee1, 'A battery''s capacity is commonly rated in:', '["Volts only", "Ohms", "Watts", "Ampere-hours (Ah)"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'A 100 Ah battery can supply 5 A for about 20 hours.', NOW(), NOW()),
(@ee1, 'In railway electrification, the overhead line supplying trains is called the:', '["Track circuit", "Third rail only", "Signal wire", "Catenary (overhead contact line)"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'A pantograph collects current from it.', NOW(), NOW()),
(@ee1, 'A pantograph on an electric train:', '["Collects current from the overhead wire", "Signals the driver", "Measures speed", "Applies brakes"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'It maintains contact with the catenary.', NOW(), NOW()),
(@ee1, '25 kV, 50 Hz AC is a common standard for:', '["Household supply", "Telephone lines", "Car batteries", "Main-line railway electrification"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It was also used on Pakistan''s Lahore–Khanewal line.', NOW(), NOW()),
(@ee1, 'Regenerative braking in electric trains:', '["Uses friction only", "Stops the engine", "Wastes energy as heat only", "Returns energy to the supply during braking"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'It improves energy efficiency.', NOW(), NOW()),
(@ee1, 'Traction motors in modern locomotives are mostly:', '["Three-phase AC induction motors with inverter control", "Stepper motors", "Single-phase motors", "DC shunt motors"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'AC traction offers lower maintenance.', NOW(), NOW()),
(@ee1, 'IEEE stands for:', '["International Energy and Electricity Establishment", "Institute of Electrical and Electronics Engineers", "Institute of Electronic and Energy Engineers", "International Electrical Engineering Exchange"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It publishes many technical standards.', NOW(), NOW()),
(@ee1, 'IEC stands for:', '["International Energy Council", "International Electrical Code", "International Electrotechnical Commission", "Institute of Electrical Contractors"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It publishes international electrical standards.', NOW(), NOW()),
(@ee1, 'Wi-Fi standards are defined in the:', '["IEC 60364", "IEEE 802.11 family", "ISO 9001", "IEEE 802.3 family"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Ethernet is IEEE 802.3.', NOW(), NOW()),
(@ee1, 'Bluetooth operates in the:', '["60 GHz only", "900 MHz band only", "2.4 GHz ISM band", "5 GHz only"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'It is used for short-range links.', NOW(), NOW()),
(@ee1, 'A transistor used as a switch operates in:', '["Reverse region", "Breakdown region", "Active region only", "Cut-off and saturation regions"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Digital circuits use transistor switching.', NOW(), NOW()),
(@ee1, 'The integrated circuit (IC) was co-invented by:', '["Thomas Edison", "Nikola Tesla", "Michael Faraday", "Jack Kilby and Robert Noyce"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Kilby built the first IC in 1958.', NOW(), NOW()),
(@ee1, 'Moore''s law observed that the number of transistors on a chip:', '["Doubles every decade", "Doubles roughly every two years", "Stays constant", "Halves every year"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'It was stated by Gordon Moore.', NOW(), NOW()),
(@ee1, 'Alternating current systems were championed by:', '["James Watt", "Nikola Tesla and George Westinghouse", "Alessandro Volta", "Thomas Edison"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Edison favoured DC.', NOW(), NOW()),
(@ee1, 'The electric battery was invented by:', '["Benjamin Franklin", "Alessandro Volta", "André-Marie Ampère", "Georg Ohm"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'The voltaic pile was made in 1800.', NOW(), NOW()),
(@ee1, 'The telephone is credited to:', '["Alexander Graham Bell", "Thomas Edison", "Guglielmo Marconi", "Samuel Morse"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'He patented it in 1876.', NOW(), NOW()),
(@ee1, 'Long-distance radio communication was pioneered by:', '["James Maxwell", "Samuel Morse", "Alexander Graham Bell", "Guglielmo Marconi"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'He sent transatlantic signals in 1901.', NOW(), NOW()),
(@ee1, 'Maxwell''s equations describe:', '["Electromagnetic fields", "Gravitation", "Thermodynamics", "Fluid flow"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'They predicted electromagnetic waves.', NOW(), NOW()),
(@ee1, 'Coulomb''s law states that force between charges is:', '["Inversely proportional to charge", "Independent of distance", "Proportional to distance", "Proportional to the product of charges and inversely proportional to distance squared"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'F = kq₁q₂/r².', NOW(), NOW()),
(@ee1, 'A 500 W appliance runs 5 hours a day for 30 days. Energy used is:', '["7.5 kWh", "75 kWh", "150 kWh", "75,000 kWh"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'kWh = W x h ÷ 1000.', NOW(), NOW()),
(@ee1, 'A 2000 W appliance runs 10 hours a day for 30 days. Energy used is:', '["600,000 kWh", "600 kWh", "60 kWh", "1,200 kWh"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'kWh = W x h ÷ 1000.', NOW(), NOW()),
(@ee1, 'An AC voltage has a peak value of 311 V. Its RMS value is about:', '["155.5 V", "439.8 V", "311 V", "219.9 V"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Vrms = Vm/√2.', NOW(), NOW()),
(@ee1, 'A load draws 800 W of real power and 1000 VA of apparent power. Its power factor is:', '["0.2", "1.25", "0.8", "1"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'pf = P/S.', NOW(), NOW()),
(@ee1, 'A load draws 400 W of real power and 500 VA of apparent power. Its power factor is:', '["0.8", "0.2", "1.25", "1"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'pf = P/S.', NOW(), NOW()),
(@ee1, 'A load draws 1700 W of real power and 2000 VA of apparent power. Its power factor is:', '["0.85", "1", "0.15", "1.18"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'pf = P/S.', NOW(), NOW()),
(@ee1, 'An AC voltage has a peak value of 100 V. Its RMS value is about:', '["50 V", "100 V", "141.4 V", "70.7 V"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Vrms = Vm/√2.', NOW(), NOW()),
(@ee1, 'A 100 µF capacitor is charged to 12 V. The charge stored is:', '["1,200 µC", "2,400 µC", "112 µC", "8.33 µC"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Q = CV.', NOW(), NOW()),
(@ee1, 'The synchronous speed of a 2-pole motor on a 50 Hz supply is:', '["1,500 rpm", "3,000 rpm", "4.8 rpm", "6,000 rpm"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'Ns = 120f/P.', NOW(), NOW()),
(@ee1, 'The wavelength of a 10 MHz radio wave is:', '["3 m", "300 m", "0.03 m", "30 m"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'λ = c/f = 3 x 10⁸ / f.', NOW(), NOW()),
(@ee1, 'A transformer has 2000 primary turns and 250 secondary turns. With 220 V on the primary, the secondary voltage is:', '["220 V", "55 V", "1,760 V", "27.5 V"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'V₂/V₁ = N₂/N₁.', NOW(), NOW()),
(@ee1, 'Resistors of 8 Ω, 5 Ω and 6 Ω are in series. Total resistance is:', '["19 Ω", "14 Ω", "2.03 Ω", "8 Ω"]', 0, 'Electrical & Telecom Engineering', 'Easy', 'R = R₁ + R₂ + R₃.', NOW(), NOW()),
(@ee1, 'An induction motor with synchronous speed 1000 rpm runs at 960 rpm. The slip is:', '["8 %", "4 %", "4.2 %", "40 %"]', 1, 'Electrical & Telecom Engineering', 'Hard', 's = (Ns - N)/Ns.', NOW(), NOW()),
(@ee1, 'A 48 V supply is connected to a 20 Ω resistor. The current is:', '["0.42 A", "2.4 A", "960 A", "4.8 A"]', 1, 'Electrical & Telecom Engineering', 'Easy', 'I = V/R.', NOW(), NOW()),
(@ee1, 'The decimal number 108 in hexadecimal is:', '["6B", "6D", "108", "6C"]', 3, 'Electrical & Telecom Engineering', 'Medium', '108 = 6C in base 16.', NOW(), NOW()),
(@ee1, 'A 100 W appliance runs 2 hours a day for 30 days. Energy used is:', '["0.6 kWh", "12 kWh", "6,000 kWh", "6 kWh"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'kWh = W x h ÷ 1000.', NOW(), NOW()),
(@ee1, 'Resistors of 3 Ω, 4 Ω and 2 Ω are in series. Total resistance is:', '["4 Ω", "9 Ω", "0.92 Ω", "7 Ω"]', 1, 'Electrical & Telecom Engineering', 'Easy', 'R = R₁ + R₂ + R₃.', NOW(), NOW()),
(@ee1, 'Resistors of 8 Ω, 2 Ω and 12 Ω are in series. Total resistance is:', '["1.41 Ω", "20 Ω", "22 Ω", "12 Ω"]', 2, 'Electrical & Telecom Engineering', 'Easy', 'R = R₁ + R₂ + R₃.', NOW(), NOW()),
(@ee1, 'A transformer has 2000 primary turns and 4000 secondary turns. With 230 V on the primary, the secondary voltage is:', '["460 V", "230 V", "920 V", "115 V"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'V₂/V₁ = N₂/N₁.', NOW(), NOW()),
(@ee1, 'The inductive reactance of a 0.5 H inductor at 60 Hz is:', '["30 Ω", "188.5 Ω", "0.01 Ω", "377 Ω"]', 1, 'Electrical & Telecom Engineering', 'Hard', 'XL = 2πfL.', NOW(), NOW()),
(@ee1, 'The inductive reactance of a 1.0 H inductor at 60 Hz is:', '["754 Ω", "0 Ω", "60 Ω", "377 Ω"]', 3, 'Electrical & Telecom Engineering', 'Hard', 'XL = 2πfL.', NOW(), NOW()),
(@ee1, 'A current of 2 A flows through 20 Ω. The power dissipated is:', '["80 W", "40 W", "160 W", "800 W"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'P = I²R.', NOW(), NOW()),
(@ee1, 'The decimal number 106 in hexadecimal is:', '["69", "106", "6B", "6A"]', 3, 'Electrical & Telecom Engineering', 'Medium', '106 = 6A in base 16.', NOW(), NOW()),
(@ee1, 'A power ratio of 10 expressed in decibels is:', '["20 dB", "1 dB", "10 dB", "5 dB"]', 2, 'Electrical & Telecom Engineering', 'Hard', 'dB = 10 log₁₀(P₂/P₁).', NOW(), NOW()),
(@ee1, 'The synchronous speed of a 8-pole motor on a 50 Hz supply is:', '["750 rpm", "19.2 rpm", "1,500 rpm", "375 rpm"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Ns = 120f/P.', NOW(), NOW()),
(@ee1, 'The wavelength of a 900 MHz radio wave is:', '["3.33 m", "3 m", "0.33 m", "0.03 m"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'λ = c/f = 3 x 10⁸ / f.', NOW(), NOW()),
(@ee1, 'A 1500 W appliance runs 10 hours a day for 30 days. Energy used is:', '["45 kWh", "900 kWh", "450 kWh", "450,000 kWh"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'kWh = W x h ÷ 1000.', NOW(), NOW()),
(@ee1, 'A device draws 10 A from a 12 V supply. Its power is:', '["240 W", "120 W", "1.2 W", "22 W"]', 1, 'Electrical & Telecom Engineering', 'Easy', 'P = VI.', NOW(), NOW()),
(@ee1, 'A 100 µF capacitor is charged to 25 V. The charge stored is:', '["2,500 µC", "125 µC", "4 µC", "5,000 µC"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Q = CV.', NOW(), NOW()),
(@ee1, 'A 110 V supply is connected to a 6 Ω resistor. The current is:', '["660 A", "0.06 A", "18.33 A", "36.66 A"]', 2, 'Electrical & Telecom Engineering', 'Easy', 'I = V/R.', NOW(), NOW()),
(@ee1, 'The wavelength of a 3 MHz radio wave is:', '["100 m", "10 m", "1,000 m", "0.01 m"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'λ = c/f = 3 x 10⁸ / f.', NOW(), NOW()),
(@ee1, 'Resistors of 4 Ω, 8 Ω and 6 Ω are in series. Total resistance is:', '["14 Ω", "18 Ω", "8 Ω", "1.85 Ω"]', 1, 'Electrical & Telecom Engineering', 'Easy', 'R = R₁ + R₂ + R₃.', NOW(), NOW()),
(@ee1, 'A 1000 W appliance runs 8 hours a day for 30 days. Energy used is:', '["24 kWh", "240,000 kWh", "240 kWh", "480 kWh"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'kWh = W x h ÷ 1000.', NOW(), NOW()),
(@ee1, 'The wavelength of a 300 MHz radio wave is:', '["0.1 m", "10 m", "2 m", "1 m"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'λ = c/f = 3 x 10⁸ / f.', NOW(), NOW()),
(@ee1, 'A power ratio of 1,000,000 expressed in decibels is:', '["60 dB", "100,000 dB", "30 dB", "120 dB"]', 0, 'Electrical & Telecom Engineering', 'Hard', 'dB = 10 log₁₀(P₂/P₁).', NOW(), NOW()),
(@ee1, 'A device draws 5 A from a 12 V supply. Its power is:', '["17 W", "2.4 W", "60 W", "120 W"]', 2, 'Electrical & Telecom Engineering', 'Easy', 'P = VI.', NOW(), NOW()),
(@ee1, 'An induction motor with synchronous speed 750 rpm runs at 720 rpm. The slip is:', '["4 %", "4.2 %", "30 %", "8 %"]', 0, 'Electrical & Telecom Engineering', 'Hard', 's = (Ns - N)/Ns.', NOW(), NOW()),
(@ee1, 'A current of 10 A flows through 2 Ω. The power dissipated is:', '["40 W", "20 W", "400 W", "200 W"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'P = I²R.', NOW(), NOW()),
(@ee1, 'A transformer has 500 primary turns and 50 secondary turns. With 230 V on the primary, the secondary voltage is:', '["23 V", "2,300 V", "46 V", "230 V"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'V₂/V₁ = N₂/N₁.', NOW(), NOW()),
(@ee1, 'Resistors of 20 Ω and 30 Ω are in parallel. The combined resistance is:', '["10 Ω", "50 Ω", "25 Ω", "12 Ω"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'R = R₁R₂/(R₁ + R₂).', NOW(), NOW()),
(@ee1, 'A 12 V supply is connected to a 4 Ω resistor. The current is:', '["0.33 A", "6 A", "3 A", "48 A"]', 2, 'Electrical & Telecom Engineering', 'Easy', 'I = V/R.', NOW(), NOW()),
(@ee1, 'The inductive reactance of a 0.1 H inductor at 50 Hz is:', '["5 Ω", "0.03 Ω", "31.4 Ω", "62.8 Ω"]', 2, 'Electrical & Telecom Engineering', 'Hard', 'XL = 2πfL.', NOW(), NOW()),
(@ee1, 'A transformer has 2000 primary turns and 50 secondary turns. With 230 V on the primary, the secondary voltage is:', '["9,200 V", "5.75 V", "11.5 V", "230 V"]', 1, 'Electrical & Telecom Engineering', 'Medium', 'V₂/V₁ = N₂/N₁.', NOW(), NOW()),
(@ee1, 'A current of 5 A flows through 10 Ω. The power dissipated is:', '["500 W", "15 W", "50 W", "250 W"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'P = I²R.', NOW(), NOW()),
(@ee1, 'A 230 V supply is connected to a 2 Ω resistor. The current is:', '["230 A", "460 A", "115 A", "0.01 A"]', 2, 'Electrical & Telecom Engineering', 'Easy', 'I = V/R.', NOW(), NOW()),
(@ee1, 'Resistors of 8 Ω and 8 Ω are in parallel. The combined resistance is:', '["4 Ω", "1 Ω", "8 Ω", "16 Ω"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'R = R₁R₂/(R₁ + R₂).', NOW(), NOW()),
(@ee1, 'The wavelength of a 1 MHz radio wave is:', '["300 m", "0 m", "30 m", "3,000 m"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'λ = c/f = 3 x 10⁸ / f.', NOW(), NOW()),
(@ee1, 'The wavelength of a 30 MHz radio wave is:', '["100 m", "1 m", "10 m", "0.1 m"]', 2, 'Electrical & Telecom Engineering', 'Medium', 'λ = c/f = 3 x 10⁸ / f.', NOW(), NOW()),
(@ee1, 'An induction motor with synchronous speed 1500 rpm runs at 1470 rpm. The slip is:', '["4 %", "30 %", "98 %", "2 %"]', 3, 'Electrical & Telecom Engineering', 'Hard', 's = (Ns - N)/Ns.', NOW(), NOW()),
(@ee1, 'A current of 10 A flows through 5 Ω. The power dissipated is:', '["1,000 W", "50 W", "250 W", "500 W"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'P = I²R.', NOW(), NOW()),
(@ee1, 'Resistors of 10 Ω and 15 Ω are in parallel. The combined resistance is:', '["6 Ω", "12.5 Ω", "5 Ω", "25 Ω"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'R = R₁R₂/(R₁ + R₂).', NOW(), NOW()),
(@ee1, 'Resistors of 4 Ω, 10 Ω and 6 Ω are in series. Total resistance is:', '["16 Ω", "1.94 Ω", "10 Ω", "20 Ω"]', 3, 'Electrical & Telecom Engineering', 'Easy', 'R = R₁ + R₂ + R₃.', NOW(), NOW()),
(@ee1, 'Resistors of 6 Ω and 3 Ω are in parallel. The combined resistance is:', '["4.5 Ω", "9 Ω", "3 Ω", "2 Ω"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'R = R₁R₂/(R₁ + R₂).', NOW(), NOW()),
(@ee1, 'An AC voltage has a peak value of 325 V. Its RMS value is about:', '["325 V", "162.5 V", "459.6 V", "229.8 V"]', 3, 'Electrical & Telecom Engineering', 'Medium', 'Vrms = Vm/√2.', NOW(), NOW()),
(@ee1, 'A power ratio of 1,000 expressed in decibels is:', '["100 dB", "15 dB", "30 dB", "60 dB"]', 2, 'Electrical & Telecom Engineering', 'Hard', 'dB = 10 log₁₀(P₂/P₁).', NOW(), NOW()),
(@ee1, 'The synchronous speed of a 2-pole motor on a 60 Hz supply is:', '["3,600 rpm", "4 rpm", "7,200 rpm", "1,800 rpm"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'Ns = 120f/P.', NOW(), NOW()),
(@ee1, 'The decimal number 155 in hexadecimal is:', '["9A", "9B", "155", "9C"]', 1, 'Electrical & Telecom Engineering', 'Medium', '155 = 9B in base 16.', NOW(), NOW()),
(@ee1, 'A load draws 900 W of real power and 1000 VA of apparent power. Its power factor is:', '["0.9", "1", "0.1", "1.11"]', 0, 'Electrical & Telecom Engineering', 'Medium', 'pf = P/S.', NOW(), NOW());
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT t.`job_posting_id`, t.`question`, t.`options`, t.`correct`, t.`subject`, t.`difficulty`, t.`explanation`, t.`created_at`, t.`updated_at` FROM `tmp_new_mcqs` t
WHERE t.`job_posting_id` IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = t.`job_posting_id` AND x.`question` = t.`question`);
DROP TEMPORARY TABLE `tmp_new_mcqs`;

-- Assistant Executive Engineer (Railways)
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @ce1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Mathematics') AND @ce1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @ce1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @ce1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @ce1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @ce1 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Civil Engineering", "Mathematics", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @ce1), `prep_ready` = 1 WHERE `id` = @ce1;

-- Assistant Mechanical Engineer (Railways)
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @me1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Mathematics') AND @me1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @me1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @me1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @me1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @me1 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Mechanical Engineering", "Mathematics", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @me1), `prep_ready` = 1 WHERE `id` = @me1;

-- Assistant Signal / Telecom Engineer (Railways)
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @ee1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Mathematics') AND @ee1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @ee1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @ee1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @ee1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @ee1 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Electrical & Telecom Engineering", "Mathematics", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @ee1), `prep_ready` = 1 WHERE `id` = @ee1;

-- Architect (C&W Gilgit-Baltistan)
SET @ar1 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-architect-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@ar1 IS NULL, 'NOT FOUND: Architect (C&W Gilgit-Baltistan)', CONCAT('Architect (C&W Gilgit-Baltistan): job id ', @ar1)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @ar1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @ce1 AND s.`subject` IN ('Civil Engineering') AND @ar1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @ar1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @ar1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Mathematics') AND @ar1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @ar1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @ar1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @ar1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @ar1 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Civil Engineering", "Mathematics", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @ar1), `prep_ready` = 1 WHERE `id` = @ar1;


-- ==================== FPSC 4/2026 batch 5 ====================
-- MCQs for FPSC Consolidated Advertisement 4/2026, batch 5: 13 jobs, 1,200 MCQs each.
-- New in this file: Agriculture (300), Library Science (300).
-- Safe to re-run: questions a job already has are skipped. Requires MCQs already imported for: Senior Auditor CGA, Inspector Inland Revenue, MIS Officer FBR, APS AGP, SET Male, Demonstrator, Asst Executive Engineer, Asst Mechanical Engineer, Asst Signal/Telecom Engineer, AD Legal, Statistical Officer.

SET @cga := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-cga-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@cga IS NULL, 'NOT FOUND: Source: Senior Auditor CGA', CONCAT('Source: Senior Auditor CGA: job id ', @cga)) AS status;
SET @iir := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-inspector-inland-revenue-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@iir IS NULL, 'NOT FOUND: Source: Inspector Inland Revenue', CONCAT('Source: Inspector Inland Revenue: job id ', @iir)) AS status;
SET @mis := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-mis-officer-fbr-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@mis IS NULL, 'NOT FOUND: Source: MIS Officer FBR', CONCAT('Source: MIS Officer FBR: job id ', @mis)) AS status;
SET @aps := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-private-secretary-agp-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@aps IS NULL, 'NOT FOUND: Source: APS AGP', CONCAT('Source: APS AGP: job id ', @aps)) AS status;
SET @setm := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-elementary-teacher-male-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@setm IS NULL, 'NOT FOUND: Source: SET Male', CONCAT('Source: SET Male: job id ', @setm)) AS status;
SET @smed := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-demonstrator-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@smed IS NULL, 'NOT FOUND: Source: Demonstrator', CONCAT('Source: Demonstrator: job id ', @smed)) AS status;
SET @sce := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-executive-engineer-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@sce IS NULL, 'NOT FOUND: Source: Asst Executive Engineer', CONCAT('Source: Asst Executive Engineer: job id ', @sce)) AS status;
SET @sme := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-mechanical-engineer-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@sme IS NULL, 'NOT FOUND: Source: Asst Mechanical Engineer', CONCAT('Source: Asst Mechanical Engineer: job id ', @sme)) AS status;
SET @see := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-signal-telecom-engineer-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@see IS NULL, 'NOT FOUND: Source: Asst Signal/Telecom Engineer', CONCAT('Source: Asst Signal/Telecom Engineer: job id ', @see)) AS status;
SET @slaw := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-director-legal-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@slaw IS NULL, 'NOT FOUND: Source: AD Legal', CONCAT('Source: AD Legal: job id ', @slaw)) AS status;
SET @ssta := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-statistical-officer-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@ssta IS NULL, 'NOT FOUND: Source: Statistical Officer', CONCAT('Source: Statistical Officer: job id ', @ssta)) AS status;

-- Scientific Officer (Agriculture GB): new MCQ set(s)
SET @agr1 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-scientific-officer-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@agr1 IS NULL, 'NOT FOUND: Scientific Officer (Agriculture GB)', CONCAT('Scientific Officer (Agriculture GB): job id ', @agr1)) AS status;
SET @has_new := (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @agr1 AND `subject` = 'Agriculture');
SELECT IF(@has_new > 0, 'Agriculture already present - existing questions will be skipped (safe to re-run)', 'Adding 300 Agriculture MCQs') AS status;
DROP TEMPORARY TABLE IF EXISTS `tmp_new_mcqs`;
CREATE TEMPORARY TABLE `tmp_new_mcqs` LIKE `mcqs`;
INSERT INTO `tmp_new_mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`) VALUES
(@agr1, 'Agronomy is the science of:', '["Forestry only", "Field crop production and soil management", "Animal breeding", "Fruit growing only"]', 1, 'Agriculture', 'Medium', 'Horticulture deals with fruits, vegetables and ornamentals.', NOW(), NOW()),
(@agr1, 'Horticulture deals with:', '["Fruits, vegetables, flowers and ornamental plants", "Fisheries", "Field crops only", "Livestock"]', 0, 'Agriculture', 'Medium', 'It comes from Latin "hortus" (garden).', NOW(), NOW()),
(@agr1, 'Pomology is the study of:', '["Soil", "Vegetables", "Fruit crops", "Flowers"]', 2, 'Agriculture', 'Medium', 'Olericulture is the study of vegetables.', NOW(), NOW()),
(@agr1, 'Olericulture is the science of growing:', '["Fruits", "Trees", "Vegetables", "Flowers"]', 2, 'Agriculture', 'Medium', 'Floriculture deals with flowers.', NOW(), NOW()),
(@agr1, 'Floriculture deals with:', '["Vegetables", "Flowers and ornamental plants", "Forest trees", "Field crops"]', 1, 'Agriculture', 'Medium', 'Roses and gladiolus are examples.', NOW(), NOW()),
(@agr1, 'Silviculture is the science of:', '["Fruit growing", "Growing silk worms", "Soil testing", "Growing and managing forest trees"]', 3, 'Agriculture', 'Medium', 'Sericulture is silk production.', NOW(), NOW()),
(@agr1, 'Sericulture is:', '["Mushroom cultivation", "Fish farming", "Rearing of silkworms for silk production", "Bee keeping"]', 2, 'Agriculture', 'Medium', 'Mulberry leaves feed silkworms.', NOW(), NOW()),
(@agr1, 'Apiculture is:', '["Poultry farming", "Silk production", "Bee keeping", "Fish farming"]', 2, 'Agriculture', 'Medium', 'It provides honey and pollination.', NOW(), NOW()),
(@agr1, 'Pisciculture is:', '["Fish farming", "Bee keeping", "Poultry farming", "Silk farming"]', 0, 'Agriculture', 'Medium', 'Aquaculture includes fish and other aquatic organisms.', NOW(), NOW()),
(@agr1, 'Rabi crops in Pakistan are sown in:', '["July–August", "April–June", "October–December and harvested in spring", "January only"]', 2, 'Agriculture', 'Medium', 'Wheat is the main Rabi crop.', NOW(), NOW()),
(@agr1, 'Kharif crops in Pakistan are sown in:', '["April–July and harvested in autumn", "October–December", "All year", "January–February"]', 0, 'Agriculture', 'Medium', 'Rice, cotton, sugarcane and maize are Kharif crops.', NOW(), NOW()),
(@agr1, 'The main Rabi crop of Pakistan is:', '["Sugarcane", "Cotton", "Rice", "Wheat"]', 3, 'Agriculture', 'Medium', 'It is the staple food crop.', NOW(), NOW()),
(@agr1, 'The main cash (fibre) Kharif crop of Pakistan is:', '["Cotton", "Gram", "Wheat", "Mustard"]', 0, 'Agriculture', 'Medium', 'Cotton supports the textile industry.', NOW(), NOW()),
(@agr1, 'Pakistan''s largest crop by area is:', '["Maize", "Cotton", "Wheat", "Rice"]', 2, 'Agriculture', 'Medium', 'It covers about 9 million hectares.', NOW(), NOW()),
(@agr1, 'Basmati rice of Pakistan is mainly grown in:', '["The Kallar tract of Punjab", "Balochistan", "Gilgit-Baltistan", "Sindh coastal areas"]', 0, 'Agriculture', 'Medium', 'Areas include Gujranwala, Sialkot and Sheikhupura.', NOW(), NOW()),
(@agr1, 'Sugarcane is mainly grown in:', '["Punjab and Sindh", "Azad Kashmir", "Gilgit-Baltistan", "Balochistan highlands"]', 0, 'Agriculture', 'Medium', 'It is a long-duration crop.', NOW(), NOW()),
(@agr1, 'Gram (chickpea) is mainly grown in Pakistan in the:', '["Swat valley only", "Coastal belt", "Northern mountains", "Thal desert area"]', 3, 'Agriculture', 'Medium', 'It is a rain-fed Rabi pulse.', NOW(), NOW()),
(@agr1, 'Leguminous crops improve soil fertility by:', '["Reducing water", "Adding phosphorus", "Adding potassium only", "Fixing atmospheric nitrogen through Rhizobium bacteria"]', 3, 'Agriculture', 'Medium', 'Root nodules house the bacteria.', NOW(), NOW()),
(@agr1, 'Crop rotation helps to:', '["Reduce yields", "Increase pests", "Maintain soil fertility and reduce pests and diseases", "Exhaust soil"]', 2, 'Agriculture', 'Medium', 'Rotating cereals with legumes is common.', NOW(), NOW()),
(@agr1, 'Intercropping means:', '["Burning stubble", "Growing one crop only", "Leaving land fallow", "Growing two or more crops together in the same field"]', 3, 'Agriculture', 'Medium', 'It uses resources efficiently.', NOW(), NOW()),
(@agr1, 'Mixed farming means:', '["Only gardening", "Growing only one crop", "Combining crop production with livestock rearing", "Only fish farming"]', 2, 'Agriculture', 'Medium', 'It diversifies farm income.', NOW(), NOW()),
(@agr1, 'Fallowing means:', '["Leaving land uncultivated for a season to restore fertility", "Burning crops", "Over-cropping", "Flooding fields"]', 0, 'Agriculture', 'Medium', 'It conserves moisture and nutrients.', NOW(), NOW()),
(@agr1, 'The Green Revolution of the 1960s introduced:', '["Tractors only", "Genetic engineering only", "Organic farming only", "High-yielding varieties, fertilisers and irrigation"]', 3, 'Agriculture', 'Medium', 'Norman Borlaug is called its father.', NOW(), NOW()),
(@agr1, 'Norman Borlaug is associated with:', '["Development of high-yielding dwarf wheat varieties", "Discovery of DNA", "Soil classification", "Cotton genetics"]', 0, 'Agriculture', 'Medium', 'He won the Nobel Peace Prize in 1970.', NOW(), NOW()),
(@agr1, 'Bt cotton is genetically modified to resist:', '["Weeds", "Bollworms (lepidopteran insects)", "Salinity", "Drought"]', 1, 'Agriculture', 'Medium', 'It contains genes from Bacillus thuringiensis.', NOW(), NOW()),
(@agr1, 'The major insect pest of cotton that causes huge losses in Pakistan is the:', '["Aphid only", "Locust only", "Pink bollworm and whitefly", "Termite only"]', 2, 'Agriculture', 'Medium', 'Whitefly also spreads cotton leaf curl virus.', NOW(), NOW()),
(@agr1, 'Cotton leaf curl virus (CLCuV) is transmitted by:', '["Mites", "Aphids", "Locusts", "Whitefly"]', 3, 'Agriculture', 'Medium', 'It devastated Pakistan''s cotton in the 1990s.', NOW(), NOW()),
(@agr1, 'Wheat rust diseases are caused by:', '["Viruses", "Bacteria", "Nematodes", "Fungi"]', 3, 'Agriculture', 'Medium', 'Types include leaf, stem and stripe (yellow) rust.', NOW(), NOW()),
(@agr1, 'Rice blast disease is caused by a:', '["Fungus (Magnaporthe oryzae)", "Virus", "Bacterium", "Insect"]', 0, 'Agriculture', 'Medium', 'It is a major rice disease worldwide.', NOW(), NOW()),
(@agr1, 'Mango malformation is a serious disease of mango caused by:', '["Aphids", "Nematodes", "Viruses", "Fusarium fungi"]', 3, 'Agriculture', 'Medium', 'Affected panicles fail to set fruit.', NOW(), NOW()),
(@agr1, 'Citrus greening disease is also called:', '["Citrus canker", "Huanglongbing (HLB)", "Die-back", "Gummosis"]', 1, 'Agriculture', 'Medium', 'It is spread by the citrus psyllid.', NOW(), NOW()),
(@agr1, 'Kinnow is a variety of:', '["Guava", "Apple", "Mango", "Mandarin (citrus)"]', 3, 'Agriculture', 'Medium', 'Sargodha is famous for Kinnow.', NOW(), NOW()),
(@agr1, 'Pakistan''s famous mango varieties include:', '["Chaunsa, Sindhri and Anwar Ratol", "Kala Kulu and Golden", "Kinnow and Feutrell", "Dhakki and Aseel"]', 0, 'Agriculture', 'Medium', 'Multan and Mirpur Khas are major mango areas.', NOW(), NOW()),
(@agr1, 'Sindhri mango is mainly grown in:', '["Swat", "Mirpur Khas, Sindh", "Quetta", "Multan"]', 1, 'Agriculture', 'Medium', 'It is a large, early-season mango.', NOW(), NOW()),
(@agr1, 'Dates in Pakistan are famously grown in:', '["Khairpur and Turbat (Kech)", "Gilgit", "Murree", "Swat"]', 0, 'Agriculture', 'Medium', 'Aseel and Begum Jangi are known varieties.', NOW(), NOW()),
(@agr1, 'Apples in Pakistan are mainly grown in:', '["Southern Punjab", "Sindh plains", "Balochistan (Quetta, Kalat) and Khyber Pakhtunkhwa (Swat)", "Thar desert"]', 2, 'Agriculture', 'Medium', 'They need chilling hours.', NOW(), NOW()),
(@agr1, 'Cherries and apricots are important fruits of:', '["Thar", "Karachi", "Gilgit-Baltistan", "Sukkur"]', 2, 'Agriculture', 'Medium', 'Dried apricots are a traditional GB product.', NOW(), NOW()),
(@agr1, 'Chilling requirement refers to:', '["Hours of cold temperature needed by temperate fruit trees to break dormancy", "Light needs", "Fertiliser needs", "Water needs"]', 0, 'Agriculture', 'Medium', 'Apples and cherries need it.', NOW(), NOW()),
(@agr1, 'Budding and grafting are methods of:', '["Vegetative (asexual) propagation", "Pest control", "Seed propagation", "Irrigation"]', 0, 'Agriculture', 'Medium', 'They preserve varietal characteristics.', NOW(), NOW()),
(@agr1, 'In grafting, the upper part that develops into the shoot is called the:', '["Rootstock", "Cutting", "Scion", "Stock only"]', 2, 'Agriculture', 'Medium', 'The rootstock provides the root system.', NOW(), NOW()),
(@agr1, 'T-budding is commonly used for propagating:', '["Citrus and roses", "Wheat", "Cotton", "Rice"]', 0, 'Agriculture', 'Medium', 'A bud is inserted under the bark.', NOW(), NOW()),
(@agr1, 'Air layering is commonly used to propagate:', '["Litchi, guava and ornamental plants", "Maize", "Wheat", "Potato"]', 0, 'Agriculture', 'Medium', 'Roots form on a stem still attached to the parent.', NOW(), NOW()),
(@agr1, 'Potato is propagated commercially by:', '["Air layering", "Grafting", "Tubers", "Seeds only"]', 2, 'Agriculture', 'Medium', 'Seed potato quality is crucial.', NOW(), NOW()),
(@agr1, 'Banana is propagated mainly by:', '["Grafting", "Seeds", "Suckers", "Budding"]', 2, 'Agriculture', 'Medium', 'Tissue culture plants are also used.', NOW(), NOW()),
(@agr1, 'Tissue culture in plants is used for:', '["Controlling weeds", "Harvesting", "Making fertiliser", "Rapid multiplication of disease-free plants"]', 3, 'Agriculture', 'Medium', 'It is micropropagation.', NOW(), NOW()),
(@agr1, 'Pruning of fruit trees is done to:', '["Increase disease", "Improve shape, light penetration and fruit quality", "Reduce yields always", "Kill the tree"]', 1, 'Agriculture', 'Medium', 'Dead and diseased wood is removed.', NOW(), NOW()),
(@agr1, 'Training of young fruit trees means:', '["Harvesting", "Shaping their framework for strength and productivity", "Spraying", "Pruning roots only"]', 1, 'Agriculture', 'Medium', 'Systems include open centre and central leader.', NOW(), NOW()),
(@agr1, 'Mulching helps to:', '["Increase weeds", "Increase evaporation", "Harden soil", "Conserve soil moisture and suppress weeds"]', 3, 'Agriculture', 'Medium', 'Organic mulches also add nutrients.', NOW(), NOW()),
(@agr1, 'A greenhouse (tunnel farming) is used to:', '["Grow crops under controlled conditions and off-season", "Store grain", "Dry crops", "Process milk"]', 0, 'Agriculture', 'Medium', 'Tunnel farming of vegetables is common in Punjab.', NOW(), NOW()),
(@agr1, 'Hydroponics is:', '["Irrigation of fields", "Fish farming", "Growing plants without soil in nutrient solutions", "Growing plants in sand only"]', 2, 'Agriculture', 'Medium', 'It is used for high-value crops.', NOW(), NOW()),
(@agr1, 'Drip irrigation is:', '["Sprinkling water overhead", "Applying water slowly near plant roots through emitters", "Rain-fed farming", "Flooding fields"]', 1, 'Agriculture', 'Medium', 'It saves water by up to 40–60%.', NOW(), NOW()),
(@agr1, 'Sprinkler irrigation applies water:', '["Like rainfall through nozzles", "Through canals only", "By flooding", "Directly to roots only"]', 0, 'Agriculture', 'Medium', 'It suits uneven land.', NOW(), NOW()),
(@agr1, 'Flood (basin) irrigation is:', '["The most water-efficient method", "The traditional method with low water efficiency", "Applied through emitters", "Used only in greenhouses"]', 1, 'Agriculture', 'Medium', 'Most Pakistani fields are flood irrigated.', NOW(), NOW()),
(@agr1, 'Laser land levelling helps to:', '["Waste water", "Save irrigation water and improve crop yields", "Reduce germination", "Increase erosion"]', 1, 'Agriculture', 'Medium', 'It ensures uniform water distribution.', NOW(), NOW()),
(@agr1, 'Waterlogging and salinity are major problems in:', '["Northern mountains", "Coastal mangroves only", "Indus Basin irrigated lands", "Deserts with no irrigation"]', 2, 'Agriculture', 'Medium', 'Seepage raises the water table.', NOW(), NOW()),
(@agr1, 'Gypsum is applied to soils to reclaim:', '["Sandy soils", "Acidic soils", "Waterlogged soils only", "Sodic (alkaline) soils"]', 3, 'Agriculture', 'Medium', 'Calcium replaces sodium.', NOW(), NOW()),
(@agr1, 'Lime is applied to correct:', '["Acidic soils", "Saline soils", "Sodic soils", "Waterlogged soils"]', 0, 'Agriculture', 'Medium', 'Most Pakistani soils are alkaline, so liming is rare.', NOW(), NOW()),
(@agr1, 'Soil pH of 7 is:', '["Alkaline", "Neutral", "Saline", "Acidic"]', 1, 'Agriculture', 'Medium', 'Most crops prefer pH 6–7.5.', NOW(), NOW()),
(@agr1, 'Most soils of Pakistan are:', '["Strongly acidic", "Peaty", "Laterite", "Alkaline and calcareous"]', 3, 'Agriculture', 'Medium', 'Low organic matter is common.', NOW(), NOW()),
(@agr1, 'Soil texture refers to:', '["Soil colour", "Soil depth", "The proportion of sand, silt and clay", "Soil organisms"]', 2, 'Agriculture', 'Medium', 'Loam has a balanced mix.', NOW(), NOW()),
(@agr1, 'Loam soil is considered best for crops because it:', '["Is pure sand", "Has no organic matter", "Is pure clay", "Has good drainage and good water-holding capacity"]', 3, 'Agriculture', 'Medium', 'It is fertile and easy to work.', NOW(), NOW()),
(@agr1, 'The three primary macronutrients for plants are:', '["Nitrogen, phosphorus and potassium (NPK)", "Calcium, magnesium and sulphur", "Iron, zinc and boron", "Carbon, hydrogen and oxygen only"]', 0, 'Agriculture', 'Medium', 'They are needed in large amounts.', NOW(), NOW()),
(@agr1, 'Nitrogen deficiency in plants causes:', '["Yellowing of older leaves (chlorosis)", "Purple leaves", "Leaf tip burn only", "Fruit cracking"]', 0, 'Agriculture', 'Medium', 'Nitrogen is mobile in plants.', NOW(), NOW()),
(@agr1, 'Phosphorus deficiency often causes:', '["White spots", "Yellow young leaves", "Leaf curling", "Purplish leaves and poor root growth"]', 3, 'Agriculture', 'Medium', 'Phosphorus is important for roots and energy transfer.', NOW(), NOW()),
(@agr1, 'Potassium deficiency often shows as:', '["Scorching of leaf margins", "Stunted roots only", "Purple leaves", "Yellow veins"]', 0, 'Agriculture', 'Medium', 'Potassium regulates water and disease resistance.', NOW(), NOW()),
(@agr1, 'Urea contains about:', '["20% nitrogen", "80% nitrogen", "46% nitrogen", "10% nitrogen"]', 2, 'Agriculture', 'Medium', 'It is the most widely used nitrogen fertiliser in Pakistan.', NOW(), NOW()),
(@agr1, 'DAP fertiliser contains:', '["46% nitrogen only", "60% K₂O", "21% nitrogen and 24% sulphur", "18% nitrogen and 46% P₂O₅"]', 3, 'Agriculture', 'Medium', 'DAP = diammonium phosphate.', NOW(), NOW()),
(@agr1, 'SOP fertiliser supplies:', '["Nitrogen only", "Potassium and sulphur", "Zinc", "Phosphorus only"]', 1, 'Agriculture', 'Medium', 'SOP = sulphate of potash.', NOW(), NOW()),
(@agr1, 'Zinc deficiency is common in rice and causes:', '["Smut", "Blast", "Rust", "Khaira disease"]', 3, 'Agriculture', 'Medium', 'Zinc sulphate application corrects it.', NOW(), NOW()),
(@agr1, 'Micronutrients include:', '["Zinc, iron, boron, copper and manganese", "Nitrogen and phosphorus", "Carbon and oxygen", "Potassium and calcium"]', 0, 'Agriculture', 'Medium', 'They are needed in small amounts.', NOW(), NOW()),
(@agr1, 'Organic matter in soil improves:', '["Structure, water-holding capacity and fertility", "Only colour", "Salinity", "Compaction"]', 0, 'Agriculture', 'Medium', 'Farmyard manure and compost add organic matter.', NOW(), NOW()),
(@agr1, 'Compost is made by:', '["Burning crop residues", "Drying soil", "Decomposition of organic waste", "Mixing chemicals"]', 2, 'Agriculture', 'Medium', 'Vermicompost uses earthworms.', NOW(), NOW()),
(@agr1, 'Green manuring involves:', '["Using animal manure only", "Ploughing a green crop into the soil", "Burning stubble", "Applying chemical fertiliser"]', 1, 'Agriculture', 'Medium', 'Sesbania (jantar) is a common green manure.', NOW(), NOW()),
(@agr1, 'Soil erosion by water is reduced by:', '["Ploughing up and down slopes", "Deforestation", "Overgrazing", "Contour ploughing, terracing and vegetative cover"]', 3, 'Agriculture', 'Medium', 'Terracing is common in hilly areas.', NOW(), NOW()),
(@agr1, 'Wind erosion is a problem mainly in:', '["Paddy fields", "Arid and semi-arid sandy areas", "Wet forests", "Swamps"]', 1, 'Agriculture', 'Medium', 'Windbreaks and shelterbelts reduce it.', NOW(), NOW()),
(@agr1, 'Transpiration is the loss of water from plants mainly through:', '["Bark", "Fruits", "Roots", "Stomata"]', 3, 'Agriculture', 'Medium', 'It helps cool plants and move water upward.', NOW(), NOW()),
(@agr1, 'C4 plants such as maize and sugarcane are:', '["Less efficient in heat", "Only found in water", "More efficient at photosynthesis in hot conditions", "Unable to fix CO₂"]', 2, 'Agriculture', 'Medium', 'Wheat and rice are C3 plants.', NOW(), NOW()),
(@agr1, 'Plant hormone responsible for cell elongation and apical dominance is:', '["Abscisic acid", "Auxin", "Ethylene", "Cytokinin"]', 1, 'Agriculture', 'Medium', 'It also promotes rooting of cuttings.', NOW(), NOW()),
(@agr1, 'Ethylene is the plant hormone associated with:', '["Cell division", "Seed dormancy only", "Stem elongation", "Fruit ripening"]', 3, 'Agriculture', 'Medium', 'Calcium carbide is illegally used to release ripening gas.', NOW(), NOW()),
(@agr1, 'Abscisic acid (ABA) is associated with:', '["Root growth only", "Stomatal closure and dormancy", "Cell division", "Fruit ripening"]', 1, 'Agriculture', 'Medium', 'It is called the stress hormone.', NOW(), NOW()),
(@agr1, 'Cytokinins mainly promote:', '["Cell division", "Dormancy", "Leaf abscission", "Fruit ripening"]', 0, 'Agriculture', 'Medium', 'They delay leaf senescence.', NOW(), NOW()),
(@agr1, 'Climacteric fruits are those that:', '["Do not ripen after harvest", "Are only citrus", "Never ripen", "Continue to ripen after harvest with a rise in respiration"]', 3, 'Agriculture', 'Medium', 'Mango, banana and apple are climacteric.', NOW(), NOW()),
(@agr1, 'Non-climacteric fruits include:', '["Citrus and grapes", "Tomato", "Banana", "Mango"]', 0, 'Agriculture', 'Medium', 'They must be harvested when fully ripe.', NOW(), NOW()),
(@agr1, 'Post-harvest losses of fruits and vegetables in Pakistan are estimated at about:', '["80–90%", "20–40%", "0%", "1–2%"]', 1, 'Agriculture', 'Medium', 'Poor handling and storage are major causes.', NOW(), NOW()),
(@agr1, 'Cold storage of fruits helps to:', '["Slow respiration and extend shelf life", "Increase decay", "Speed ripening", "Add flavour"]', 0, 'Agriculture', 'Medium', 'Temperature depends on the fruit.', NOW(), NOW()),
(@agr1, 'Controlled atmosphere storage involves regulating:', '["Sound", "Light", "Soil", "Oxygen and carbon dioxide levels"]', 3, 'Agriculture', 'Medium', 'It extends storage of apples.', NOW(), NOW()),
(@agr1, 'Hot water treatment of mangoes is done to:', '["Ripen them", "Control fruit fly and diseases for export", "Add sugar", "Colour them"]', 1, 'Agriculture', 'Medium', 'It meets quarantine requirements.', NOW(), NOW()),
(@agr1, 'Integrated Pest Management (IPM) combines:', '["Only resistant varieties", "Biological, cultural, mechanical and need-based chemical control", "Only chemical sprays", "No control"]', 1, 'Agriculture', 'Medium', 'It reduces pesticide use.', NOW(), NOW()),
(@agr1, 'Biological control of pests means:', '["Using chemicals", "Using natural enemies such as predators and parasites", "Burning crops", "Flooding fields"]', 1, 'Agriculture', 'Medium', 'Trichogramma wasps control bollworm eggs.', NOW(), NOW()),
(@agr1, 'An economic threshold level (ETL) is the pest population at which:', '["Crops die", "Control measures should be taken to prevent economic loss", "Pesticides become useless", "Pests disappear"]', 1, 'Agriculture', 'Medium', 'Spraying below ETL is wasteful.', NOW(), NOW()),
(@agr1, 'Systemic insecticides are:', '["Only for soil", "Only on the surface", "Absorbed and translocated within the plant", "Only for stored grain"]', 2, 'Agriculture', 'Medium', 'They control sucking pests.', NOW(), NOW()),
(@agr1, 'Herbicides are used to control:', '["Fungi", "Insects", "Weeds", "Rodents"]', 2, 'Agriculture', 'Medium', 'Selective herbicides kill weeds but not the crop.', NOW(), NOW()),
(@agr1, 'Fungicides are used to control:', '["Weeds", "Nematodes", "Fungal diseases", "Insects"]', 2, 'Agriculture', 'Medium', 'Copper and sulphur fungicides are common.', NOW(), NOW()),
(@agr1, 'Desert locust outbreaks hit Pakistan severely in:', '["2005", "1990", "2015", "2019–2020"]', 3, 'Agriculture', 'Medium', 'A national emergency was declared in 2020.', NOW(), NOW()),
(@agr1, 'Stored grain pests such as khapra beetle are controlled by:', '["Fertilisers", "Irrigation", "Fumigation and proper storage", "Pruning"]', 2, 'Agriculture', 'Medium', 'Aluminium phosphide is a common fumigant.', NOW(), NOW()),
(@agr1, 'Seed certification ensures:', '["Colour of seed", "Genetic purity, germination and freedom from diseases", "Packaging only", "Higher price only"]', 1, 'Agriculture', 'Medium', 'In Pakistan the Federal Seed Certification and Registration Department does this.', NOW(), NOW()),
(@agr1, 'The germination percentage of seed is tested to:', '["Measure colour", "Determine the proportion of seeds that will sprout", "Measure weight", "Test for pests only"]', 1, 'Agriculture', 'Medium', 'Seed rate is adjusted accordingly.', NOW(), NOW()),
(@agr1, 'Hybrid seeds are produced by:', '["Tissue culture only", "Crossing two genetically different parent lines", "Self-pollination only", "Grafting"]', 1, 'Agriculture', 'Medium', 'They show hybrid vigour (heterosis).', NOW(), NOW()),
(@agr1, 'Hybrid vigour is also called:', '["Inbreeding depression", "Heterosis", "Mutation", "Polyploidy"]', 1, 'Agriculture', 'Medium', 'F1 hybrids are more vigorous.', NOW(), NOW()),
(@agr1, 'Self-pollinated crops include:', '["Maize", "Mustard only", "Sunflower", "Wheat and rice"]', 3, 'Agriculture', 'Medium', 'Maize is cross-pollinated.', NOW(), NOW()),
(@agr1, 'Cross-pollinated crops include:', '["Barley", "Maize and sunflower", "Rice", "Wheat"]', 1, 'Agriculture', 'Medium', 'Hybrid seed production is easier in them.', NOW(), NOW()),
(@agr1, 'Mutation breeding uses:', '["Hybrid crossing only", "Radiation or chemicals to induce genetic changes", "Grafting", "Pruning"]', 1, 'Agriculture', 'Medium', 'NIAB Faisalabad has developed mutant varieties.', NOW(), NOW()),
(@agr1, 'NIAB (Nuclear Institute for Agriculture and Biology) is located in:', '["Faisalabad", "Peshawar", "Lahore", "Karachi"]', 0, 'Agriculture', 'Medium', 'It works under the Pakistan Atomic Energy Commission.', NOW(), NOW()),
(@agr1, 'The University of Agriculture, Faisalabad was originally established in 1909 as:', '["Government College Lahore", "Aitchison College", "Forman Christian College", "Punjab Agricultural College and Research Institute"]', 3, 'Agriculture', 'Medium', 'It is Pakistan''s oldest agricultural institution.', NOW(), NOW()),
(@agr1, 'PARC stands for:', '["Pakistan Agricultural Research Council", "Pakistan Agri Resources Company", "Punjab Agriculture and Rural Commission", "Plant and Animal Research Centre"]', 0, 'Agriculture', 'Medium', 'NARC Islamabad is its main research centre.', NOW(), NOW()),
(@agr1, 'The Cotton Research Institute and Central Cotton Research Institute are located in:', '["Quetta", "Multan", "Lahore", "Gilgit"]', 1, 'Agriculture', 'Medium', 'Multan is in the cotton belt.', NOW(), NOW()),
(@agr1, 'Agriculture''s share in Pakistan''s GDP is about:', '["23–24%", "10%", "5%", "50%"]', 0, 'Agriculture', 'Medium', 'It employs about 37% of the labour force.', NOW(), NOW()),
(@agr1, 'Agriculture employs about what share of Pakistan''s labour force?', '["70%", "10%", "5%", "37%"]', 3, 'Agriculture', 'Medium', 'It is the largest employer.', NOW(), NOW()),
(@agr1, 'The livestock sector contributes the largest share of:', '["Industrial output", "Mining", "Services", "Agricultural value added in Pakistan"]', 3, 'Agriculture', 'Medium', 'Livestock accounts for over 60% of agriculture GDP.', NOW(), NOW()),
(@agr1, 'Nili-Ravi is a famous breed of:', '["Sheep", "Goat", "Cow", "Buffalo"]', 3, 'Agriculture', 'Medium', 'It is known for high milk yield.', NOW(), NOW()),
(@agr1, 'Sahiwal and Red Sindhi are famous breeds of:', '["Sheep", "Buffalo", "Cattle", "Goat"]', 2, 'Agriculture', 'Medium', 'They are heat-tolerant dairy breeds.', NOW(), NOW()),
(@agr1, 'Beetal and Kamori are breeds of:', '["Goats", "Cattle", "Buffalo", "Sheep"]', 0, 'Agriculture', 'Medium', 'Pakistan is among the top goat producers.', NOW(), NOW()),
(@agr1, 'Foot-and-mouth disease affects:', '["Fish", "Poultry only", "Cloven-hoofed animals such as cattle and buffalo", "Horses only"]', 2, 'Agriculture', 'Medium', 'It is a viral disease.', NOW(), NOW()),
(@agr1, 'Newcastle disease is a viral disease of:', '["Cattle", "Fish", "Poultry", "Sheep"]', 2, 'Agriculture', 'Medium', 'Vaccination controls it.', NOW(), NOW()),
(@agr1, 'Haemorrhagic septicaemia (HS) is a major disease of:', '["Poultry", "Fish", "Goats only", "Buffalo and cattle"]', 3, 'Agriculture', 'Medium', 'It is bacterial and causes sudden death.', NOW(), NOW()),
(@agr1, 'Silage is:', '["Fermented, high-moisture fodder stored for animal feed", "Grain flour", "Dry hay", "Chemical fertiliser"]', 0, 'Agriculture', 'Medium', 'Maize is often used for silage.', NOW(), NOW()),
(@agr1, 'Berseem is an important:', '["Summer cash crop", "Fruit tree", "Vegetable", "Winter (Rabi) fodder crop"]', 3, 'Agriculture', 'Medium', 'It is a legume (Egyptian clover).', NOW(), NOW()),
(@agr1, 'Sorghum and maize are used in summer as:', '["Fibre crops", "Oilseed crops", "Fruits", "Green fodder"]', 3, 'Agriculture', 'Medium', 'Sorghum may contain prussic acid when young.', NOW(), NOW()),
(@agr1, 'Pakistan''s main edible oilseed crops include:', '["Wheat and rice", "Sugarcane and maize", "Canola, rapeseed-mustard, sunflower and cotton seed", "Potato and onion"]', 2, 'Agriculture', 'Medium', 'Pakistan imports much of its edible oil.', NOW(), NOW()),
(@agr1, 'Canola is a variety of rapeseed bred for:', '["Low erucic acid and low glucosinolates", "High sugar", "Drought only", "High fibre"]', 0, 'Agriculture', 'Medium', 'It produces healthy edible oil.', NOW(), NOW()),
(@agr1, 'Potatoes in Pakistan are mainly grown in:', '["Thar", "Okara, Sahiwal and Pakpattan (Punjab)", "Hunza only", "Gwadar"]', 1, 'Agriculture', 'Medium', 'Pakistan exports potatoes.', NOW(), NOW()),
(@agr1, 'Onion in Pakistan is a major crop of:', '["Azad Kashmir only", "Murree", "Sindh and Balochistan", "Gilgit only"]', 2, 'Agriculture', 'Medium', 'It is grown in both seasons.', NOW(), NOW()),
(@agr1, 'Tomato belongs to the plant family:', '["Cucurbitaceae", "Brassicaceae", "Fabaceae", "Solanaceae"]', 3, 'Agriculture', 'Medium', 'Potato, chilli and brinjal are also Solanaceae.', NOW(), NOW()),
(@agr1, 'Cucumber, melon and pumpkin belong to the family:', '["Rosaceae", "Solanaceae", "Poaceae", "Cucurbitaceae"]', 3, 'Agriculture', 'Medium', 'They are vine crops.', NOW(), NOW()),
(@agr1, 'Cabbage, cauliflower and mustard belong to the family:', '["Brassicaceae (Cruciferae)", "Liliaceae", "Solanaceae", "Fabaceae"]', 0, 'Agriculture', 'Medium', 'They are cool-season crops.', NOW(), NOW()),
(@agr1, 'Wheat, rice and maize belong to the family:', '["Solanaceae", "Poaceae (Gramineae)", "Malvaceae", "Fabaceae"]', 1, 'Agriculture', 'Medium', 'They are cereals.', NOW(), NOW()),
(@agr1, 'Cotton belongs to the family:', '["Poaceae", "Rosaceae", "Malvaceae", "Fabaceae"]', 2, 'Agriculture', 'Medium', 'Okra is also in Malvaceae.', NOW(), NOW()),
(@agr1, 'Apple, pear and rose belong to the family:', '["Moraceae", "Rutaceae", "Anacardiaceae", "Rosaceae"]', 3, 'Agriculture', 'Medium', 'Many temperate fruits are in Rosaceae.', NOW(), NOW()),
(@agr1, 'Citrus fruits belong to the family:', '["Anacardiaceae", "Rutaceae", "Rosaceae", "Myrtaceae"]', 1, 'Agriculture', 'Medium', 'Guava belongs to Myrtaceae.', NOW(), NOW()),
(@agr1, 'Mango belongs to the family:', '["Anacardiaceae", "Musaceae", "Rosaceae", "Rutaceae"]', 0, 'Agriculture', 'Medium', 'Pistachio is also in this family.', NOW(), NOW()),
(@agr1, 'Pulses (peas, beans, lentils) belong to the family:', '["Solanaceae", "Fabaceae (Leguminosae)", "Poaceae", "Malvaceae"]', 1, 'Agriculture', 'Medium', 'They fix nitrogen.', NOW(), NOW()),
(@agr1, 'The edible part of a potato is a:', '["Fruit", "Stem tuber", "Root", "Leaf"]', 1, 'Agriculture', 'Medium', 'It has eyes (buds).', NOW(), NOW()),
(@agr1, 'The edible part of a carrot is a:', '["Stem", "Leaf", "Fruit", "Root"]', 3, 'Agriculture', 'Medium', 'It is a modified taproot.', NOW(), NOW()),
(@agr1, 'The edible part of an onion is the:', '["Fruit", "Flower", "Root", "Bulb (modified leaves)"]', 3, 'Agriculture', 'Medium', 'Fleshy leaf bases store food.', NOW(), NOW()),
(@agr1, 'Damping-off disease affects:', '["Seedlings in nurseries", "Mature trees", "Stored grains", "Fruits after harvest"]', 0, 'Agriculture', 'Medium', 'Fungi cause seedlings to collapse.', NOW(), NOW()),
(@agr1, 'Nursery raising of seedlings allows:', '["No transplanting", "Lower survival", "Better care and transplanting of healthy plants", "More disease"]', 2, 'Agriculture', 'Medium', 'It is common for vegetables and fruit trees.', NOW(), NOW()),
(@agr1, 'Hardening off of seedlings means:', '["Pruning roots", "Applying fertiliser", "Watering heavily", "Gradually exposing them to outdoor conditions before transplanting"]', 3, 'Agriculture', 'Medium', 'It reduces transplant shock.', NOW(), NOW()),
(@agr1, 'Landscape gardening involves:', '["Planning and planting outdoor spaces for beauty and function", "Fishing", "Animal rearing", "Field crop farming"]', 0, 'Agriculture', 'Medium', 'Lawns, hedges and flower beds are elements.', NOW(), NOW()),
(@agr1, 'A common lawn grass in Pakistan is:', '["Wheat", "Sugarcane", "Berseem", "Doob grass (Cynodon dactylon)"]', 3, 'Agriculture', 'Medium', 'It tolerates heat and traffic.', NOW(), NOW()),
(@agr1, 'Hedge plants are maintained by:', '["Regular clipping", "Never cutting", "Flooding", "Burning"]', 0, 'Agriculture', 'Medium', 'Common hedge plants include Duranta and Ficus.', NOW(), NOW()),
(@agr1, 'Annual flowers complete their life cycle in:', '["One week", "Two years", "One season or year", "Many years"]', 2, 'Agriculture', 'Medium', 'Petunia and marigold are annuals.', NOW(), NOW()),
(@agr1, 'Biennial plants complete their life cycle in:', '["Two years", "One month", "Many years", "One season"]', 0, 'Agriculture', 'Medium', 'Carrot (for seed) is biennial.', NOW(), NOW()),
(@agr1, 'Perennial plants live for:', '["One month", "Two years exactly", "More than two years", "One season"]', 2, 'Agriculture', 'Medium', 'Trees and shrubs are perennials.', NOW(), NOW()),
(@agr1, 'Seasonal flowers for winter in Pakistan''s plains include:', '["Pansy, petunia and sweet pea", "Cosmos only", "Zinnia only", "Sunflower only"]', 0, 'Agriculture', 'Medium', 'Summer flowers include zinnia and gomphrena.', NOW(), NOW()),
(@agr1, 'Cut flowers such as roses and gladiolus are grown commercially for:', '["Floral markets and export", "Fibre", "Oil only", "Fodder"]', 0, 'Agriculture', 'Medium', 'Pattoki is famous for flower nurseries.', NOW(), NOW()),
(@agr1, 'Pattoki, a famous nursery hub, is located in district:', '["Kasur", "Lahore", "Sialkot", "Multan"]', 0, 'Agriculture', 'Medium', 'It supplies plants across Pakistan.', NOW(), NOW()),
(@agr1, 'Chinar trees are especially famous in:', '["Thar desert", "Kashmir and northern areas", "Sukkur", "Karachi"]', 1, 'Agriculture', 'Medium', 'They give spectacular autumn colours.', NOW(), NOW()),
(@agr1, 'Agroforestry means:', '["Only orchards", "Growing trees together with crops and/or livestock", "Only forests", "Cutting all trees"]', 1, 'Agriculture', 'Medium', 'It improves income and environment.', NOW(), NOW()),
(@agr1, 'The Billion Tree Tsunami project was launched in:', '["Khyber Pakhtunkhwa", "Punjab", "Balochistan", "Sindh"]', 0, 'Agriculture', 'Medium', 'It was followed by the national Ten Billion Tree Tsunami.', NOW(), NOW()),
(@agr1, 'Forest cover of Pakistan is approximately:', '["40%", "25%", "5% of land area", "1%"]', 2, 'Agriculture', 'Medium', 'It is low by international standards.', NOW(), NOW()),
(@agr1, 'Riverine forests in Pakistan are found along the:', '["Mountains only", "Indus river", "Deserts", "Coast only"]', 1, 'Agriculture', 'Medium', 'They depend on flood water.', NOW(), NOW()),
(@agr1, 'Mangrove forests in Pakistan are found in the:', '["Thar", "Indus delta along the coast", "Potohar", "Northern Areas"]', 1, 'Agriculture', 'Medium', 'Avicennia marina is the dominant species.', NOW(), NOW()),
(@agr1, 'Range lands in Pakistan are threatened mainly by:', '["Snow", "Overgrazing", "Overwatering", "Excess forests"]', 1, 'Agriculture', 'Medium', 'Rotational grazing helps.', NOW(), NOW()),
(@agr1, 'Fruit fly is a major pest of:', '["Rice", "Cotton only", "Wheat", "Mango, guava and cucurbits"]', 3, 'Agriculture', 'Medium', 'Bait traps and orchard sanitation help.', NOW(), NOW()),
(@agr1, 'Mango hopper damages mango by:', '["Sucking sap from panicles, causing flower drop", "Infecting fruit with virus", "Boring stems", "Eating roots"]', 0, 'Agriculture', 'Medium', 'It also causes sooty mould.', NOW(), NOW()),
(@agr1, 'Codling moth is a pest of:', '["Date", "Citrus", "Apple", "Mango"]', 2, 'Agriculture', 'Medium', 'Larvae bore into fruits.', NOW(), NOW()),
(@agr1, 'Red palm weevil is a serious pest of:', '["Mango", "Wheat", "Apple", "Date palms"]', 3, 'Agriculture', 'Medium', 'Larvae tunnel inside the trunk.', NOW(), NOW()),
(@agr1, 'Citrus canker is a:', '["Fungal disease", "Nematode disease", "Bacterial disease", "Viral disease"]', 2, 'Agriculture', 'Medium', 'It causes raised corky lesions.', NOW(), NOW()),
(@agr1, 'Powdery mildew appears as:', '["Black spots only", "White powdery growth on leaves", "Wilting only", "Yellow veins"]', 1, 'Agriculture', 'Medium', 'It is a fungal disease.', NOW(), NOW()),
(@agr1, 'Downy mildew is caused by:', '["Oomycetes (water moulds)", "Bacteria", "Viruses", "Insects"]', 0, 'Agriculture', 'Medium', 'It thrives in moist, cool conditions.', NOW(), NOW()),
(@agr1, 'Late blight of potato is caused by:', '["Phytophthora infestans", "A bacterium", "A virus", "An insect"]', 0, 'Agriculture', 'Medium', 'It caused the Irish potato famine.', NOW(), NOW()),
(@agr1, 'Root-knot nematodes cause:', '["Leaf spots", "Galls on roots", "Seed rot only", "Fruit rot only"]', 1, 'Agriculture', 'Medium', 'They affect many vegetables.', NOW(), NOW()),
(@agr1, 'Weeds compete with crops for:', '["Only soil colour", "Only air", "Nothing", "Water, nutrients, light and space"]', 3, 'Agriculture', 'Medium', 'They reduce yields significantly.', NOW(), NOW()),
(@agr1, 'Phalaris minor (dumbi sitti) is a major weed of:', '["Sugarcane", "Rice", "Cotton", "Wheat"]', 3, 'Agriculture', 'Medium', 'It has developed herbicide resistance in places.', NOW(), NOW()),
(@agr1, 'Parthenium (gajar booti) is a weed that:', '["Is a fruit tree", "Causes allergies and invades rangelands", "Is a crop", "Is a useful fodder"]', 1, 'Agriculture', 'Medium', 'It is an invasive species.', NOW(), NOW()),
(@agr1, 'Seed rate of wheat commonly recommended in Pakistan is about:', '["500 kg per acre", "200 kg per acre", "5 kg per acre", "50 kg per acre"]', 3, 'Agriculture', 'Medium', 'It varies with sowing time and method.', NOW(), NOW()),
(@agr1, 'Late sowing of wheat generally:', '["Doubles yield", "Reduces yield", "Increases yield", "Has no effect"]', 1, 'Agriculture', 'Medium', 'Heat at grain filling lowers yield.', NOW(), NOW()),
(@agr1, 'Direct seeded rice (DSR) saves:', '["Nothing", "Only seed", "Water and labour compared with transplanting", "Only fertiliser"]', 2, 'Agriculture', 'Medium', 'Weed control is more difficult.', NOW(), NOW()),
(@agr1, 'Zero tillage wheat sowing after rice helps to:', '["Burn residues", "Delay sowing", "Increase ploughing", "Save time, fuel and residual moisture"]', 3, 'Agriculture', 'Medium', 'Happy Seeder sows into rice stubble.', NOW(), NOW()),
(@agr1, 'Burning of rice stubble contributes to:', '["Water saving", "Soil improvement", "Air pollution and smog in Punjab", "Higher wheat yield"]', 2, 'Agriculture', 'Medium', 'Alternatives include mulching and baling.', NOW(), NOW()),
(@agr1, 'Kitchen gardening helps households to:', '["Grow fresh vegetables for home use", "Grow cash crops only", "Raise livestock", "Produce cotton"]', 0, 'Agriculture', 'Medium', 'It improves nutrition.', NOW(), NOW()),
(@agr1, 'Mushroom cultivation uses:', '["Rocky soils", "Saline water", "Substrates such as straw or compost in dark, humid conditions", "Open sunny fields"]', 2, 'Agriculture', 'Medium', 'Button and oyster mushrooms are common.', NOW(), NOW()),
(@agr1, 'A tube well irrigates land by:', '["Desalination", "Pumping groundwater", "Diverting river water", "Collecting rainwater only"]', 1, 'Agriculture', 'Medium', 'Over-pumping lowers water tables.', NOW(), NOW()),
(@agr1, 'Solar tube wells help farmers to:', '["Reduce diesel and electricity costs", "Increase fuel bills", "Pollute more", "Reduce water"]', 0, 'Agriculture', 'Medium', 'They are spreading across Pakistan.', NOW(), NOW()),
(@agr1, 'Kisan Card schemes in Pakistan provide farmers with:', '["Subsidised inputs and credit", "Free tractors to all", "Land titles only", "Foreign travel"]', 0, 'Agriculture', 'Medium', 'Punjab launched the Kisan Card in 2024.', NOW(), NOW()),
(@agr1, 'The minimum support price for wheat is announced to:', '["Raise urban wages", "Protect farmers from low prices", "Control exports only", "Increase imports"]', 1, 'Agriculture', 'Medium', 'It also guides procurement.', NOW(), NOW()),
(@agr1, 'Gilgit-Baltistan''s agriculture is mainly:', '["Subsistence mountain farming with fruits, potatoes and wheat", "Rice paddies", "Large cotton farms", "Sugarcane estates"]', 0, 'Agriculture', 'Medium', 'Growing season is short in high valleys.', NOW(), NOW()),
(@agr1, 'Seed potato production is particularly suitable in:', '["Hot plains of Sindh", "Coastal Karachi", "Cool high-altitude areas like Gilgit-Baltistan", "Thar desert"]', 2, 'Agriculture', 'Medium', 'Low aphid pressure keeps seed virus-free.', NOW(), NOW()),
(@agr1, 'Karez irrigation, an ancient system, is found in:', '["Sindh delta", "Punjab plains", "Gilgit only", "Balochistan"]', 3, 'Agriculture', 'Medium', 'It uses underground channels from aquifers.', NOW(), NOW()),
(@agr1, 'In mountain agriculture, terraced fields are built to:', '["Store grain", "Increase floods", "Increase erosion", "Reduce erosion and create flat land on slopes"]', 3, 'Agriculture', 'Medium', 'They are common in GB and Swat.', NOW(), NOW()),
(@agr1, 'Glacial meltwater is the main irrigation source in:', '["Sindh delta", "Gilgit-Baltistan", "Cholistan", "Thar"]', 1, 'Agriculture', 'Medium', 'Channels (kuhls) carry water to fields.', NOW(), NOW()),
(@agr1, 'Walnut and almond trees are commonly grown in:', '["Northern areas such as GB and KP", "Sindh coastal belt", "Thar desert", "Southern Punjab only"]', 0, 'Agriculture', 'Medium', 'They are hardy temperate nut trees.', NOW(), NOW()),
(@agr1, 'Sea buckthorn, a hardy shrub with nutritious berries, grows wild in:', '["Thar", "Karachi", "Gilgit-Baltistan", "Bahawalpur"]', 2, 'Agriculture', 'Medium', 'It also helps control erosion.', NOW(), NOW()),
(@agr1, 'Yak is reared in Pakistan mainly in:', '["Makran coast", "Sindh", "Punjab plains", "High-altitude areas of Gilgit-Baltistan"]', 3, 'Agriculture', 'Medium', 'It is adapted to cold and altitude.', NOW(), NOW()),
(@agr1, 'The term "dormancy" in seeds means:', '["Seeds are hybrid", "Seeds germinate immediately", "Seeds are dead", "Seeds do not germinate even under favourable conditions"]', 3, 'Agriculture', 'Medium', 'Stratification or scarification can break it.', NOW(), NOW()),
(@agr1, 'Stratification of seeds involves:', '["Soaking in acid only", "Coating seeds with paint", "Exposing seeds to cold, moist conditions to break dormancy", "Heating seeds"]', 2, 'Agriculture', 'Medium', 'It mimics winter conditions.', NOW(), NOW()),
(@agr1, 'Scarification of seeds involves:', '["Coating seeds", "Cooling seeds", "Breaking or softening a hard seed coat", "Drying seeds"]', 2, 'Agriculture', 'Medium', 'It helps water uptake.', NOW(), NOW()),
(@agr1, 'Vernalisation is:', '["Heating plants", "Soaking seeds in water", "Pruning roots", "Exposure of plants to cold to induce flowering"]', 3, 'Agriculture', 'Medium', 'Some wheat varieties need it.', NOW(), NOW()),
(@agr1, 'Photoperiodism refers to plant responses to:', '["Day length", "Water", "Temperature only", "Soil pH"]', 0, 'Agriculture', 'Medium', 'Short-day and long-day plants flower at different seasons.', NOW(), NOW()),
(@agr1, 'Chlorophyll gives plants their green colour and is located in:', '["Mitochondria", "Nucleus", "Chloroplasts", "Cell wall"]', 2, 'Agriculture', 'Medium', 'It absorbs red and blue light.', NOW(), NOW()),
(@agr1, 'Pollination by insects is called:', '["Entomophily", "Hydrophily", "Anemophily", "Ornithophily"]', 0, 'Agriculture', 'Medium', 'Bees are major pollinators.', NOW(), NOW()),
(@agr1, 'Wind pollination is called:', '["Anemophily", "Hydrophily", "Entomophily", "Zoophily"]', 0, 'Agriculture', 'Medium', 'Maize and wheat are wind-pollinated.', NOW(), NOW()),
(@agr1, 'Parthenocarpy is:', '["Root growth", "Leaf fall", "Development of fruit without fertilisation (seedless fruit)", "Seed germination"]', 2, 'Agriculture', 'Medium', 'Banana is a parthenocarpic fruit.', NOW(), NOW()),
(@agr1, 'Alternate (biennial) bearing is a common problem in:', '["Wheat", "Potato", "Mango", "Tomato"]', 2, 'Agriculture', 'Medium', 'Heavy crop one year is followed by a light crop.', NOW(), NOW()),
(@agr1, 'Fruit drop can be reduced by:', '["Drought stress", "Proper nutrition, irrigation and plant growth regulators", "Excess nitrogen only", "Pruning all branches"]', 1, 'Agriculture', 'Medium', 'NAA sprays are sometimes used.', NOW(), NOW()),
(@agr1, 'Olive cultivation is being promoted in Pakistan especially in:', '["Potohar region, KP and Balochistan", "Karachi", "Sindh delta", "Thar"]', 0, 'Agriculture', 'Medium', 'Pakistan has suitable Mediterranean-like zones.', NOW(), NOW()),
(@agr1, 'Grapes in Pakistan are mainly grown in:', '["Sindh", "Balochistan (Quetta, Pishin)", "Lahore", "Southern Punjab"]', 1, 'Agriculture', 'Medium', 'They need dry summers.', NOW(), NOW()),
(@agr1, 'Guava is famously grown in:', '["Quetta", "Skardu", "Hunza", "Larkana and Sheikhupura"]', 3, 'Agriculture', 'Medium', 'Allahabad Safeda is a well-known variety.', NOW(), NOW()),
(@agr1, 'Pomegranates in Pakistan are mainly grown in:', '["Thar", "Bahawalpur only", "Balochistan and KP", "Sindh coast"]', 2, 'Agriculture', 'Medium', 'Kandhari is a known variety.', NOW(), NOW()),
(@agr1, 'Bananas in Pakistan are mainly grown in:', '["Quetta", "Swat", "Sindh (Thatta, Hyderabad)", "Gilgit"]', 2, 'Agriculture', 'Medium', 'They need warm, humid conditions.', NOW(), NOW()),
(@agr1, 'Water use efficiency in agriculture means:', '["More crop per drop of water", "Flood irrigation only", "No irrigation", "Using more water"]', 0, 'Agriculture', 'Medium', 'Efficient methods include drip and laser levelling.', NOW(), NOW()),
(@agr1, 'Climate change affects Pakistan''s agriculture through:', '["Only more snow", "Heat stress, erratic rainfall, floods and glacial melt", "No effects", "Only cooler winters"]', 1, 'Agriculture', 'Medium', 'The 2022 floods destroyed crops widely.', NOW(), NOW()),
(@agr1, 'The 2022 floods in Pakistan mainly damaged crops in:', '["Sindh and Balochistan", "Islamabad", "Gilgit only", "Azad Kashmir only"]', 0, 'Agriculture', 'Medium', 'Cotton and rice were badly affected.', NOW(), NOW()),
(@agr1, 'Agricultural extension services aim to:', '["Transfer research and technology to farmers", "Collect taxes", "Build roads", "Run banks"]', 0, 'Agriculture', 'Medium', 'Field days and demonstrations are used.', NOW(), NOW()),
(@agr1, 'Farm mechanisation includes the use of:', '["Only hand tools", "Only labour", "Only animals", "Tractors, harvesters and seed drills"]', 3, 'Agriculture', 'Medium', 'It improves efficiency.', NOW(), NOW()),
(@agr1, 'A seed drill is used to:', '["Harvest crops", "Sow seeds in rows at uniform depth", "Spray pesticides", "Thresh grain"]', 1, 'Agriculture', 'Medium', 'It improves germination.', NOW(), NOW()),
(@agr1, 'A combine harvester:', '["Only sprays", "Only cuts crops", "Only ploughs", "Harvests, threshes and cleans grain in one operation"]', 3, 'Agriculture', 'Medium', 'It is widely used for wheat and rice.', NOW(), NOW()),
(@agr1, 'Mould-board plough is used for:', '["Primary tillage, turning over soil", "Threshing", "Spraying", "Harvesting"]', 0, 'Agriculture', 'Medium', 'Cultivators are used for secondary tillage.', NOW(), NOW()),
(@agr1, 'Soil testing helps farmers to:', '["Predict prices", "Apply the right type and amount of fertiliser", "Measure rainfall", "Count pests"]', 1, 'Agriculture', 'Medium', 'It avoids waste.', NOW(), NOW()),
(@agr1, 'Electrical conductivity (EC) of soil indicates its:', '["Salinity", "Texture", "Acidity", "Organic matter"]', 0, 'Agriculture', 'Medium', 'High EC means saline soil.', NOW(), NOW()),
(@agr1, 'A saline soil has:', '["High organic matter", "Acidic pH", "High soluble salts with EC above about 4 dS/m", "Very low salts"]', 2, 'Agriculture', 'Medium', 'White crusts often appear on the surface.', NOW(), NOW()),
(@agr1, 'Sodic soils have:', '["High organic matter", "High exchangeable sodium and poor structure", "Low sodium", "Acidic pH"]', 1, 'Agriculture', 'Medium', 'ESP above 15 indicates sodicity.', NOW(), NOW()),
(@agr1, 'Leaching of salts requires:', '["Drought", "Good drainage and adequate water", "Fertiliser", "Burning"]', 1, 'Agriculture', 'Medium', 'Salts are washed below the root zone.', NOW(), NOW()),
(@agr1, 'Halophytes are plants that:', '["Need acidic soils", "Grow only in water", "Cannot survive salt", "Tolerate high salinity"]', 3, 'Agriculture', 'Medium', 'Kallar grass is an example.', NOW(), NOW()),
(@agr1, 'Crop water requirement depends mainly on:', '["Soil colour", "Seed colour", "Farmer''s age", "Climate, crop type and growth stage"]', 3, 'Agriculture', 'Medium', 'Evapotranspiration is a key measure.', NOW(), NOW()),
(@agr1, 'Evapotranspiration is:', '["Rainfall", "Groundwater recharge", "Runoff", "Combined water loss from soil evaporation and plant transpiration"]', 3, 'Agriculture', 'Medium', 'It determines irrigation needs.', NOW(), NOW()),
(@agr1, 'Field capacity is the soil moisture:', '["At wilting", "At complete saturation", "Remaining after excess water has drained", "In dry soil"]', 2, 'Agriculture', 'Medium', 'Plants extract water between field capacity and wilting point.', NOW(), NOW()),
(@agr1, 'Permanent wilting point is the moisture level at which:', '["Soil is saturated", "Drainage occurs", "Plants cannot extract water and wilt permanently", "Seeds germinate"]', 2, 'Agriculture', 'Medium', 'Available water lies between field capacity and wilting point.', NOW(), NOW()),
(@agr1, 'Harvest index is the ratio of:', '["Seed to water", "Straw to root", "Price to cost", "Economic yield to total biological yield"]', 3, 'Agriculture', 'Medium', 'Modern wheat has a harvest index around 0.4–0.5.', NOW(), NOW()),
(@agr1, 'Yield gap means:', '["Price difference", "Difference between potential yield and actual farm yield", "Rainfall difference", "Area difference"]', 1, 'Agriculture', 'Medium', 'Pakistan''s yield gaps are large.', NOW(), NOW()),
(@agr1, 'Value addition in agriculture means:', '["Processing raw produce into higher-value products", "Selling raw produce only", "Wasting produce", "Storing produce only"]', 0, 'Agriculture', 'Medium', 'Examples: juice, jam and dried fruit.', NOW(), NOW()),
(@agr1, 'Organic farming avoids:', '["Biological control", "Synthetic fertilisers and pesticides", "Compost", "Crop rotation"]', 1, 'Agriculture', 'Medium', 'It relies on natural inputs.', NOW(), NOW()),
(@agr1, 'Food security exists when:', '["Food prices are high", "Only cities have food", "Food is exported", "All people at all times have access to sufficient, safe and nutritious food"]', 3, 'Agriculture', 'Medium', 'Availability, access, utilisation and stability are its pillars.', NOW(), NOW()),
(@agr1, 'The Food and Agriculture Organization (FAO) is headquartered in:', '["Rome", "Paris", "Geneva", "New York"]', 0, 'Agriculture', 'Medium', 'World Food Day is on 16 October.', NOW(), NOW()),
(@agr1, 'The International Rice Research Institute (IRRI) is in:', '["Thailand", "India", "The Philippines", "Pakistan"]', 2, 'Agriculture', 'Medium', 'It developed IR-8 rice.', NOW(), NOW()),
(@agr1, 'CIMMYT, the international maize and wheat centre, is based in:', '["USA", "India", "Kenya", "Mexico"]', 3, 'Agriculture', 'Medium', 'Borlaug worked there.', NOW(), NOW()),
(@agr1, 'A scientific officer in an agriculture department typically:', '["Builds roads", "Collects taxes", "Conducts research trials, advisory work and data analysis", "Manages banks"]', 2, 'Agriculture', 'Medium', 'Research results support farmers.', NOW(), NOW()),
(@agr1, 'A field trial design widely used in agricultural research is the:', '["Randomised Complete Block Design (RCBD)", "Census", "Case study", "Questionnaire"]', 0, 'Agriculture', 'Medium', 'Blocks control field variability.', NOW(), NOW()),
(@agr1, 'In agricultural experiments, replication helps to:', '["Increase bias", "Estimate experimental error and improve reliability", "Reduce sample size", "Avoid analysis"]', 1, 'Agriculture', 'Medium', 'Typically three or four replications are used.', NOW(), NOW()),
(@agr1, 'A garden officer would be mainly responsible for:', '["Accounting", "Legal advice", "Teaching", "Planning and maintaining gardens, lawns and nurseries"]', 3, 'Agriculture', 'Medium', 'Horticultural skills are needed.', NOW(), NOW()),
(@agr1, 'Topiary is the art of:', '["Irrigating lawns", "Grafting fruit trees", "Growing bonsai only", "Clipping shrubs into ornamental shapes"]', 3, 'Agriculture', 'Medium', 'Box and privet are commonly used.', NOW(), NOW()),
(@agr1, 'Bonsai is the art of:', '["Grafting roses", "Growing miniature trees in containers", "Arranging cut flowers", "Growing mushrooms"]', 1, 'Agriculture', 'Medium', 'It originated in China and Japan.', NOW(), NOW()),
(@agr1, 'Ikebana is the Japanese art of:', '["Tree miniaturisation", "Garden design", "Tea ceremony", "Flower arrangement"]', 3, 'Agriculture', 'Medium', 'It emphasises minimalism and form.', NOW(), NOW()),
(@agr1, 'A rockery in landscaping is:', '["A vegetable plot", "A garden feature of rocks with suitable plants", "A fruit orchard", "A lawn only"]', 1, 'Agriculture', 'Medium', 'Cacti and succulents are common.', NOW(), NOW()),
(@agr1, 'Succulents store water in their:', '["Seeds", "Flowers", "Fleshy leaves or stems", "Roots only"]', 2, 'Agriculture', 'Medium', 'Aloe vera is a succulent.', NOW(), NOW()),
(@agr1, 'Indoor plants help to:', '["Reduce oxygen", "Increase dust", "Improve aesthetics and may improve indoor air quality", "Spread disease"]', 2, 'Agriculture', 'Medium', 'Money plant and snake plant are popular.', NOW(), NOW()),
(@agr1, 'A wheat field gives 2,000 kg of grain and 3,000 kg of straw. Its harvest index is:', '["1.5", "0.40", "0.67", "0.60"]', 1, 'Agriculture', 'Hard', 'Harvest index = 2,000 ÷ 5,000.', NOW(), NOW()),
(@agr1, 'To apply 46 kg of nitrogen per acre using urea (46% N), the farmer needs:', '["100 kg of urea", "200 kg of urea", "21 kg of urea", "46 kg of urea"]', 0, 'Agriculture', 'Hard', '46 ÷ 0.46 = 100 kg.', NOW(), NOW()),
(@agr1, 'Rhizobium bacteria live in root nodules of:', '["Grasses only", "Fruit trees", "Leguminous plants", "Cereals"]', 2, 'Agriculture', 'Medium', 'They convert atmospheric nitrogen into ammonia.', NOW(), NOW()),
(@agr1, 'Azotobacter is a:', '["Weed", "Free-living nitrogen-fixing bacterium", "Insect pest", "Fungal pathogen"]', 1, 'Agriculture', 'Medium', 'It is used as a biofertiliser.', NOW(), NOW()),
(@agr1, 'Mycorrhizae are:', '["Viral diseases", "Weeds", "Symbiotic associations between fungi and plant roots", "Insect pests"]', 2, 'Agriculture', 'Medium', 'They improve phosphorus uptake.', NOW(), NOW()),
(@agr1, 'Blue-green algae (cyanobacteria) are used as biofertiliser mainly in:', '["Wheat fields", "Rice paddies", "Deserts", "Orchards"]', 1, 'Agriculture', 'Medium', 'They fix nitrogen in flooded fields.', NOW(), NOW()),
(@agr1, 'Gibberellic acid (GA3) sprays are used in grapes to:', '["Ripen fruit", "Increase berry size and loosen bunches", "Control weeds", "Kill insects"]', 1, 'Agriculture', 'Medium', 'It is a plant growth regulator.', NOW(), NOW()),
(@agr1, 'NAA (naphthalene acetic acid) is a synthetic:', '["Fungicide", "Herbicide only", "Auxin used for rooting and to reduce fruit drop", "Fertiliser"]', 2, 'Agriculture', 'Medium', 'It is used in nurseries.', NOW(), NOW()),
(@agr1, '2,4-D is a selective herbicide used to control:', '["Fungi", "Broadleaf weeds in cereal crops", "Insects", "Grassy weeds only"]', 1, 'Agriculture', 'Medium', 'It is a synthetic auxin.', NOW(), NOW()),
(@agr1, 'Glyphosate is a:', '["Insecticide", "Non-selective systemic herbicide", "Fungicide", "Selective broadleaf herbicide"]', 1, 'Agriculture', 'Medium', 'It kills most green plants.', NOW(), NOW()),
(@agr1, 'Integrated nutrient management combines:', '["Only chemical fertilisers", "No fertilisers", "Organic manures, biofertilisers and chemical fertilisers", "Only compost"]', 2, 'Agriculture', 'Medium', 'It sustains soil health.', NOW(), NOW()),
(@agr1, 'The light reaction of photosynthesis occurs in the:', '["Thylakoid membranes", "Mitochondria", "Cytoplasm", "Stroma"]', 0, 'Agriculture', 'Medium', 'The Calvin cycle occurs in the stroma.', NOW(), NOW()),
(@agr1, 'The gas released during photosynthesis is:', '["Methane", "Nitrogen", "Oxygen", "Carbon dioxide"]', 2, 'Agriculture', 'Medium', 'It comes from splitting water.', NOW(), NOW()),
(@agr1, 'Respiration in plants releases:', '["Oxygen only", "Carbon dioxide and energy", "Glucose", "Nitrogen"]', 1, 'Agriculture', 'Medium', 'It occurs day and night.', NOW(), NOW()),
(@agr1, 'Xylem transports:', '["Water and minerals from roots upward", "Sugars downward", "Hormones only", "Air"]', 0, 'Agriculture', 'Medium', 'Phloem transports sugars.', NOW(), NOW()),
(@agr1, 'Phloem transports:', '["Food (sugars) from leaves to other parts", "Water only", "Air", "Minerals only"]', 0, 'Agriculture', 'Medium', 'This is called translocation.', NOW(), NOW()),
(@agr1, 'Stomata open and close by the action of:', '["Xylem", "Phloem", "Root hairs", "Guard cells"]', 3, 'Agriculture', 'Medium', 'They regulate gas exchange and water loss.', NOW(), NOW()),
(@agr1, 'Seed germination requires:', '["Water, oxygen and suitable temperature", "Only fertiliser", "Only light", "Only soil"]', 0, 'Agriculture', 'Medium', 'Some seeds also need light.', NOW(), NOW()),
(@agr1, 'The embryonic root of a seed is called the:', '["Radicle", "Cotyledon", "Endosperm", "Plumule"]', 0, 'Agriculture', 'Medium', 'The plumule becomes the shoot.', NOW(), NOW()),
(@agr1, 'In cereal grains, stored food is mainly in the:', '["Radicle", "Cotyledon", "Seed coat", "Endosperm"]', 3, 'Agriculture', 'Medium', 'Wheat flour comes mainly from the endosperm.', NOW(), NOW()),
(@agr1, 'Field crops such as wheat and maize are monocots, which have:', '["Net venation always", "One cotyledon and parallel leaf veins", "Woody stems always", "Two cotyledons"]', 1, 'Agriculture', 'Medium', 'Wheat and maize are monocots.', NOW(), NOW()),
(@agr1, 'Crops such as beans and mango are dicots, which have:', '["One cotyledon", "Parallel veins only", "No roots", "Two cotyledons and usually net-veined leaves"]', 3, 'Agriculture', 'Medium', 'Beans and mango are dicots.', NOW(), NOW()),
(@agr1, 'Wheat varieties are developed in Pakistan mainly by:', '["Banks", "Textile mills", "Universities abroad only", "Provincial agricultural research institutes and NARC"]', 3, 'Agriculture', 'Medium', 'Ayub Agricultural Research Institute is a major centre.', NOW(), NOW()),
(@agr1, 'Ayub Agricultural Research Institute is located in:', '["Peshawar", "Faisalabad", "Tandojam", "Multan"]', 1, 'Agriculture', 'Medium', 'It is Punjab''s main agricultural research institute.', NOW(), NOW()),
(@agr1, 'Sindh Agriculture University is located at:', '["Hyderabad city centre", "Larkana", "Sukkur", "Tandojam"]', 3, 'Agriculture', 'Medium', 'It is Sindh''s main agricultural university.', NOW(), NOW()),
(@agr1, 'Karakoram Agricultural Research Institute for Northern Areas is located in:', '["Chitral", "Abbottabad", "Gilgit", "Skardu"]', 2, 'Agriculture', 'Medium', 'It serves high-mountain agriculture.', NOW(), NOW()),
(@agr1, 'Pakistan Agricultural Research Council''s main research centre (NARC) is in:', '["Lahore", "Faisalabad", "Karachi", "Islamabad"]', 3, 'Agriculture', 'Medium', 'NARC = National Agricultural Research Centre.', NOW(), NOW()),
(@agr1, 'Pakistan is among the world''s top producers of:', '["Coffee and tea", "Milk, mangoes, dates and cotton", "Bananas only", "Rubber and cocoa"]', 1, 'Agriculture', 'Medium', 'It is a major agricultural country.', NOW(), NOW()),
(@agr1, 'Pakistan''s main agricultural export by value is generally:', '["Sugar", "Wheat", "Rice", "Potato"]', 2, 'Agriculture', 'Medium', 'Basmati and non-basmati rice are both exported.', NOW(), NOW()),
(@agr1, 'Sugar beet in Pakistan is mainly grown in:', '["Thar", "Gilgit", "Khyber Pakhtunkhwa", "Sindh coast"]', 2, 'Agriculture', 'Medium', 'It is a minor sugar crop compared with cane.', NOW(), NOW()),
(@agr1, 'Tobacco in Pakistan is mainly grown in:', '["Sindh", "Balochistan", "Gilgit", "Khyber Pakhtunkhwa (Mardan, Swabi)"]', 3, 'Agriculture', 'Medium', 'Virginia tobacco is the main type.', NOW(), NOW()),
(@agr1, 'Tea cultivation in Pakistan is carried out at:', '["Shinkiari, Mansehra", "Thar", "Quetta", "Karachi"]', 0, 'Agriculture', 'Medium', 'The National Tea Research Institute is there.', NOW(), NOW()),
(@agr1, 'Saffron cultivation has been introduced in parts of:', '["Sindh delta", "Balochistan and Gilgit-Baltistan", "Cholistan only", "Karachi"]', 1, 'Agriculture', 'Medium', 'It is a high-value spice.', NOW(), NOW()),
(@agr1, 'Moringa is valued for its:', '["Rubber", "Highly nutritious leaves and pods", "Fibre", "Timber only"]', 1, 'Agriculture', 'Medium', 'It is drought-tolerant.', NOW(), NOW()),
(@agr1, 'Turmeric and ginger are propagated by:', '["Grafting", "Seeds", "Rhizomes", "Budding"]', 2, 'Agriculture', 'Medium', 'Rhizomes are underground stems.', NOW(), NOW()),
(@agr1, 'Garlic is propagated by:', '["Tubers", "Grafting", "Seeds", "Cloves"]', 3, 'Agriculture', 'Medium', 'Each clove grows into a new bulb.', NOW(), NOW()),
(@agr1, 'Sweet potato is propagated by:', '["Grafting", "Tubers", "Vine cuttings (slips)", "Seeds"]', 2, 'Agriculture', 'Medium', 'The edible part is a tuberous root.', NOW(), NOW()),
(@agr1, 'Strawberry is propagated by:', '["Seeds only", "Runners", "Air layering", "Grafting"]', 1, 'Agriculture', 'Medium', 'Runners root at nodes.', NOW(), NOW()),
(@agr1, 'Rose is commonly propagated by:', '["Bulbs", "Cuttings and T-budding", "Seeds only", "Tubers"]', 1, 'Agriculture', 'Medium', 'Rootstocks give vigour.', NOW(), NOW()),
(@agr1, 'Bulbous flowers include:', '["Marigold and petunia", "Rose and jasmine", "Sunflower and zinnia", "Tulip, narcissus and lily"]', 3, 'Agriculture', 'Medium', 'They grow from underground bulbs.', NOW(), NOW()),
(@agr1, 'Gladiolus is propagated by:', '["Seeds only", "Cuttings", "Corms", "Grafting"]', 2, 'Agriculture', 'Medium', 'A corm is a swollen stem base.', NOW(), NOW()),
(@agr1, 'Dahlia is propagated by:', '["Rhizomes", "Tuberous roots", "Corms", "Bulbs"]', 1, 'Agriculture', 'Medium', 'Cuttings are also used.', NOW(), NOW()),
(@agr1, 'Marigold is widely grown because it:', '["Needs cold climate", "Is a fruit", "Is easy to grow and repels some pests", "Is a fibre crop"]', 2, 'Agriculture', 'Medium', 'It is used in garlands.', NOW(), NOW()),
(@agr1, 'A lath house is used in nurseries to:', '["Dry crops", "Keep animals", "Provide partial shade for young plants", "Store tools"]', 2, 'Agriculture', 'Medium', 'Shade nets are a modern alternative.', NOW(), NOW()),
(@agr1, 'Potting mixture for nurseries commonly contains:', '["Only fertiliser", "Soil, sand and organic matter", "Only clay", "Only sand"]', 1, 'Agriculture', 'Medium', 'It should be well drained.', NOW(), NOW()),
(@agr1, 'Pinching in ornamental plants means:', '["Watering", "Removing the growing tip to encourage branching", "Spraying", "Fertilising"]', 1, 'Agriculture', 'Medium', 'It produces bushier plants.', NOW(), NOW()),
(@agr1, 'Disbudding in flowers like chrysanthemum means:', '["Removing all flowers", "Adding buds", "Removing side buds to get larger main flowers", "Pruning roots"]', 2, 'Agriculture', 'Medium', 'It is done for exhibition blooms.', NOW(), NOW()),
(@agr1, 'Lawn mowing height should be:', '["Only in winter", "As low as possible always", "Never mowed", "Kept at a moderate height to keep grass healthy"]', 3, 'Agriculture', 'Medium', 'Very short mowing stresses grass.', NOW(), NOW()),
(@agr1, 'Aeration of lawns is done to:', '["Kill grass", "Add weeds", "Relieve soil compaction and improve root growth", "Reduce water"]', 2, 'Agriculture', 'Medium', 'Small soil cores are removed.', NOW(), NOW()),
(@agr1, 'Top dressing of lawns involves:', '["Spreading a thin layer of soil or compost over the lawn", "Cutting grass", "Flooding", "Burning grass"]', 0, 'Agriculture', 'Medium', 'It levels and enriches the lawn.', NOW(), NOW()),
(@agr1, 'In landscape design, focal points are:', '["Features that draw attention, such as fountains or specimen trees", "Compost pits", "Weed patches", "Hidden areas"]', 0, 'Agriculture', 'Medium', 'They create visual interest.', NOW(), NOW()),
(@agr1, 'Xeriscaping means:', '["Landscaping with drought-tolerant plants to save water", "Flood irrigation", "Indoor gardening", "Using only lawns"]', 0, 'Agriculture', 'Medium', 'It suits arid regions.', NOW(), NOW()),
(@agr1, 'Cantonment and military gardens are typically maintained by:', '["Railway staff", "Teachers", "Garden officers and horticulture staff", "Bank staff"]', 2, 'Agriculture', 'Medium', 'They require planned upkeep.', NOW(), NOW()),
(@agr1, 'Avenue trees along roads should be:', '["Fruit trees only", "Weeds", "Hardy, shady and with non-invasive roots", "Thorny shrubs"]', 2, 'Agriculture', 'Medium', 'Neem, sheesham and amaltas are common.', NOW(), NOW()),
(@agr1, 'Sheesham (Dalbergia sissoo) in Pakistan has suffered from:', '["Potato blight", "Citrus canker", "Rice blast", "Dieback disease"]', 3, 'Agriculture', 'Medium', 'Large numbers died in Punjab.', NOW(), NOW()),
(@agr1, 'Eucalyptus is criticised in some areas because it:', '["Uses large amounts of water", "Has no timber value", "Is slow-growing", "Fixes nitrogen"]', 0, 'Agriculture', 'Medium', 'It can lower water tables.', NOW(), NOW()),
(@agr1, 'Conocarpus was widely planted in Karachi but is criticised because it:', '["Causes pollen allergies and damages underground infrastructure", "Is a fruit tree", "Needs no water", "Is native"]', 0, 'Agriculture', 'Medium', 'Its planting was later restricted.', NOW(), NOW()),
(@agr1, 'Neem is valued because it:', '["Is a fibre crop", "Has natural pesticidal and medicinal properties", "Produces rubber", "Needs cold climate"]', 1, 'Agriculture', 'Medium', 'Neem oil is used in organic pest control.', NOW(), NOW()),
(@agr1, 'The main agricultural season for planting fruit trees in Pakistan''s plains is:', '["Peak winter fog", "Peak summer (June)", "Spring (February–March) and monsoon (August–September)", "Any day of heatwave"]', 2, 'Agriculture', 'Medium', 'Deciduous trees are planted in winter dormancy.', NOW(), NOW()),
(@agr1, 'Deciduous fruit trees are best transplanted:', '["During fruiting", "During flowering", "In peak summer", "During winter dormancy"]', 3, 'Agriculture', 'Medium', 'They are leafless then.', NOW(), NOW()),
(@agr1, 'Frost damage to fruit blossoms can be reduced by:', '["Pruning in frost", "Fertiliser in frost", "Light irrigation and smoke or wind machines", "Removing mulch only"]', 2, 'Agriculture', 'Medium', 'Moist soil releases more heat.', NOW(), NOW()),
(@agr1, 'Sunburn of fruit trunks can be prevented by:', '["Whitewashing the trunk", "Over-watering", "Removing leaves", "Pruning roots"]', 0, 'Agriculture', 'Medium', 'White paint reflects sunlight.', NOW(), NOW()),
(@agr1, 'Chlorosis in citrus on alkaline soils is often due to deficiency of:', '["Sodium", "Calcium", "Nitrogen only", "Iron or zinc"]', 3, 'Agriculture', 'Medium', 'Chelated micronutrients are applied.', NOW(), NOW()),
(@agr1, 'Pest control by trapping male fruit flies uses:', '["Gypsum", "Lime", "Methyl eugenol baits", "Urea"]', 2, 'Agriculture', 'Medium', 'It is part of area-wide control.', NOW(), NOW());
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT t.`job_posting_id`, t.`question`, t.`options`, t.`correct`, t.`subject`, t.`difficulty`, t.`explanation`, t.`created_at`, t.`updated_at` FROM `tmp_new_mcqs` t
WHERE t.`job_posting_id` IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = t.`job_posting_id` AND x.`question` = t.`question`);
DROP TEMPORARY TABLE `tmp_new_mcqs`;

-- Assistant Librarian (Federal Medical College): new MCQ set(s)
SET @lib1 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-librarian-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@lib1 IS NULL, 'NOT FOUND: Assistant Librarian (Federal Medical College)', CONCAT('Assistant Librarian (Federal Medical College): job id ', @lib1)) AS status;
SET @has_new := (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @lib1 AND `subject` = 'Library Science');
SELECT IF(@has_new > 0, 'Library Science already present - existing questions will be skipped (safe to re-run)', 'Adding 300 Library Science MCQs') AS status;
DROP TEMPORARY TABLE IF EXISTS `tmp_new_mcqs`;
CREATE TEMPORARY TABLE `tmp_new_mcqs` LIKE `mcqs`;
INSERT INTO `tmp_new_mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`) VALUES
(@lib1, 'The Dewey Decimal Classification was devised by:', '["S. R. Ranganathan", "Paul Otlet", "Charles Cutter", "Melvil Dewey"]', 3, 'Library Science', 'Medium', 'It was first published in 1876.', NOW(), NOW()),
(@lib1, 'The DDC divides knowledge into how many main classes?', '["10", "21", "100", "26"]', 0, 'Library Science', 'Medium', 'They run from 000 to 900.', NOW(), NOW()),
(@lib1, 'In DDC, the class 500 covers:', '["Social sciences", "Technology", "Natural sciences and mathematics", "Literature"]', 2, 'Library Science', 'Medium', '600 covers technology (applied sciences).', NOW(), NOW()),
(@lib1, 'In DDC, the class 600 covers:', '["Pure sciences", "Technology (applied sciences)", "History", "Arts"]', 1, 'Library Science', 'Medium', 'Medicine (610) falls under 600.', NOW(), NOW()),
(@lib1, 'In DDC, medicine and health are classed at:', '["710", "510", "610", "310"]', 2, 'Library Science', 'Medium', 'It is part of Technology.', NOW(), NOW()),
(@lib1, 'In DDC, the class 300 covers:', '["Social sciences", "Religion", "Philosophy", "Language"]', 0, 'Library Science', 'Medium', 'It includes economics, law and education.', NOW(), NOW()),
(@lib1, 'In DDC, the class 200 covers:', '["Language", "Philosophy", "Religion", "History"]', 2, 'Library Science', 'Medium', 'Islam is classed at 297.', NOW(), NOW()),
(@lib1, 'In DDC, Islam is classed at:', '["294", "297", "281", "220"]', 1, 'Library Science', 'Medium', '220 is the Bible.', NOW(), NOW()),
(@lib1, 'In DDC, the class 800 covers:', '["Arts", "History", "Literature", "Language"]', 2, 'Library Science', 'Medium', 'Language is class 400.', NOW(), NOW()),
(@lib1, 'In DDC, the class 900 covers:', '["History and geography", "Religion", "Literature", "Technology"]', 0, 'Library Science', 'Medium', 'Biography is also included.', NOW(), NOW()),
(@lib1, 'In DDC, the class 000 covers:', '["Pure science", "Philosophy", "Religion", "Computer science, information and general works"]', 3, 'Library Science', 'Medium', 'Library science is at 020.', NOW(), NOW()),
(@lib1, 'In DDC, library and information science is classed at:', '["010", "020", "030", "070"]', 1, 'Library Science', 'Medium', '030 covers encyclopaedias.', NOW(), NOW()),
(@lib1, 'In DDC, the class 100 covers:', '["Religion", "Philosophy and psychology", "Social sciences", "Arts"]', 1, 'Library Science', 'Medium', 'Psychology is at 150.', NOW(), NOW()),
(@lib1, 'In DDC, the class 700 covers:', '["Arts and recreation", "Language", "Technology", "Literature"]', 0, 'Library Science', 'Medium', 'Sports are included here.', NOW(), NOW()),
(@lib1, 'The current print edition of DDC is:', '["DDC 23", "DDC 25", "DDC 21", "DDC 19"]', 0, 'Library Science', 'Medium', 'It was published in 2011; WebDewey is now continuously updated.', NOW(), NOW()),
(@lib1, 'DDC is described as:', '["A faceted scheme", "An analytico-synthetic scheme only", "An enumerative, hierarchical decimal scheme", "An alphabetical list"]', 2, 'Library Science', 'Medium', 'Ranganathan''s Colon scheme is faceted.', NOW(), NOW()),
(@lib1, 'Library of Congress Classification uses:', '["Only letters", "Letters and numbers (alphanumeric notation)", "Colons", "Only numbers"]', 1, 'Library Science', 'Medium', 'It has 21 main classes.', NOW(), NOW()),
(@lib1, 'In LCC, class Q covers:', '["Technology", "Medicine", "Science", "Law"]', 2, 'Library Science', 'Medium', 'R is medicine and T is technology.', NOW(), NOW()),
(@lib1, 'In LCC, class R covers:', '["Religion", "Agriculture", "Medicine", "Science"]', 2, 'Library Science', 'Medium', 'S is agriculture.', NOW(), NOW()),
(@lib1, 'In LCC, class K covers:', '["Music", "Education", "Law", "Military science"]', 2, 'Library Science', 'Medium', 'L is education; M is music.', NOW(), NOW()),
(@lib1, 'The Colon Classification was devised by:', '["Melvil Dewey", "Charles Cutter", "Henry Bliss", "S. R. Ranganathan"]', 3, 'Library Science', 'Medium', 'It was first published in 1933.', NOW(), NOW()),
(@lib1, 'PMEST in Colon Classification stands for:', '["Philosophy, Medicine, Engineering, Science and Technology", "Primary, Main, Extra, Secondary, Tertiary", "Place, Method, Era, Subject, Type", "Personality, Matter, Energy, Space and Time"]', 3, 'Library Science', 'Medium', 'These are fundamental categories.', NOW(), NOW()),
(@lib1, 'The Five Laws of Library Science were formulated by:', '["Jesse Shera", "Melvil Dewey", "S. R. Ranganathan", "Charles Cutter"]', 2, 'Library Science', 'Medium', 'They were published in 1931.', NOW(), NOW()),
(@lib1, 'The first law of library science is:', '["Every book its reader", "Books are for use", "Every reader his book", "Save the time of the reader"]', 1, 'Library Science', 'Medium', 'It emphasises access over preservation.', NOW(), NOW()),
(@lib1, '"Save the time of the reader" is Ranganathan''s:', '["Second law", "Fourth law", "Fifth law", "First law"]', 1, 'Library Science', 'Medium', 'It underlies good cataloguing and open access shelving.', NOW(), NOW()),
(@lib1, '"The library is a growing organism" is Ranganathan''s:', '["First law", "Third law", "Second law", "Fifth law"]', 3, 'Library Science', 'Medium', 'Libraries must plan for growth.', NOW(), NOW()),
(@lib1, '"Every book its reader" is Ranganathan''s:', '["First law", "Second law", "Fourth law", "Third law"]', 3, 'Library Science', 'Medium', 'Open shelves and displays support it.', NOW(), NOW()),
(@lib1, 'Universal Decimal Classification (UDC) was developed by:', '["Melvil Dewey", "Paul Otlet and Henri La Fontaine", "Bliss", "Ranganathan"]', 1, 'Library Science', 'Medium', 'It was based on DDC.', NOW(), NOW()),
(@lib1, 'Bibliographic Classification was devised by:', '["Charles Cutter", "Otlet", "Ranganathan", "Henry Evelyn Bliss"]', 3, 'Library Science', 'Medium', 'Its second edition (BC2) is fully faceted.', NOW(), NOW()),
(@lib1, 'Expansive Classification was developed by:', '["Charles Ammi Cutter", "Bliss", "Ranganathan", "Melvil Dewey"]', 0, 'Library Science', 'Medium', 'It influenced Library of Congress Classification.', NOW(), NOW()),
(@lib1, 'Cutter''s "Rules for a Dictionary Catalog" was published in:', '["1931", "1901", "1967", "1876"]', 3, 'Library Science', 'Medium', 'It stated the objectives of the catalogue.', NOW(), NOW()),
(@lib1, 'A call number consists of:', '["Barcode only", "ISBN only", "Accession number only", "Class number and book (author) number"]', 3, 'Library Science', 'Medium', 'It determines shelf location.', NOW(), NOW()),
(@lib1, 'An accession number is:', '["A unique serial number given to each item when added to the library", "The class number", "The ISBN", "The call number"]', 0, 'Library Science', 'Medium', 'It is recorded in the accession register.', NOW(), NOW()),
(@lib1, 'The accession register records:', '["Only fines", "Details of every item added to the library collection", "Only borrowers'' names", "Only staff attendance"]', 1, 'Library Science', 'Medium', 'It is a permanent record.', NOW(), NOW()),
(@lib1, 'Cutter-Sanborn tables are used to construct:', '["Class numbers", "Accession numbers", "Subject headings", "Author marks (book numbers)"]', 3, 'Library Science', 'Medium', 'They arrange books alphabetically within a class.', NOW(), NOW()),
(@lib1, 'AACR2 stands for:', '["Anglo-American Cataloguing Rules, second edition", "Asian Archive Classification Rules", "American Automated Cataloguing Rules 2", "Authority and Access Control Rules"]', 0, 'Library Science', 'Medium', 'It was published in 1978.', NOW(), NOW()),
(@lib1, 'AACR2 has been replaced by:', '["ISBD only", "RDA (Resource Description and Access)", "DDC", "MARC"]', 1, 'Library Science', 'Medium', 'RDA was released in 2010.', NOW(), NOW()),
(@lib1, 'MARC stands for:', '["Manual Access to Records Catalogue", "Metadata Access and Retrieval Code", "Main Author Record Code", "Machine-Readable Cataloguing"]', 3, 'Library Science', 'Medium', 'MARC 21 is the current format.', NOW(), NOW()),
(@lib1, 'In MARC 21, the field 245 contains the:', '["Title statement", "ISBN", "Main entry personal name", "Subject heading"]', 0, 'Library Science', 'Medium', 'Field 100 is the main personal name entry.', NOW(), NOW()),
(@lib1, 'In MARC 21, the field 100 contains:', '["ISBN", "Main entry – personal name", "Publication details", "Title"]', 1, 'Library Science', 'Medium', 'Field 260/264 covers publication.', NOW(), NOW()),
(@lib1, 'In MARC 21, the field 020 contains the:', '["ISBN", "Subject", "ISSN", "Title"]', 0, 'Library Science', 'Medium', 'Field 022 is the ISSN.', NOW(), NOW()),
(@lib1, 'MARC format was developed at the Library of Congress under the leadership of:', '["Ranganathan", "Melvil Dewey", "Henriette Avram", "Charles Cutter"]', 2, 'Library Science', 'Medium', 'It was developed in the 1960s.', NOW(), NOW()),
(@lib1, 'ISBD stands for:', '["International Subject Book Directory", "International System of Book Data", "Indexing Standard for Bibliographic Databases", "International Standard Bibliographic Description"]', 3, 'Library Science', 'Medium', 'It was developed by IFLA.', NOW(), NOW()),
(@lib1, 'ISBN currently consists of:', '["16 digits", "10 digits", "8 digits", "13 digits"]', 3, 'Library Science', 'Medium', 'It changed from 10 to 13 digits in 2007.', NOW(), NOW()),
(@lib1, 'ISSN is assigned to:', '["Theses", "Serial publications", "Maps", "Books only"]', 1, 'Library Science', 'Medium', 'It has 8 digits.', NOW(), NOW()),
(@lib1, 'The ISSN has how many digits?', '["8", "13", "10", "6"]', 0, 'Library Science', 'Medium', 'It is shown as two groups of four.', NOW(), NOW()),
(@lib1, 'Dublin Core metadata standard has a basic set of:', '["10 elements", "25 elements", "15 elements", "5 elements"]', 2, 'Library Science', 'Medium', 'It is used to describe digital resources.', NOW(), NOW()),
(@lib1, 'FRBR stands for:', '["Format Rules for Bibliographic Resources", "File Retrieval and Bibliographic Reference", "Functional Requirements for Bibliographic Records", "Federal Rules for Book Registration"]', 2, 'Library Science', 'Medium', 'It defines work, expression, manifestation and item.', NOW(), NOW()),
(@lib1, 'In FRBR, the physical copy of a book on the shelf is the:', '["Expression", "Work", "Manifestation", "Item"]', 3, 'Library Science', 'Medium', 'A manifestation is a particular edition.', NOW(), NOW()),
(@lib1, 'Library of Congress Subject Headings is abbreviated as:', '["LSH", "LCN", "LCC", "LCSH"]', 3, 'Library Science', 'Medium', 'It is the most widely used subject heading list.', NOW(), NOW()),
(@lib1, 'Sears List of Subject Headings is mainly used in:', '["Only national libraries", "Small and medium-sized libraries", "Only archives", "Only medical libraries"]', 1, 'Library Science', 'Medium', 'It is simpler than LCSH.', NOW(), NOW()),
(@lib1, 'MeSH (Medical Subject Headings) is produced by the:', '["Library of Congress", "US National Library of Medicine", "WHO", "British Library"]', 1, 'Library Science', 'Medium', 'It is used to index PubMed.', NOW(), NOW()),
(@lib1, 'The NLM Classification is used mainly for:', '["Music libraries", "Law libraries", "Medical and health sciences collections", "Children''s libraries"]', 2, 'Library Science', 'Medium', 'It uses classes QS–QZ and W.', NOW(), NOW()),
(@lib1, 'PubMed provides free access to:', '["Only newspapers", "Only patents", "Citations and abstracts of biomedical literature", "Only full-text novels"]', 2, 'Library Science', 'Medium', 'It is based on MEDLINE.', NOW(), NOW()),
(@lib1, 'HINARI, which gives developing countries access to health journals, is part of:', '["PubMed", "Scopus", "Research4Life", "JSTOR"]', 2, 'Library Science', 'Medium', 'It was launched by WHO with publishers.', NOW(), NOW()),
(@lib1, 'A main entry in cataloguing is:', '["Any added entry", "A cross-reference", "The principal entry under which a work is recorded", "The shelf list"]', 2, 'Library Science', 'Medium', 'Added entries provide additional access points.', NOW(), NOW()),
(@lib1, 'An added entry is:', '["The accession number", "A subject heading only", "The principal entry", "An additional access point such as co-author, title or series"]', 3, 'Library Science', 'Medium', 'It helps users find works.', NOW(), NOW()),
(@lib1, 'A "see" reference in a catalogue directs the user:', '["To related terms", "To the shelf", "To a broader term", "From a term not used to the term used"]', 3, 'Library Science', 'Medium', '"See also" directs to related terms.', NOW(), NOW()),
(@lib1, 'A "see also" reference directs users:', '["From unused terms", "To the call number", "To related headings", "To the circulation desk"]', 2, 'Library Science', 'Medium', 'It links related subjects.', NOW(), NOW()),
(@lib1, 'A shelf list is a record of items arranged:', '["By borrower", "Alphabetically by title", "In the order of call numbers as on the shelves", "By date of purchase"]', 2, 'Library Science', 'Medium', 'It is used for stock verification.', NOW(), NOW()),
(@lib1, 'OPAC stands for:', '["Official Public Accession Code", "Online Periodical Access Centre", "Open Public Archive Collection", "Online Public Access Catalogue"]', 3, 'Library Science', 'Medium', 'It replaced the card catalogue.', NOW(), NOW()),
(@lib1, 'The standard catalogue card size is:', '["10 x 10 cm", "30 x 20 cm", "12.5 cm x 7.5 cm (5 x 3 inches)", "20 x 15 cm"]', 2, 'Library Science', 'Medium', 'Cards were kept in catalogue cabinets.', NOW(), NOW()),
(@lib1, 'A dictionary catalogue arranges entries:', '["In a single alphabetical sequence of authors, titles and subjects", "By class numbers", "By date", "By accession number"]', 0, 'Library Science', 'Medium', 'A divided catalogue separates them.', NOW(), NOW()),
(@lib1, 'A classified catalogue arranges entries by:', '["Author alphabetically", "Date of purchase", "Class number", "Title alphabetically"]', 2, 'Library Science', 'Medium', 'It needs an alphabetical subject index.', NOW(), NOW()),
(@lib1, 'Copy cataloguing means:', '["Using catalogue records created by another library", "Creating original records", "Copying borrowers'' lists", "Photocopying books"]', 0, 'Library Science', 'Medium', 'It saves time and cost.', NOW(), NOW()),
(@lib1, 'OCLC WorldCat is:', '["The world''s largest union catalogue", "A classification scheme", "A cataloguing code", "A library association"]', 0, 'Library Science', 'Medium', 'OCLC is based in Ohio, USA.', NOW(), NOW()),
(@lib1, 'A union catalogue lists:', '["Holdings of one library only", "Only periodicals", "Holdings of several libraries", "Only theses"]', 2, 'Library Science', 'Medium', 'It supports inter-library loan.', NOW(), NOW()),
(@lib1, 'Z39.50 is a protocol for:', '["Searching and retrieving information from remote databases and catalogues", "Book binding", "RFID tagging", "Barcode printing"]', 0, 'Library Science', 'Medium', 'It allows catalogue sharing.', NOW(), NOW()),
(@lib1, 'Koha is:', '["A classification scheme", "An open-source integrated library system", "A cataloguing code", "A journal database"]', 1, 'Library Science', 'Medium', 'It was first developed in New Zealand.', NOW(), NOW()),
(@lib1, 'DSpace is widely used for:', '["Institutional repositories", "Book binding", "Classification", "Circulation only"]', 0, 'Library Science', 'Medium', 'It was developed by MIT and HP.', NOW(), NOW()),
(@lib1, 'Greenstone software is used for:', '["Building digital libraries", "Accounting", "Classification", "Circulation only"]', 0, 'Library Science', 'Medium', 'It was developed at the University of Waikato with UNESCO support.', NOW(), NOW()),
(@lib1, 'CDS/ISIS and WINISIS software were distributed by:', '["Library of Congress", "UNESCO", "OCLC", "IFLA"]', 1, 'Library Science', 'Medium', 'They were widely used in developing countries.', NOW(), NOW()),
(@lib1, 'An integrated library system (ILS) typically includes modules for:', '["Tax filing", "Payroll only", "Acquisition, cataloguing, circulation, serials and OPAC", "Hospital records"]', 2, 'Library Science', 'Medium', 'It automates library operations.', NOW(), NOW()),
(@lib1, 'RFID in libraries is used for:', '["Self-checkout, security and inventory", "Classification", "Reference service", "Cataloguing rules"]', 0, 'Library Science', 'Medium', 'Tags can be read without line of sight.', NOW(), NOW()),
(@lib1, 'Barcodes in libraries are used to:', '["Classify books", "Write abstracts", "Preserve books", "Identify items and borrowers quickly in circulation"]', 3, 'Library Science', 'Medium', 'They speed up issue and return.', NOW(), NOW()),
(@lib1, 'The HEC Digital Library in Pakistan provides:', '["Only newspapers", "Only print books", "Access to international e-journals and databases for universities", "Only Urdu books"]', 2, 'Library Science', 'Medium', 'It began under the National Digital Library Programme in 2004.', NOW(), NOW()),
(@lib1, 'Open access literature is:', '["Classified secret", "Printed only", "Available only to members", "Free to read online without subscription barriers"]', 3, 'Library Science', 'Medium', 'The Budapest Open Access Initiative was launched in 2002.', NOW(), NOW()),
(@lib1, 'Green open access refers to:', '["Printing on recycled paper", "Paid subscriptions", "Publishing in open-access journals", "Self-archiving of papers in repositories"]', 3, 'Library Science', 'Medium', 'Gold open access is publishing in OA journals.', NOW(), NOW()),
(@lib1, 'Gold open access refers to:', '["Publishing in open-access journals", "Subscription journals", "Self-archiving only", "Printed books"]', 0, 'Library Science', 'Medium', 'Authors may pay article processing charges.', NOW(), NOW()),
(@lib1, 'Creative Commons licences allow creators to:', '["Sell exclusive rights only", "Specify how others may reuse their work", "Remove copyright completely always", "Prevent all sharing"]', 1, 'Library Science', 'Medium', 'CC BY requires attribution.', NOW(), NOW()),
(@lib1, 'Plagiarism detection software commonly used in Pakistani universities is:', '["MARC", "DSpace", "Turnitin", "Koha"]', 2, 'Library Science', 'Medium', 'HEC has a plagiarism policy.', NOW(), NOW()),
(@lib1, 'A primary source of information is:', '["An encyclopaedia", "A textbook", "Original material such as research articles, theses and patents", "An index"]', 2, 'Library Science', 'Medium', 'Secondary sources interpret primary sources.', NOW(), NOW()),
(@lib1, 'A secondary source of information is:', '["A patent", "A diary", "One that describes or analyses primary sources, such as reviews and textbooks", "A thesis"]', 2, 'Library Science', 'Medium', 'Indexes and abstracts are secondary sources.', NOW(), NOW()),
(@lib1, 'A tertiary source of information includes:', '["Research articles", "Lab notebooks", "Theses", "Directories, guides to literature and bibliographies of bibliographies"]', 3, 'Library Science', 'Medium', 'They help locate primary and secondary sources.', NOW(), NOW()),
(@lib1, 'An almanac is a:', '["Map collection", "Yearly compilation of facts and statistics", "Biography", "Dictionary"]', 1, 'Library Science', 'Medium', 'Example: World Almanac.', NOW(), NOW()),
(@lib1, 'A gazetteer is a:', '["Telephone directory", "Book of quotations", "Geographical dictionary", "Biographical dictionary"]', 2, 'Library Science', 'Medium', 'It lists place names with descriptions.', NOW(), NOW()),
(@lib1, 'An atlas is a:', '["Collection of maps", "Encyclopaedia", "Dictionary", "Directory"]', 0, 'Library Science', 'Medium', 'Atlases are reference sources.', NOW(), NOW()),
(@lib1, '"Who''s Who" is an example of a:', '["Statistical source", "Geographical source", "Bibliography", "Biographical reference source"]', 3, 'Library Science', 'Medium', 'It gives information on living persons.', NOW(), NOW()),
(@lib1, 'The Encyclopaedia Britannica was first published in:', '["Edinburgh (1768–1771)", "New York (1950)", "London (1901)", "Paris (1751)"]', 0, 'Library Science', 'Medium', 'It is one of the oldest English encyclopaedias.', NOW(), NOW()),
(@lib1, 'Wikipedia is an example of a:', '["Primary source", "Peer-reviewed journal", "Library catalogue", "Collaborative online encyclopaedia"]', 3, 'Library Science', 'Medium', 'Information should be verified from reliable sources.', NOW(), NOW()),
(@lib1, 'A bibliography is:', '["An atlas", "A dictionary", "A biography", "A list of documents on a subject or by an author"]', 3, 'Library Science', 'Medium', 'National bibliographies list a country''s publications.', NOW(), NOW()),
(@lib1, 'The Pakistan National Bibliography is compiled by the:', '["PBS", "National Library of Pakistan", "HEC", "Pakistan Library Association"]', 1, 'Library Science', 'Medium', 'It lists books published in Pakistan.', NOW(), NOW()),
(@lib1, 'An index helps users to:', '["Bind books", "Read full texts", "Buy books", "Locate articles or information within documents"]', 3, 'Library Science', 'Medium', 'Periodical indexes are examples.', NOW(), NOW()),
(@lib1, 'An abstract is:', '["A brief summary of a document", "The full text", "A catalogue card", "A title only"]', 0, 'Library Science', 'Medium', 'Abstracting journals help users decide what to read.', NOW(), NOW()),
(@lib1, 'An informative abstract:', '["Is a review", "Summarises the main findings and data", "Is longer than the paper", "Only states what the document is about"]', 1, 'Library Science', 'Medium', 'An indicative abstract only describes coverage.', NOW(), NOW()),
(@lib1, 'Reference service in a library means:', '["Binding books", "Shelving books", "Cataloguing only", "Helping users find information to meet their needs"]', 3, 'Library Science', 'Medium', 'It includes ready reference and long-range enquiries.', NOW(), NOW()),
(@lib1, 'The reference interview is used to:', '["Check membership fees", "Recruit staff", "Clarify the user''s actual information need", "Fine users"]', 2, 'Library Science', 'Medium', 'Open and closed questions are used.', NOW(), NOW()),
(@lib1, 'Ready reference questions are:', '["Cataloguing problems", "Long research projects", "Shelf problems", "Quick factual queries answered from standard sources"]', 3, 'Library Science', 'Medium', 'Example: the capital of a country.', NOW(), NOW()),
(@lib1, 'Current Awareness Service (CAS) keeps users informed about:', '["Library rules", "Old books only", "Fines", "New publications and developments in their field"]', 3, 'Library Science', 'Medium', 'Contents pages and new arrivals lists are examples.', NOW(), NOW()),
(@lib1, 'Selective Dissemination of Information (SDI) was proposed by:', '["H. P. Luhn", "Ranganathan", "Garfield", "Dewey"]', 0, 'Library Science', 'Medium', 'It matches new documents with user profiles.', NOW(), NOW()),
(@lib1, 'KWIC index (Keyword in Context) was developed by:', '["Bradford", "Eugene Garfield", "Ranganathan", "H. P. Luhn"]', 3, 'Library Science', 'Medium', 'It was an early computer-generated index.', NOW(), NOW()),
(@lib1, 'Science Citation Index was developed by:', '["H. P. Luhn", "Eugene Garfield", "Bradford", "Lotka"]', 1, 'Library Science', 'Medium', 'It was launched in 1964.', NOW(), NOW()),
(@lib1, 'The journal impact factor was devised by:', '["Jorge Hirsch", "Eugene Garfield", "Bradford", "Lotka"]', 1, 'Library Science', 'Medium', 'It is published in Journal Citation Reports.', NOW(), NOW()),
(@lib1, 'The h-index was proposed by:', '["Bradford", "Jorge Hirsch (2005)", "Zipf", "Eugene Garfield"]', 1, 'Library Science', 'Medium', 'It measures productivity and citation impact of a researcher.', NOW(), NOW()),
(@lib1, 'Bradford''s law deals with:', '["Author productivity", "Citation half-life", "Word frequency", "Scattering of articles on a subject across journals"]', 3, 'Library Science', 'Medium', 'A small core of journals carries many relevant articles.', NOW(), NOW()),
(@lib1, 'Lotka''s law deals with:', '["Scattering of journals", "Library growth", "Scientific productivity of authors", "Word frequency"]', 2, 'Library Science', 'Medium', 'The number of authors with n papers is about 1/n² of those with one.', NOW(), NOW()),
(@lib1, 'Zipf''s law deals with:', '["Journal scattering", "Frequency of words in texts", "Author productivity", "Citation analysis only"]', 1, 'Library Science', 'Medium', 'A word''s frequency is inversely proportional to its rank.', NOW(), NOW()),
(@lib1, 'Bibliometrics is the:', '["Classification of books", "Quantitative analysis of publications and citations", "Preservation of manuscripts", "Binding of books"]', 1, 'Library Science', 'Medium', 'Scientometrics applies it to science.', NOW(), NOW()),
(@lib1, 'Boolean operator AND in searching:', '["Narrows a search by requiring all terms", "Searches phrases only", "Excludes terms", "Broadens a search"]', 0, 'Library Science', 'Medium', 'OR broadens; NOT excludes.', NOW(), NOW()),
(@lib1, 'Boolean operator OR in searching:', '["Excludes terms", "Broadens a search to include either term", "Searches exact phrases", "Narrows a search"]', 1, 'Library Science', 'Medium', 'It is useful for synonyms.', NOW(), NOW()),
(@lib1, 'Boolean operator NOT:', '["Searches by author only", "Excludes records containing a term", "Includes all terms", "Broadens the search"]', 1, 'Library Science', 'Medium', 'It should be used carefully.', NOW(), NOW()),
(@lib1, 'Truncation in searching (e.g. librar*) retrieves:', '["Synonyms only", "Only exact words", "Variant word endings such as library, libraries and librarian", "Opposite terms"]', 2, 'Library Science', 'Medium', 'The symbol varies by database.', NOW(), NOW()),
(@lib1, 'Precision in information retrieval is the:', '["Proportion of relevant documents retrieved", "Total documents", "Proportion of retrieved documents that are relevant", "Search time"]', 2, 'Library Science', 'Medium', 'Recall is the other measure.', NOW(), NOW()),
(@lib1, 'Recall in information retrieval is the:', '["Speed of search", "Proportion of all relevant documents that are retrieved", "Proportion of retrieved that are relevant", "Cost of search"]', 1, 'Library Science', 'Medium', 'There is often a trade-off with precision.', NOW(), NOW()),
(@lib1, 'A thesaurus in information retrieval provides:', '["Controlled vocabulary with broader, narrower and related terms", "Definitions only", "Maps", "Biographies"]', 0, 'Library Science', 'Medium', 'ERIC Thesaurus is an example.', NOW(), NOW()),
(@lib1, 'Natural language searching uses:', '["Words as they appear in documents", "Only controlled vocabulary", "Only class numbers", "Only call numbers"]', 0, 'Library Science', 'Medium', 'It is used by web search engines.', NOW(), NOW()),
(@lib1, 'Information literacy means:', '["Ability to read only", "Knowledge of one language", "Typing speed", "Ability to find, evaluate and use information effectively"]', 3, 'Library Science', 'Medium', 'Libraries teach it to users.', NOW(), NOW()),
(@lib1, 'Grey literature includes:', '["Textbooks", "Newspapers only", "Bestselling novels", "Reports, theses and conference papers not commercially published"]', 3, 'Library Science', 'Medium', 'It is often hard to locate.', NOW(), NOW()),
(@lib1, 'Collection development involves:', '["Only cataloguing", "Selecting and acquiring materials to meet user needs", "Only binding", "Only weeding"]', 1, 'Library Science', 'Medium', 'A written collection development policy guides it.', NOW(), NOW()),
(@lib1, 'Weeding in libraries means:', '["Removing outdated or worn materials from the collection", "Cataloguing books", "Adding new books", "Cleaning shelves only"]', 0, 'Library Science', 'Medium', 'The CREW method is a common guide.', NOW(), NOW()),
(@lib1, 'The CREW method stands for:', '["Circulation, Reading, Exhibition and Weeding", "Cataloguing, Reference, Exchange and Writing", "Continuous Review, Evaluation and Weeding", "Collection, Retrieval, Evaluation and Withdrawal"]', 2, 'Library Science', 'Medium', 'It helps systematic weeding.', NOW(), NOW()),
(@lib1, 'Acquisition in libraries includes:', '["Only cataloguing", "Only reference", "Only circulation", "Ordering, receiving and paying for materials"]', 3, 'Library Science', 'Medium', 'Gifts and exchanges are also acquisition methods.', NOW(), NOW()),
(@lib1, 'Standing orders are used for:', '["Staff recruitment", "Continuing publications such as series and annuals", "Single books", "Furniture"]', 1, 'Library Science', 'Medium', 'Each new volume is supplied automatically.', NOW(), NOW()),
(@lib1, 'An approval plan allows a library to:', '["Approve budgets only", "Receive books from a vendor on approval for selection", "Approve staff leave", "Approve fines"]', 1, 'Library Science', 'Medium', 'Unwanted books can be returned.', NOW(), NOW()),
(@lib1, 'Legal deposit requires publishers to:', '["Deposit copies of their publications with designated libraries", "Translate books", "Destroy old books", "Sell books abroad"]', 0, 'Library Science', 'Medium', 'It builds national collections.', NOW(), NOW()),
(@lib1, 'Periodicals (serials) are publications that:', '["Are published once only", "Are issued in successive parts at intervals", "Are manuscripts", "Are maps"]', 1, 'Library Science', 'Medium', 'Journals, magazines and newspapers are serials.', NOW(), NOW()),
(@lib1, 'The Kardex system is used for:', '["Recording receipt of serial issues", "Classification", "Accounting", "Circulation of books"]', 0, 'Library Science', 'Medium', 'It is a visible card system.', NOW(), NOW()),
(@lib1, 'Back volumes of journals are often:', '["Lent to anyone permanently", "Bound for preservation", "Sold", "Discarded immediately"]', 1, 'Library Science', 'Medium', 'Binding protects issues from loss.', NOW(), NOW()),
(@lib1, 'Circulation (lending) section is responsible for:', '["Classification", "Cataloguing", "Issue and return of materials to users", "Purchasing"]', 2, 'Library Science', 'Medium', 'It also handles reservations and fines.', NOW(), NOW()),
(@lib1, 'The Browne charging system uses:', '["Reader''s tickets (pockets) and book cards", "Computers only", "Barcodes only", "Registers only"]', 0, 'Library Science', 'Medium', 'It was common before automation.', NOW(), NOW()),
(@lib1, 'The Newark charging system uses:', '["No records", "Only tickets", "RFID only", "Book cards and borrower registration cards with date stamping"]', 3, 'Library Science', 'Medium', 'It provides records of who borrowed what.', NOW(), NOW()),
(@lib1, 'Inter-library loan (ILL) means:', '["Exchanging staff", "Selling books", "Lending only within the library", "Borrowing material from another library for a user"]', 3, 'Library Science', 'Medium', 'Document delivery is a related service.', NOW(), NOW()),
(@lib1, 'A reserve (short-loan) collection usually contains:', '["Rare books only", "High-demand materials for short loans", "Discarded books", "Damaged books"]', 1, 'Library Science', 'Medium', 'It is common in academic libraries.', NOW(), NOW()),
(@lib1, 'Stock verification (stock taking) in libraries is done to:', '["Purchase new books", "Recruit staff", "Check physical presence of items against records", "Increase fines"]', 2, 'Library Science', 'Medium', 'Losses are reported and written off.', NOW(), NOW()),
(@lib1, 'Open access shelving system means:', '["Books are kept in closed stacks", "Only staff can access shelves", "Users can browse shelves directly", "Books are not catalogued"]', 2, 'Library Science', 'Medium', 'It supports Ranganathan''s laws.', NOW(), NOW()),
(@lib1, 'Closed access system means:', '["Books are not lent", "Users browse freely", "No catalogue is used", "Users request items and staff retrieve them"]', 3, 'Library Science', 'Medium', 'It is used for rare and valuable collections.', NOW(), NOW()),
(@lib1, 'Shelf reading means:', '["Checking books are in correct call number order", "Cleaning shelves", "Reading books on the shelf", "Counting shelves"]', 0, 'Library Science', 'Medium', 'Misplaced books become "lost".', NOW(), NOW()),
(@lib1, 'A library''s annual report usually includes:', '["Only photographs", "Statistics of collection, use, services and budget", "Only rules", "Only staff names"]', 1, 'Library Science', 'Medium', 'It informs authorities and users.', NOW(), NOW()),
(@lib1, 'Library budgeting methods include:', '["Line-item, programme and zero-based budgeting", "Only fines", "Only donations", "Only guesswork"]', 0, 'Library Science', 'Medium', 'Zero-based budgeting justifies each item afresh.', NOW(), NOW()),
(@lib1, 'POSDCORB, a management acronym, was given by:', '["Luther Gulick", "Ranganathan", "Peter Drucker", "Henri Fayol"]', 0, 'Library Science', 'Medium', 'Planning, Organising, Staffing, Directing, Co-ordinating, Reporting, Budgeting.', NOW(), NOW()),
(@lib1, 'SWOT analysis examines:', '["Staff, work, output and time", "Sales, wages, orders and taxes", "Strengths, weaknesses, opportunities and threats", "Services, wishes, options and targets"]', 2, 'Library Science', 'Medium', 'It is used in strategic planning.', NOW(), NOW()),
(@lib1, 'Total Quality Management (TQM) in libraries focuses on:', '["Only cost cutting", "Only staff discipline", "Only automation", "Continuous improvement and user satisfaction"]', 3, 'Library Science', 'Medium', 'Users are central.', NOW(), NOW()),
(@lib1, 'LibQUAL+ is a tool for:', '["Classification", "Cataloguing", "Automation", "Measuring users'' perceptions of library service quality"]', 3, 'Library Science', 'Medium', 'It was developed by the Association of Research Libraries.', NOW(), NOW()),
(@lib1, 'Preservation of library materials aims to:', '["Sell rare books", "Destroy old books", "Prolong the life of materials and their information", "Only digitise"]', 2, 'Library Science', 'Medium', 'It includes environmental control and repair.', NOW(), NOW()),
(@lib1, 'Conservation refers to:', '["General storage only", "Treatment of individual damaged items", "Weeding", "Purchasing"]', 1, 'Library Science', 'Medium', 'Conservators repair and stabilise items.', NOW(), NOW()),
(@lib1, 'The ideal relative humidity for storing paper-based materials is about:', '["100%", "45–55%", "10–20%", "80–90%"]', 1, 'Library Science', 'Medium', 'High humidity encourages mould.', NOW(), NOW()),
(@lib1, 'Acidic paper deteriorates because of:', '["Too much light only", "Ink colour", "Acid hydrolysis of cellulose fibres", "Book size"]', 2, 'Library Science', 'Medium', 'Deacidification can slow the process.', NOW(), NOW()),
(@lib1, 'Silverfish and bookworms are:', '["Library software", "Classification symbols", "Insects that damage books", "Binding tools"]', 2, 'Library Science', 'Medium', 'Pest control and clean storage help.', NOW(), NOW()),
(@lib1, 'Foxing on paper refers to:', '["Brownish spots caused by mould or iron impurities", "Water stains only", "Torn pages", "Pencil marks"]', 0, 'Library Science', 'Medium', 'It is common in old books.', NOW(), NOW()),
(@lib1, 'Microfilm is used in libraries for:', '["Fines", "Long-term preservation and space saving", "Cataloguing", "Book binding"]', 1, 'Library Science', 'Medium', 'It can last for centuries under proper storage.', NOW(), NOW()),
(@lib1, 'Digitisation of rare manuscripts helps to:', '["Provide access while reducing handling of originals", "Increase handling", "Destroy originals", "Prevent access"]', 0, 'Library Science', 'Medium', 'Originals must still be preserved.', NOW(), NOW()),
(@lib1, 'Digital preservation addresses the problem of:', '["Insect damage only", "Technology obsolescence and media decay", "Shelving", "Fines"]', 1, 'Library Science', 'Medium', 'Strategies include migration and emulation.', NOW(), NOW()),
(@lib1, 'A national library''s main functions include:', '["Lending textbooks to schools only", "Running universities", "Collecting and preserving the national imprint and compiling the national bibliography", "Publishing newspapers"]', 2, 'Library Science', 'Medium', 'It is the apex library of a country.', NOW(), NOW()),
(@lib1, 'The National Library of Pakistan is located in:', '["Peshawar", "Karachi", "Lahore", "Islamabad"]', 3, 'Library Science', 'Medium', 'Its building was inaugurated in 1993.', NOW(), NOW()),
(@lib1, 'The largest library in the world by collection size is:', '["The Bodleian Library", "The Library of Congress", "The National Library of China", "The British Library"]', 1, 'Library Science', 'Medium', 'It is in Washington, D.C.', NOW(), NOW()),
(@lib1, 'The ancient Library of Alexandria was in:', '["Egypt", "Iraq", "Italy", "Greece"]', 0, 'Library Science', 'Medium', 'It was one of the largest libraries of the ancient world.', NOW(), NOW()),
(@lib1, 'Bait-ul-Hikmah, a famous library and research centre, flourished in:', '["Cordoba", "Baghdad", "Cairo", "Damascus"]', 1, 'Library Science', 'Medium', 'It was supported by the Abbasid caliphs.', NOW(), NOW()),
(@lib1, 'The Quaid-e-Azam Library is located in:', '["Bagh-e-Jinnah, Lahore", "Islamabad", "Karachi", "Quetta"]', 0, 'Library Science', 'Medium', 'It occupies a historic building.', NOW(), NOW()),
(@lib1, 'The Punjab Public Library in Lahore was established in:', '["1947", "1915", "1960", "1884"]', 3, 'Library Science', 'Medium', 'It is one of the oldest public libraries in Pakistan.', NOW(), NOW()),
(@lib1, 'The first formal library training course in the subcontinent was started at the University of the Punjab in 1915 by:', '["Dr. Abdul Moid", "Melvil Dewey", "S. R. Ranganathan", "Asa Don Dickinson"]', 3, 'Library Science', 'Medium', 'It was a pioneering library school in Asia.', NOW(), NOW()),
(@lib1, 'The Pakistan Library Association was founded in:', '["1957", "1947", "1990", "1970"]', 0, 'Library Science', 'Medium', 'It promotes librarianship in Pakistan.', NOW(), NOW()),
(@lib1, 'Dr. Abdul Moid is remembered as a pioneer of:', '["Medicine", "Library science education in Pakistan", "Nuclear physics", "Engineering"]', 1, 'Library Science', 'Medium', 'He helped establish library education at Karachi University.', NOW(), NOW()),
(@lib1, 'IFLA stands for:', '["Institute for Library Automation", "International Forum of Library Administrators", "International Federation of Literary Authors", "International Federation of Library Associations and Institutions"]', 3, 'Library Science', 'Medium', 'It was founded in 1927 and is headquartered in The Hague.', NOW(), NOW()),
(@lib1, 'The UNESCO Public Library Manifesto was first issued in:', '["1931", "2001", "1949", "1972"]', 2, 'Library Science', 'Medium', 'It was revised in 1994 and 2022.', NOW(), NOW()),
(@lib1, 'A public library is mainly intended to serve:', '["The general public free of charge", "Only researchers", "Only government officials", "Only students"]', 0, 'Library Science', 'Medium', 'It supports lifelong learning.', NOW(), NOW()),
(@lib1, 'An academic library serves:', '["Universities, colleges and their users", "Hospitals only", "The general public only", "Children only"]', 0, 'Library Science', 'Medium', 'It supports teaching and research.', NOW(), NOW()),
(@lib1, 'A special library serves:', '["Only schools", "A specific organisation or subject area", "The general public", "Only children"]', 1, 'Library Science', 'Medium', 'Medical, law and corporate libraries are examples.', NOW(), NOW()),
(@lib1, 'A medical college library mainly supports:', '["Children''s literature", "Engineering", "Fiction reading only", "Medical education, research and clinical practice"]', 3, 'Library Science', 'Medium', 'It provides journals, textbooks and databases.', NOW(), NOW()),
(@lib1, 'Evidence-based medicine relies heavily on resources such as:', '["Cochrane Library and PubMed", "Atlases", "Novels", "Newspapers only"]', 0, 'Library Science', 'Medium', 'Librarians help clinicians search the literature.', NOW(), NOW()),
(@lib1, 'The Cochrane Library mainly provides:', '["Hospital directories", "Systematic reviews of healthcare interventions", "Drug prices", "Medical textbooks"]', 1, 'Library Science', 'Medium', 'It is a key evidence source.', NOW(), NOW()),
(@lib1, 'A systematic review:', '["Is a personal opinion", "Is a textbook chapter", "Is a single study", "Comprehensively identifies and synthesises research on a question"]', 3, 'Library Science', 'Medium', 'Librarians often design search strategies for them.', NOW(), NOW()),
(@lib1, 'Scopus and Web of Science are:', '["Library software", "Cataloguing codes", "Classification schemes", "Citation and abstract databases"]', 3, 'Library Science', 'Medium', 'They are used for literature searches and bibliometrics.', NOW(), NOW()),
(@lib1, 'Google Scholar is a:', '["Library classification", "Cataloguing code", "Paid database only", "Freely accessible search engine for scholarly literature"]', 3, 'Library Science', 'Medium', 'It indexes articles, theses and books.', NOW(), NOW()),
(@lib1, 'An e-book is:', '["A printed manual", "A book in electronic form", "A book about electronics", "An encyclopaedia only"]', 1, 'Library Science', 'Medium', 'E-books need reading devices or software.', NOW(), NOW()),
(@lib1, 'A citation style such as APA or Vancouver is used to:', '["Classify books", "Format references consistently", "Catalogue books", "Bind journals"]', 1, 'Library Science', 'Medium', 'Vancouver style is common in medicine.', NOW(), NOW()),
(@lib1, 'Reference management software includes:', '["MARC and AACR2", "DDC and LCC", "Koha and DSpace", "Zotero, Mendeley and EndNote"]', 3, 'Library Science', 'Medium', 'They organise citations and bibliographies.', NOW(), NOW()),
(@lib1, 'The DOI (Digital Object Identifier) is used to:', '["Catalogue maps", "Number pages", "Permanently identify and link digital documents", "Classify books"]', 2, 'Library Science', 'Medium', 'It is common for journal articles.', NOW(), NOW()),
(@lib1, 'ORCID provides:', '["A classification number", "A journal ranking", "A library card", "A unique persistent identifier for researchers"]', 3, 'Library Science', 'Medium', 'It distinguishes authors with similar names.', NOW(), NOW()),
(@lib1, 'Copyright protects:', '["The expression of original works", "Government laws", "Facts", "Ideas themselves"]', 0, 'Library Science', 'Medium', 'In Pakistan, copyright is governed by the Copyright Ordinance 1962.', NOW(), NOW()),
(@lib1, 'Fair use (fair dealing) allows:', '["Unlimited copying", "Selling copies", "Limited use of copyrighted material for purposes such as research and education", "Removing author names"]', 2, 'Library Science', 'Medium', 'Libraries rely on it for photocopying limits.', NOW(), NOW()),
(@lib1, 'The Intellectual Property Organisation of Pakistan (IPO-Pakistan) deals with:', '["Book binding", "Archives only", "Copyright, trademarks and patents", "Library classification"]', 2, 'Library Science', 'Medium', 'It was established in 2005.', NOW(), NOW()),
(@lib1, 'Archives differ from libraries in that archives mainly hold:', '["Published books", "Periodicals only", "Children''s books", "Unique records of organisations and individuals"]', 3, 'Library Science', 'Medium', 'Archival materials are arranged by provenance.', NOW(), NOW()),
(@lib1, 'The principle of provenance in archives means:', '["Records of one creator are kept together and not mixed with others", "Records are arranged by subject", "Records are arranged by size", "Records are destroyed after use"]', 0, 'Library Science', 'Medium', '"Respect des fonds" is a related principle.', NOW(), NOW()),
(@lib1, 'The National Archives of Pakistan is located in:', '["Karachi", "Lahore", "Islamabad", "Peshawar"]', 2, 'Library Science', 'Medium', 'It preserves government records including Quaid-e-Azam papers.', NOW(), NOW()),
(@lib1, 'A manuscript is:', '["A printed book", "A digital file", "A map only", "A handwritten document"]', 3, 'Library Science', 'Medium', 'Manuscript libraries preserve them.', NOW(), NOW()),
(@lib1, 'Incunabula are:', '["Modern e-books", "Children''s books", "Books printed in Europe before 1501", "Handwritten manuscripts"]', 2, 'Library Science', 'Medium', 'The word means "cradle" (of printing).', NOW(), NOW()),
(@lib1, 'Johannes Gutenberg is credited with:', '["Devising DDC", "Inventing paper", "Introducing movable-type printing in Europe (c. 1450)", "Founding the British Library"]', 2, 'Library Science', 'Medium', 'The Gutenberg Bible is famous.', NOW(), NOW()),
(@lib1, 'Paper was invented in:', '["China", "Egypt", "India", "Greece"]', 0, 'Library Science', 'Medium', 'Cai Lun is credited around 105 CE.', NOW(), NOW()),
(@lib1, 'Papyrus was used as a writing material in ancient:', '["India", "Persia", "Egypt", "China"]', 2, 'Library Science', 'Medium', 'It was made from a reed plant.', NOW(), NOW()),
(@lib1, 'Parchment was made from:', '["Plant reeds", "Clay", "Animal skin", "Palm leaves"]', 2, 'Library Science', 'Medium', 'Vellum is fine parchment from calfskin.', NOW(), NOW()),
(@lib1, 'The binding style in which leather covers spine and corners only is called:', '["Full binding", "Quarter binding", "Half binding", "Library binding"]', 2, 'Library Science', 'Medium', 'Quarter binding covers only the spine.', NOW(), NOW()),
(@lib1, 'Library binding is designed for:', '["Cheap paperbacks", "Single use", "Durability under heavy use", "Decoration only"]', 2, 'Library Science', 'Medium', 'It uses strong sewing and materials.', NOW(), NOW()),
(@lib1, 'The verso of a leaf is the:', '["Front (right-hand) page", "Title page", "Cover", "Back (left-hand) page"]', 3, 'Library Science', 'Medium', 'The recto is the right-hand page.', NOW(), NOW()),
(@lib1, 'The title page of a book is the chief source of information for:', '["Binding", "Cataloguing", "Pricing", "Shelving"]', 1, 'Library Science', 'Medium', 'It gives title, author and publisher.', NOW(), NOW()),
(@lib1, 'The colophon in a book traditionally gives:', '["Publication details, often at the end", "Preface", "Table of contents", "Index"]', 0, 'Library Science', 'Medium', 'It was common in early printed books.', NOW(), NOW()),
(@lib1, 'An imprint in cataloguing includes:', '["Place of publication, publisher and date", "Author only", "Subject only", "Title only"]', 0, 'Library Science', 'Medium', 'It is recorded in the publication area.', NOW(), NOW()),
(@lib1, 'Collation (physical description) records:', '["Subject headings", "Call number", "Pages, illustrations and size", "Price"]', 2, 'Library Science', 'Medium', 'It appears in the physical description area.', NOW(), NOW()),
(@lib1, 'A festschrift is:', '["A collection of writings honouring a scholar", "A periodical", "A bibliography", "A dictionary"]', 0, 'Library Science', 'Medium', 'Contributions come from colleagues and students.', NOW(), NOW()),
(@lib1, 'A monograph is:', '["A journal", "A newspaper", "An annual report series", "A non-serial publication complete in one or a finite number of parts"]', 3, 'Library Science', 'Medium', 'Most books are monographs.', NOW(), NOW()),
(@lib1, 'A preprint is:', '["A thesis", "A reprinted old book", "A version of a research paper before peer review and publication", "A newspaper"]', 2, 'Library Science', 'Medium', 'Repositories such as arXiv host preprints.', NOW(), NOW()),
(@lib1, 'Peer review is:', '["Library cataloguing", "Indexing", "Review by friends", "Evaluation of research by experts before publication"]', 3, 'Library Science', 'Medium', 'It helps maintain quality.', NOW(), NOW()),
(@lib1, 'Predatory journals are:', '["Exploitative journals that charge fees without proper peer review", "Library catalogues", "High-quality open access journals", "Government gazettes"]', 0, 'Library Science', 'Medium', 'Librarians help authors identify them.', NOW(), NOW()),
(@lib1, 'The HEC Journal Recognition System (HJRS) is used to:', '["Catalogue books", "Lend books", "Bind journals", "Classify and recognise journals for academic purposes in Pakistan"]', 3, 'Library Science', 'Medium', 'It replaced earlier HEC journal lists.', NOW(), NOW()),
(@lib1, 'User education programmes in libraries aim to:', '["Teach users how to use library resources effectively", "Restrict users", "Fine users", "Remove users"]', 0, 'Library Science', 'Medium', 'They include orientation and instruction sessions.', NOW(), NOW()),
(@lib1, 'User studies are carried out to:', '["Count books", "Bind books", "Understand users'' information needs and behaviour", "Classify books"]', 2, 'Library Science', 'Medium', 'Results guide services.', NOW(), NOW()),
(@lib1, 'A library committee in an institution usually:', '["Repairs books", "Advises on library policy and budget", "Shelves books", "Catalogues books"]', 1, 'Library Science', 'Medium', 'It includes faculty and the librarian.', NOW(), NOW()),
(@lib1, 'Library staffing standards often relate staff numbers to:', '["Collection size, users and services", "Building colour", "Number of chairs only", "Weather"]', 0, 'Library Science', 'Medium', 'Professional and support staff are distinguished.', NOW(), NOW()),
(@lib1, 'A Library Assistant typically handles:', '["Policy making", "Recruitment of librarians", "Routine tasks such as circulation, shelving and processing", "Budget approval"]', 2, 'Library Science', 'Medium', 'An Assistant Librarian supervises such tasks.', NOW(), NOW()),
(@lib1, 'Technical services in a library include:', '["Acquisition, cataloguing, classification and processing", "Circulation only", "User education", "Reference service"]', 0, 'Library Science', 'Medium', 'They prepare materials for use.', NOW(), NOW()),
(@lib1, 'Public services in a library include:', '["Cataloguing", "Circulation, reference and user education", "Acquisition", "Binding"]', 1, 'Library Science', 'Medium', 'They involve direct contact with users.', NOW(), NOW()),
(@lib1, 'Processing of a new book includes:', '["Only buying it", "Only reading it", "Accessioning, stamping, labelling and attaching date slips or barcodes", "Only shelving it"]', 2, 'Library Science', 'Medium', 'It prepares the item for circulation.', NOW(), NOW()),
(@lib1, 'Spine labels on books show the:', '["Price", "Call number", "Borrower name", "Accession date"]', 1, 'Library Science', 'Medium', 'They guide shelving and retrieval.', NOW(), NOW()),
(@lib1, 'The ownership stamp of the library is placed:', '["Only on the cover", "On the title page and secret pages", "Only on the spine", "Nowhere"]', 1, 'Library Science', 'Medium', 'It helps identify stolen books.', NOW(), NOW()),
(@lib1, 'Overdue charges (fines) are levied to:', '["Raise main funds", "Reduce users", "Punish staff", "Encourage timely return of materials"]', 3, 'Library Science', 'Medium', 'Many libraries now use reminders instead.', NOW(), NOW()),
(@lib1, 'Mutilation of books refers to:', '["Tearing or cutting pages", "Cataloguing", "Binding", "Labelling"]', 0, 'Library Science', 'Medium', 'Photocopy services can reduce it.', NOW(), NOW()),
(@lib1, 'Library security systems such as electromagnetic strips help to:', '["Classify books", "Catalogue books", "Prevent theft of materials", "Bind books"]', 2, 'Library Science', 'Medium', 'Gates detect unchecked items.', NOW(), NOW()),
(@lib1, 'Library furniture and lighting should ensure:', '["Comfort, safety and efficient use of space", "Narrow aisles", "Dim lighting", "Only decoration"]', 0, 'Library Science', 'Medium', 'Standards guide shelf heights and spacing.', NOW(), NOW()),
(@lib1, 'A standard library book shelf is usually about:', '["10 feet wide", "20 feet wide", "3 feet (90 cm) wide per section", "1 foot wide"]', 2, 'Library Science', 'Medium', 'Shelves are often adjustable.', NOW(), NOW()),
(@lib1, 'Children''s libraries should provide:', '["No seating", "Age-appropriate materials and a welcoming environment", "Only adult reference books", "Closed access only"]', 1, 'Library Science', 'Medium', 'Storytelling sessions encourage reading.', NOW(), NOW()),
(@lib1, 'Mobile libraries serve:', '["Only hospitals", "Only staff", "Users in remote or underserved areas", "Only university students"]', 2, 'Library Science', 'Medium', 'Book vans travel to communities.', NOW(), NOW()),
(@lib1, 'Information Communication Technology (ICT) in libraries enables:', '["Automation, digital resources and remote access", "Closing libraries", "Only manual work", "Fewer services"]', 0, 'Library Science', 'Medium', 'Libraries increasingly offer e-resources.', NOW(), NOW()),
(@lib1, 'Web 2.0 tools in libraries include:', '["Card catalogues", "Microfiche readers only", "Typewriters", "Blogs, social media and wikis for user engagement"]', 3, 'Library Science', 'Medium', 'They encourage interaction.', NOW(), NOW()),
(@lib1, 'Cloud computing in libraries allows:', '["No internet use", "Hosting systems and data on remote servers", "Only local storage", "Only printing"]', 1, 'Library Science', 'Medium', 'It reduces local hardware needs.', NOW(), NOW()),
(@lib1, 'Metadata is often described as:', '["Data about data", "Large data sets", "Deleted data", "Encrypted data"]', 0, 'Library Science', 'Medium', 'Catalogue records are metadata.', NOW(), NOW()),
(@lib1, 'Interoperability in digital libraries means:', '["Data cannot be shared", "Systems are isolated", "Systems can exchange and use information with each other", "Only one software is used"]', 2, 'Library Science', 'Medium', 'Standards such as OAI-PMH support it.', NOW(), NOW()),
(@lib1, 'OAI-PMH is a protocol for:', '["Classifying books", "Harvesting metadata from repositories", "Lending books", "Printing labels"]', 1, 'Library Science', 'Medium', 'OAI = Open Archives Initiative.', NOW(), NOW()),
(@lib1, 'An institutional repository collects and preserves:', '["Only newspapers", "Intellectual output of an institution such as theses and articles", "Only furniture records", "Only purchased books"]', 1, 'Library Science', 'Medium', 'It supports open access.', NOW(), NOW()),
(@lib1, 'Pakistan Research Repository, hosting PhD theses, is maintained by:', '["HEC", "National Library", "PBS", "PLA"]', 0, 'Library Science', 'Medium', 'It provides access to Pakistani doctoral theses.', NOW(), NOW()),
(@lib1, 'Knowledge management focuses on:', '["Only security", "Only storing books", "Capturing, sharing and using organisational knowledge", "Only accounting"]', 2, 'Library Science', 'Medium', 'Tacit and explicit knowledge are managed.', NOW(), NOW()),
(@lib1, 'Tacit knowledge is:', '["Personal know-how that is difficult to write down", "Published books", "Databases", "Written manuals"]', 0, 'Library Science', 'Medium', 'Explicit knowledge is documented.', NOW(), NOW()),
(@lib1, 'Data literacy and research data management support:', '["Only fines", "Organising, preserving and sharing research data", "Only shelving books", "Only binding"]', 1, 'Library Science', 'Medium', 'Libraries increasingly provide such services.', NOW(), NOW()),
(@lib1, 'A library website should provide:', '["Only rules", "Only news", "Only staff photos", "Access to catalogue, e-resources, services and contact information"]', 3, 'Library Science', 'Medium', 'It is the library''s virtual front door.', NOW(), NOW()),
(@lib1, 'Accessibility in libraries means:', '["Restricting access", "Charging fees", "Making services usable by people with disabilities", "Closing early"]', 2, 'Library Science', 'Medium', 'Ramps, screen readers and Braille materials help.', NOW(), NOW()),
(@lib1, 'The Marrakesh Treaty (2013) facilitates access to published works for:', '["Persons who are blind or visually impaired", "Librarians only", "Booksellers", "Publishers only"]', 0, 'Library Science', 'Medium', 'It allows accessible format copies.', NOW(), NOW()),
(@lib1, 'Censorship in libraries is opposed by professional ethics because libraries support:', '["Commercial interests", "Restricting ideas", "Political control", "Intellectual freedom and access to information"]', 3, 'Library Science', 'Medium', 'Collection policies should be balanced.', NOW(), NOW()),
(@lib1, 'The librarian''s code of ethics emphasises:', '["Censoring materials", "Favouring some users", "Selling user data", "Equal access, privacy of users and intellectual freedom"]', 3, 'Library Science', 'Medium', 'User confidentiality is important.', NOW(), NOW()),
(@lib1, 'A library''s mission statement describes:', '["Its purpose and the users it serves", "Its furniture", "Its building plan", "Its staff salaries"]', 0, 'Library Science', 'Medium', 'It guides planning and evaluation.', NOW(), NOW()),
(@lib1, 'Performance indicators for libraries include:', '["Staff height", "Loans per user, visits and user satisfaction", "Number of chairs only", "Paint colour"]', 1, 'Library Science', 'Medium', 'ISO 11620 provides library performance indicators.', NOW(), NOW()),
(@lib1, 'Outreach services in libraries aim to:', '["Restrict access", "Reach users who do not visit the library", "Close branches", "Increase fines"]', 1, 'Library Science', 'Medium', 'Examples include home delivery and community programmes.', NOW(), NOW()),
(@lib1, 'Reading promotion activities include:', '["Book fairs, reading clubs and storytelling", "Weeding", "Binding", "Cataloguing"]', 0, 'Library Science', 'Medium', 'They foster a reading culture.', NOW(), NOW()),
(@lib1, 'Notation in a classification scheme is:', '["The catalogue", "The system of symbols representing classes", "The index only", "The text of the book"]', 1, 'Library Science', 'Medium', 'DDC uses Arabic numerals.', NOW(), NOW()),
(@lib1, 'Mixed notation uses:', '["Only numbers", "Both letters and numbers", "Only letters", "Only symbols"]', 1, 'Library Science', 'Medium', 'LCC uses mixed notation.', NOW(), NOW()),
(@lib1, 'Hospitality of notation means:', '["Size of library", "Ability to insert new subjects in the scheme", "Friendliness of staff", "Number of users"]', 1, 'Library Science', 'Medium', 'It is important as knowledge grows.', NOW(), NOW()),
(@lib1, 'The relative index in DDC:', '["Lists accession numbers", "Lists borrowers", "Lists subjects alphabetically with class numbers in different disciplines", "Lists books by author"]', 2, 'Library Science', 'Medium', 'It shows a subject''s aspects across disciplines.', NOW(), NOW()),
(@lib1, 'Standard subdivisions in DDC (e.g. -03 dictionaries) are found in:', '["Table 1", "The relative index only", "Table 5", "Table 2"]', 0, 'Library Science', 'Medium', 'Table 2 covers geographic areas.', NOW(), NOW()),
(@lib1, 'Table 2 of DDC provides:', '["Literature forms", "Geographic areas, historical periods and biography", "Standard subdivisions", "Languages"]', 1, 'Library Science', 'Medium', 'Pakistan is -5491.', NOW(), NOW()),
(@lib1, 'In DDC, the notation for Pakistan in Table 2 is:', '["-5491", "-54", "-73", "-41"]', 0, 'Library Science', 'Medium', '-54 is South Asia (India).', NOW(), NOW()),
(@lib1, 'Facet analysis means:', '["Arranging alphabetically", "Breaking a subject into its fundamental components", "Binding", "Counting books"]', 1, 'Library Science', 'Medium', 'It is the basis of faceted classification.', NOW(), NOW()),
(@lib1, 'An enumerative classification scheme:', '["Lists all subjects and their notations ready-made", "Uses only colons", "Builds numbers from facets only", "Has no schedules"]', 0, 'Library Science', 'Medium', 'DDC and LCC are largely enumerative.', NOW(), NOW()),
(@lib1, 'A faceted (analytico-synthetic) classification:', '["Combines facets to build class numbers", "Lists all subjects ready-made", "Has no notation", "Is alphabetical"]', 0, 'Library Science', 'Medium', 'Colon Classification is the classic example.', NOW(), NOW()),
(@lib1, 'Subject cataloguing involves:', '["Binding", "Assigning accession numbers", "Assigning subject headings to documents", "Shelving"]', 2, 'Library Science', 'Medium', 'It improves subject access.', NOW(), NOW()),
(@lib1, 'Descriptive cataloguing involves:', '["Recording title, author, edition, publication and physical details", "Assigning class numbers only", "Selecting books", "Writing abstracts"]', 0, 'Library Science', 'Medium', 'It identifies the item.', NOW(), NOW()),
(@lib1, 'Authority control ensures:', '["Fines collection", "Staff discipline", "Consistent forms of names, titles and subjects in the catalogue", "Library security"]', 2, 'Library Science', 'Medium', 'For example, one form for each author''s name.', NOW(), NOW()),
(@lib1, 'Chain indexing was devised by:', '["Melvil Dewey", "H. P. Luhn", "S. R. Ranganathan", "Derek Austin"]', 2, 'Library Science', 'Medium', 'It derives index entries from the class number chain.', NOW(), NOW()),
(@lib1, 'PRECIS indexing system was developed by:', '["Derek Austin", "Cutter", "Luhn", "Ranganathan"]', 0, 'Library Science', 'Medium', 'It was used in the British National Bibliography.', NOW(), NOW()),
(@lib1, 'POPSI (Postulate-Based Permuted Subject Indexing) was developed by:', '["G. Bhattacharyya", "Luhn", "Ranganathan", "Derek Austin"]', 0, 'Library Science', 'Medium', 'It is based on Ranganathan''s postulates.', NOW(), NOW()),
(@lib1, 'Pre-coordinate indexing combines terms:', '["Only alphabetically", "At the time of indexing", "At the time of searching", "Never"]', 1, 'Library Science', 'Medium', 'Post-coordinate indexing combines terms at search time.', NOW(), NOW()),
(@lib1, 'Post-coordinate indexing combines terms:', '["Only by class number", "At the time of indexing", "Never", "At the time of searching"]', 3, 'Library Science', 'Medium', 'Uniterm systems are post-coordinate.', NOW(), NOW()),
(@lib1, 'The Uniterm system was developed by:', '["Ranganathan", "Mortimer Taube", "Dewey", "Cutter"]', 1, 'Library Science', 'Medium', 'It is a post-coordinate system.', NOW(), NOW()),
(@lib1, 'Vocabulary control in indexing aims to:', '["Use any words", "Increase synonyms", "Avoid subject headings", "Reduce ambiguity by using standardised terms"]', 3, 'Library Science', 'Medium', 'Thesauri and subject heading lists provide control.', NOW(), NOW()),
(@lib1, 'A union list of serials helps users to:', '["Repair books", "Catalogue books", "Classify books", "Find which libraries hold particular journals"]', 3, 'Library Science', 'Medium', 'It supports resource sharing.', NOW(), NOW()),
(@lib1, 'Resource sharing among libraries includes:', '["Closing libraries", "Inter-library loan, cooperative cataloguing and consortia", "Only selling books", "Restricting access"]', 1, 'Library Science', 'Medium', 'It reduces costs.', NOW(), NOW()),
(@lib1, 'A library consortium is:', '["A group of libraries cooperating to share resources and negotiate subscriptions", "A classification scheme", "A book publisher", "A single library"]', 0, 'Library Science', 'Medium', 'HEC''s digital library acts as a national consortium.', NOW(), NOW()),
(@lib1, 'Document delivery service provides:', '["Only books for purchase", "Library cards", "Furniture", "Copies of articles or documents to users on request"]', 3, 'Library Science', 'Medium', 'It often uses electronic transmission.', NOW(), NOW()),
(@lib1, 'A citation index lets users:', '["Find class numbers", "Find shelf locations", "Find fines", "Find later works that cite a given work"]', 3, 'Library Science', 'Medium', 'It traces the development of ideas.', NOW(), NOW()),
(@lib1, 'Half-life of literature refers to:', '["Shelf life of paper", "The time in which half of the citations to a body of literature were published", "Half of a book''s pages", "Half the price of books"]', 1, 'Library Science', 'Medium', 'It shows how quickly literature becomes obsolete.', NOW(), NOW()),
(@lib1, 'Obsolescence of literature is studied through:', '["Weeding only", "Binding analysis", "Citation analysis", "Shelf reading"]', 2, 'Library Science', 'Medium', 'Science literature tends to age faster than humanities literature.', NOW(), NOW()),
(@lib1, 'Webometrics is the study of:', '["Library furniture", "Quantitative aspects of the web", "Book binding", "Manuscripts"]', 1, 'Library Science', 'Medium', 'Link analysis is a key method.', NOW(), NOW()),
(@lib1, 'Altmetrics measure research impact through:', '["Online attention such as social media mentions and downloads", "Only library loans", "Only book sales", "Only citations"]', 0, 'Library Science', 'Medium', 'They complement traditional metrics.', NOW(), NOW()),
(@lib1, 'The Pakistan Library Automation Group (PakLAG) promotes:', '["Library architecture only", "Archives only", "Use of ICT and automation in Pakistani libraries", "Book printing"]', 2, 'Library Science', 'Medium', 'It runs training and Koha support.', NOW(), NOW()),
(@lib1, 'A library''s collection development policy should include:', '["Only fines", "Only opening hours", "Scope, selection criteria, weeding and gifts policy", "Only staff duties"]', 2, 'Library Science', 'Medium', 'It ensures consistent decisions.', NOW(), NOW()),
(@lib1, 'Selection of books should consider:', '["Only thickness", "Only cover design", "Only price", "Relevance, authority, currency, cost and user demand"]', 3, 'Library Science', 'Medium', 'Reviews and recommendations help.', NOW(), NOW()),
(@lib1, 'Book selection principle "the right book for the right reader at the right time" is associated with:', '["Lionel McColvin and Drury", "Gutenberg", "Dewey only", "Cutter only"]', 0, 'Library Science', 'Medium', 'It reflects demand and value theories.', NOW(), NOW()),
(@lib1, 'Gifts and exchange programmes help libraries to:', '["Increase fines", "Avoid cataloguing", "Reduce space", "Acquire materials at low cost"]', 3, 'Library Science', 'Medium', 'Gifts should be evaluated before acceptance.', NOW(), NOW()),
(@lib1, 'Vendor selection in acquisitions considers:', '["Only location", "Only name", "Discounts, speed of supply and service", "Only colour"]', 2, 'Library Science', 'Medium', 'Approved vendors are often listed.', NOW(), NOW()),
(@lib1, 'The pro forma invoice is used for:', '["Final payment after supply", "Staff salaries", "Advance payment before goods are supplied", "Fines"]', 2, 'Library Science', 'Medium', 'It is common for foreign purchases.', NOW(), NOW()),
(@lib1, 'Library acquisitions in government institutions in Pakistan must follow:', '["Only vendor terms", "No rules", "Only donor rules", "PPRA procurement rules"]', 3, 'Library Science', 'Medium', 'Transparency is required.', NOW(), NOW()),
(@lib1, 'E-resource licensing agreements specify:', '["Staff salaries", "Furniture", "Book prices only", "Permitted users, access methods and usage rights"]', 3, 'Library Science', 'Medium', 'Librarians must manage compliance.', NOW(), NOW()),
(@lib1, 'COUNTER standards are used for:', '["Cataloguing rules", "Classification", "Binding", "Consistent usage statistics of electronic resources"]', 3, 'Library Science', 'Medium', 'They help evaluate e-resource value.', NOW(), NOW()),
(@lib1, 'Link resolvers in libraries:', '["Classify books", "Bind journals", "Print labels", "Connect citations to the full text available through the library"]', 3, 'Library Science', 'Medium', 'They use the OpenURL standard.', NOW(), NOW()),
(@lib1, 'Discovery services provide:', '["Only RFID", "A single search across catalogue and e-resources", "Only card catalogues", "Only fines"]', 1, 'Library Science', 'Medium', 'Examples include EBSCO Discovery Service and Primo.', NOW(), NOW()),
(@lib1, 'A digital library is:', '["A computer lab", "Any website", "An organised collection of digital content with services", "A typing room"]', 2, 'Library Science', 'Medium', 'It needs selection, organisation and preservation.', NOW(), NOW()),
(@lib1, 'Born-digital materials are:', '["Microfilmed", "Created originally in digital form", "Scanned from print", "Handwritten"]', 1, 'Library Science', 'Medium', 'E-journals are born-digital.', NOW(), NOW()),
(@lib1, 'OCR (Optical Character Recognition) in digitisation:', '["Prints labels", "Converts scanned images of text into machine-readable text", "Classifies books", "Repairs pages"]', 1, 'Library Science', 'Medium', 'It enables full-text searching.', NOW(), NOW()),
(@lib1, 'The format commonly used for long-term preservation of digitised documents is:', '["DOCX", "EXE", "MP3", "PDF/A"]', 3, 'Library Science', 'Medium', 'It embeds fonts and avoids external dependencies.', NOW(), NOW()),
(@lib1, 'Image resolution for archival digitisation of text is commonly at least:', '["300 dpi", "5,000 dpi", "50 dpi", "10 dpi"]', 0, 'Library Science', 'Medium', 'Higher resolutions are used for fine detail.', NOW(), NOW()),
(@lib1, 'Backup of library databases should be:', '["Never done", "Kept only on one computer", "Rare", "Regular and stored securely, including off-site"]', 3, 'Library Science', 'Medium', 'It protects against data loss.', NOW(), NOW()),
(@lib1, 'Disaster preparedness plans in libraries cover:', '["Only fines", "Fire, flood and other emergencies", "Only cataloguing", "Only lending"]', 1, 'Library Science', 'Medium', 'They include salvage priorities.', NOW(), NOW()),
(@lib1, 'Water-damaged books should ideally be:', '["Frozen or dried quickly to prevent mould", "Left wet", "Sealed in plastic while wet", "Burned"]', 0, 'Library Science', 'Medium', 'Air-drying or freeze-drying is used.', NOW(), NOW()),
(@lib1, 'The best fire extinguishing method for library collections with minimal damage is often:', '["Sand", "Clean agent gas or water mist systems", "Large water hoses only", "Foam on books"]', 1, 'Library Science', 'Medium', 'Systems are chosen to protect people and collections.', NOW(), NOW()),
(@lib1, 'An Assistant Librarian in a medical college would most likely:', '["Run the hospital pharmacy", "Teach anatomy", "Manage collections, catalogue materials and help users find medical information", "Prescribe medicines"]', 2, 'Library Science', 'Medium', 'Knowledge of medical databases is important.', NOW(), NOW()),
(@lib1, 'Clinical librarianship involves:', '["Hospital administration", "Librarians supporting clinical teams with evidence searching", "Nursing duties", "Treating patients"]', 1, 'Library Science', 'Medium', 'It began in the 1970s.', NOW(), NOW()),
(@lib1, 'The WHO Index Medicus regional databases help to:', '["Classify books", "Bind journals", "Index health literature from developing regions", "Train nurses"]', 2, 'Library Science', 'Medium', 'The Index Medicus for the Eastern Mediterranean Region covers Pakistan.', NOW(), NOW()),
(@lib1, 'Embase is a biomedical database with strong coverage of:', '["Pharmacology and drug literature", "Law", "Agriculture", "Engineering"]', 0, 'Library Science', 'Medium', 'It is produced by Elsevier.', NOW(), NOW()),
(@lib1, 'CINAHL is a database mainly for:', '["Engineering", "Nursing and allied health literature", "Economics", "Law"]', 1, 'Library Science', 'Medium', 'It is useful for nursing libraries.', NOW(), NOW()),
(@lib1, 'UpToDate is a:', '["Classification scheme", "Library catalogue", "Point-of-care clinical decision support resource", "Journal index for law"]', 2, 'Library Science', 'Medium', 'It is widely used by clinicians.', NOW(), NOW()),
(@lib1, 'A library orientation for new medical students typically covers:', '["Catalogue use, e-resources, PubMed searching and rules", "Surgery skills", "Hospital billing", "Exam marking"]', 0, 'Library Science', 'Medium', 'It builds information skills early.', NOW(), NOW()),
(@lib1, 'A library had 20,000 books and adds 1,500 books a year while withdrawing 500. After 5 years it will have:', '["22,500 books", "27,500 books", "30,000 books", "25,000 books"]', 3, 'Library Science', 'Hard', 'Net growth 1,000 a year x 5 = 5,000.', NOW(), NOW()),
(@lib1, 'In a search, 40 documents are retrieved, of which 30 are relevant; there are 60 relevant documents in total. Precision is:', '["75%", "50%", "67%", "30%"]', 0, 'Library Science', 'Hard', 'Precision = 30 ÷ 40; recall = 30 ÷ 60 = 50%.', NOW(), NOW()),
(@lib1, 'Melvil Dewey also founded the:', '["Library of Congress", "IFLA", "British Library", "American Library Association (1876) and the first library school at Columbia (1887)"]', 3, 'Library Science', 'Medium', 'He is a central figure in modern librarianship.', NOW(), NOW());
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT t.`job_posting_id`, t.`question`, t.`options`, t.`correct`, t.`subject`, t.`difficulty`, t.`explanation`, t.`created_at`, t.`updated_at` FROM `tmp_new_mcqs` t
WHERE t.`job_posting_id` IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = t.`job_posting_id` AND x.`question` = t.`question`);
DROP TEMPORARY TABLE `tmp_new_mcqs`;

-- Scientific Officer (Agriculture GB)
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @agr1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Biology') AND @agr1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @agr1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @agr1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @agr1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @agr1 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Agriculture", "Biology", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @agr1), `prep_ready` = 1 WHERE `id` = @agr1;

-- Assistant Librarian (Federal Medical College)
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @lib1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @mis AND s.`subject` IN ('Computer Science') AND @lib1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @lib1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @lib1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @lib1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @lib1 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Library Science", "Computer Science", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @lib1), `prep_ready` = 1 WHERE `id` = @lib1;

-- Horticulturist / Garden Officer
SET @j03 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-horticulturist-garden-officer-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@j03 IS NULL, 'NOT FOUND: Horticulturist / Garden Officer', CONCAT('Horticulturist / Garden Officer: job id ', @j03)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j03, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @agr1 AND s.`subject` IN ('Agriculture') AND @j03 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j03 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j03, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Biology') AND @j03 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j03 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j03, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @j03 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j03 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Agriculture", "Biology", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j03), `prep_ready` = 1 WHERE `id` = @j03;

-- Deputy Chief (EIS&C)
SET @j04 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-deputy-chief-eis-c-bps-19-jobs-2026' LIMIT 1);
SELECT IF(@j04 IS NULL, 'NOT FOUND: Deputy Chief (EIS&C)', CONCAT('Deputy Chief (EIS&C): job id ', @j04)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j04, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @mis AND s.`subject` IN ('Computer Science') AND @j04 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j04 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j04, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @see AND s.`subject` IN ('Electrical & Telecom Engineering') AND @j04 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j04 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j04, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @j04 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j04 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Computer Science", "Electrical & Telecom Engineering", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j04), `prep_ready` = 1 WHERE `id` = @j04;

-- Assistant Chief (Power)
SET @j05 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-chief-power-bps-18-jobs-2026' LIMIT 1);
SELECT IF(@j05 IS NULL, 'NOT FOUND: Assistant Chief (Power)', CONCAT('Assistant Chief (Power): job id ', @j05)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j05, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @see AND s.`subject` IN ('Electrical & Telecom Engineering') AND @j05 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j05 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j05, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sme AND s.`subject` IN ('Mechanical Engineering') AND @j05 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j05 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j05, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @j05 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j05 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Electrical & Telecom Engineering", "Mechanical Engineering", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j05), `prep_ready` = 1 WHERE `id` = @j05;

-- Research Officer (Physical Planning)
SET @j06 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-research-officer-physical-planning-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@j06 IS NULL, 'NOT FOUND: Research Officer (Physical Planning)', CONCAT('Research Officer (Physical Planning): job id ', @j06)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j06, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sce AND s.`subject` IN ('Civil Engineering') AND @j06 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j06 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j06, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @iir AND s.`subject` IN ('Economics & Taxation') AND @j06 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j06 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j06, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @j06 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j06 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Civil Engineering", "Economics & Taxation", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j06), `prep_ready` = 1 WHERE `id` = @j06;

-- Research Officer (Science & Technology)
SET @j07 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-research-officer-science-technology-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@j07 IS NULL, 'NOT FOUND: Research Officer (Science & Technology)', CONCAT('Research Officer (Science & Technology): job id ', @j07)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j07, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Physics', 'Biology') AND @j07 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j07 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j07, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @j07 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j07 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Physics", "Biology", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j07), `prep_ready` = 1 WHERE `id` = @j07;

-- Research Officer (CM Inspection Team GB)
SET @j08 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-research-officer-cm-inspection-team-gb-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@j08 IS NULL, 'NOT FOUND: Research Officer (CM Inspection Team GB)', CONCAT('Research Officer (CM Inspection Team GB): job id ', @j08)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j08, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @iir AND s.`subject` IN ('Economics & Taxation') AND @j08 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j08 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j08, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @ssta AND s.`subject` IN ('Statistics') AND @j08 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j08 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j08, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @j08 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j08 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Economics & Taxation", "Statistics", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j08), `prep_ready` = 1 WHERE `id` = @j08;

-- Research Officer (P&D Gilgit-Baltistan)
SET @j09 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-research-officer-p-d-gilgit-baltistan-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@j09 IS NULL, 'NOT FOUND: Research Officer (P&D Gilgit-Baltistan)', CONCAT('Research Officer (P&D Gilgit-Baltistan): job id ', @j09)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j09, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @iir AND s.`subject` IN ('Economics & Taxation') AND @j09 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j09 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j09, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @j09 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j09 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Economics & Taxation", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j09), `prep_ready` = 1 WHERE `id` = @j09;

-- Junior Scientific Officer (AFIP)
SET @j10 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-junior-scientific-officer-afip-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@j10 IS NULL, 'NOT FOUND: Junior Scientific Officer (AFIP)', CONCAT('Junior Scientific Officer (AFIP): job id ', @j10)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j10, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Biology') AND @j10 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j10 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j10, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @smed AND s.`subject` IN ('Medical Sciences') AND @j10 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j10 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j10, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @j10 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j10 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Biology", "Medical Sciences", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j10), `prep_ready` = 1 WHERE `id` = @j10;

-- Junior Scientific Officer (OS Directorate)
SET @j11 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-junior-scientific-officer-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@j11 IS NULL, 'NOT FOUND: Junior Scientific Officer (OS Directorate)', CONCAT('Junior Scientific Officer (OS Directorate): job id ', @j11)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j11, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sme AND s.`subject` IN ('Mechanical Engineering') AND @j11 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j11 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j11, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Physics') AND @j11 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j11 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j11, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @j11 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j11 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Mechanical Engineering", "Physics", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j11), `prep_ready` = 1 WHERE `id` = @j11;

-- Junior Civilian Security Officer
SET @j12 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-junior-civilian-security-officer-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@j12 IS NULL, 'NOT FOUND: Junior Civilian Security Officer', CONCAT('Junior Civilian Security Officer: job id ', @j12)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j12, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @slaw AND s.`subject` IN ('Law') AND @j12 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j12 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j12, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @j12 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j12 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j12, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @j12 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j12 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Law", "Office Practice & Secretarial", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j12), `prep_ready` = 1 WHERE `id` = @j12;

-- Junior Civilian Labour Officer
SET @j13 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-junior-civilian-labour-officer-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@j13 IS NULL, 'NOT FOUND: Junior Civilian Labour Officer', CONCAT('Junior Civilian Labour Officer: job id ', @j13)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j13, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @slaw AND s.`subject` IN ('Law') AND @j13 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j13 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j13, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @j13 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j13 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @j13, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @j13 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @j13 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Law", "Office Practice & Secretarial", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @j13), `prep_ready` = 1 WHERE `id` = @j13;


-- ==================== SPSC 07/2026 all 36 jobs ====================
-- MCQs for all 36 SPSC Consolidated Advertisement 07/2026 jobs (1,200–1,500 MCQs each).
-- New in this file: Sindh General Knowledge (300), Mining Engineering & Geology (300), Wildlife & Forestry (300).
-- Safe to re-run: questions a job already has are skipped. Requires MCQs already imported for: Senior Auditor CGA, MIS Officer FBR, APS AGP, SET Male, Demonstrator, Asst Mechanical Engineer, AD Legal, Assistant Librarian, Assistant Chief (Fuel), RO Environment.

SET @cga := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-auditor-cga-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@cga IS NULL, 'NOT FOUND: Source: Senior Auditor CGA', CONCAT('Source: Senior Auditor CGA: job id ', @cga)) AS status;
SET @mis := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-mis-officer-fbr-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@mis IS NULL, 'NOT FOUND: Source: MIS Officer FBR', CONCAT('Source: MIS Officer FBR: job id ', @mis)) AS status;
SET @aps := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-private-secretary-agp-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@aps IS NULL, 'NOT FOUND: Source: APS AGP', CONCAT('Source: APS AGP: job id ', @aps)) AS status;
SET @setm := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-senior-elementary-teacher-male-balochistan-quota-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@setm IS NULL, 'NOT FOUND: Source: SET Male', CONCAT('Source: SET Male: job id ', @setm)) AS status;
SET @smed := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-demonstrator-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@smed IS NULL, 'NOT FOUND: Source: Demonstrator', CONCAT('Source: Demonstrator: job id ', @smed)) AS status;
SET @sme := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-mechanical-engineer-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@sme IS NULL, 'NOT FOUND: Source: Asst Mechanical Engineer', CONCAT('Source: Asst Mechanical Engineer: job id ', @sme)) AS status;
SET @slaw := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-director-legal-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@slaw IS NULL, 'NOT FOUND: Source: AD Legal', CONCAT('Source: AD Legal: job id ', @slaw)) AS status;
SET @slib := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-librarian-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@slib IS NULL, 'NOT FOUND: Source: Assistant Librarian', CONCAT('Source: Assistant Librarian: job id ', @slib)) AS status;
SET @senr := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-chief-fuel-bps-18-jobs-2026' LIMIT 1);
SELECT IF(@senr IS NULL, 'NOT FOUND: Source: Assistant Chief (Fuel)', CONCAT('Source: Assistant Chief (Fuel): job id ', @senr)) AS status;
SET @senv := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-research-officer-environment-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@senv IS NULL, 'NOT FOUND: Source: RO Environment', CONCAT('Source: RO Environment: job id ', @senv)) AS status;

-- Director (Oil & Gas): new MCQ set(s)
SET @sg1 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-director-oil-and-gas-bps-19-jobs-2026' LIMIT 1);
SELECT IF(@sg1 IS NULL, 'NOT FOUND: Director (Oil & Gas)', CONCAT('Director (Oil & Gas): job id ', @sg1)) AS status;
SET @has_new := (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @sg1 AND `subject` = 'Sindh General Knowledge');
SELECT IF(@has_new > 0, 'Sindh General Knowledge already present - existing questions will be skipped (safe to re-run)', 'Adding 300 Sindh General Knowledge MCQs') AS status;
DROP TEMPORARY TABLE IF EXISTS `tmp_new_mcqs`;
CREATE TEMPORARY TABLE `tmp_new_mcqs` LIKE `mcqs`;
INSERT INTO `tmp_new_mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`) VALUES
(@sg1, 'The capital of Sindh province is:', '["Larkana", "Sukkur", "Karachi", "Hyderabad"]', 2, 'Sindh General Knowledge', 'Medium', 'Karachi is also Pakistan''s largest city.', NOW(), NOW()),
(@sg1, 'Sindh was separated from the Bombay Presidency and made a separate province on:', '["1 April 1936", "14 August 1947", "23 March 1940", "1 July 1970"]', 0, 'Sindh General Knowledge', 'Medium', 'The Government of India Act 1935 provided for it.', NOW(), NOW()),
(@sg1, 'The first provincial assembly in British India to pass a resolution in favour of Pakistan was the:', '["Bengal Assembly", "Punjab Assembly", "Sindh Legislative Assembly (1943)", "NWFP Assembly"]', 2, 'Sindh General Knowledge', 'Medium', 'It was passed on 3 March 1943.', NOW(), NOW()),
(@sg1, 'The resolution in favour of Pakistan in the Sindh Assembly in 1943 was moved by:', '["G. M. Syed", "Sir Ghulam Hussain Hidayatullah", "Allah Bux Soomro", "Abdullah Haroon"]', 0, 'Sindh General Knowledge', 'Medium', 'G. M. Syed later turned to Sindhi nationalism.', NOW(), NOW()),
(@sg1, 'The first Premier (Chief Minister) of Sindh after it became a province was:', '["Allah Bux Soomro", "G. M. Syed", "Sir Ghulam Hussain Hidayatullah", "Muhammad Ayub Khuhro"]', 2, 'Sindh General Knowledge', 'Medium', 'He became Premier in 1937.', NOW(), NOW()),
(@sg1, 'The first Governor of Sindh after independence was:', '["Sir Ghulam Hussain Hidayatullah", "Liaquat Ali Khan", "Muhammad Ayub Khuhro", "Quaid-e-Azam"]', 0, 'Sindh General Knowledge', 'Medium', 'He served from 1947 to 1948.', NOW(), NOW()),
(@sg1, 'Quaid-e-Azam Muhammad Ali Jinnah was born in:', '["Hyderabad", "Thatta", "Karachi", "Bombay"]', 2, 'Sindh General Knowledge', 'Medium', 'He was born on 25 December 1876 at Wazir Mansion.', NOW(), NOW()),
(@sg1, 'Quaid-e-Azam received early education at:', '["Aligarh", "Sindh Madressatul Islam, Karachi", "Islamia College Peshawar", "Government College Lahore"]', 1, 'Sindh General Knowledge', 'Medium', 'It was founded by Hassanally Effendi in 1885.', NOW(), NOW()),
(@sg1, 'Sindh Madressatul Islam was founded in 1885 by:', '["G. M. Syed", "Abdullah Haroon", "Hassanally Effendi", "Sir Syed Ahmad Khan"]', 2, 'Sindh General Knowledge', 'Medium', 'It is now a university.', NOW(), NOW()),
(@sg1, 'Karachi remained the capital of Pakistan until:', '["1970", "1947", "1959 (when the capital moved to Rawalpindi, then Islamabad)", "1980"]', 2, 'Sindh General Knowledge', 'Medium', 'Islamabad was built as the new capital.', NOW(), NOW()),
(@sg1, 'Mohenjo-daro is located in district:', '["Thatta", "Dadu", "Larkana", "Sukkur"]', 2, 'Sindh General Knowledge', 'Medium', 'It is a major site of the Indus Valley Civilisation.', NOW(), NOW()),
(@sg1, 'Mohenjo-daro was discovered in 1922 by:', '["R. D. Banerji", "Alexander Cunningham", "Mortimer Wheeler", "John Marshall"]', 0, 'Sindh General Knowledge', 'Medium', 'Sir John Marshall led later excavations.', NOW(), NOW()),
(@sg1, 'Mohenjo-daro was declared a UNESCO World Heritage Site in:', '["1980", "1990", "1970", "2000"]', 0, 'Sindh General Knowledge', 'Medium', 'It is about 4,500 years old.', NOW(), NOW()),
(@sg1, 'The famous bronze statue found at Mohenjo-daro is the:', '["Mother Goddess", "Dancing Girl", "Bull seal", "Priest King only"]', 1, 'Sindh General Knowledge', 'Medium', 'The Priest-King bust is made of steatite.', NOW(), NOW()),
(@sg1, 'Makli Necropolis, a UNESCO World Heritage Site, is located near:', '["Thatta", "Sukkur", "Hyderabad", "Larkana"]', 0, 'Sindh General Knowledge', 'Medium', 'It is one of the largest funerary sites in the world.', NOW(), NOW()),
(@sg1, 'Shah Jahan Mosque, famous for its blue tile work and 93 domes, is in:', '["Hyderabad", "Karachi", "Sehwan", "Thatta"]', 3, 'Sindh General Knowledge', 'Medium', 'It was built during Shah Jahan''s reign.', NOW(), NOW()),
(@sg1, 'Ranikot Fort, called the "Great Wall of Sindh", is located in district:', '["Thatta", "Sanghar", "Jamshoro", "Khairpur"]', 2, 'Sindh General Knowledge', 'Medium', 'It is one of the largest forts in the world.', NOW(), NOW()),
(@sg1, 'Kot Diji Fort is located in district:', '["Badin", "Khairpur", "Larkana", "Dadu"]', 1, 'Sindh General Knowledge', 'Medium', 'It was built by the Talpur rulers.', NOW(), NOW()),
(@sg1, 'Chaukhandi tombs, known for their carved sandstone, are located near:', '["Hyderabad", "Larkana", "Karachi", "Sukkur"]', 2, 'Sindh General Knowledge', 'Medium', 'They date mostly from the 15th–18th centuries.', NOW(), NOW()),
(@sg1, 'Banbhore, believed to be the ancient port of Debal, is in district:', '["Thatta", "Jamshoro", "Karachi", "Badin"]', 0, 'Sindh General Knowledge', 'Medium', 'Muhammad bin Qasim landed at Debal in 711–712.', NOW(), NOW()),
(@sg1, 'Raja Dahir was the ruler of Sindh belonging to the:', '["Talpur dynasty", "Brahman (Chach) dynasty", "Samma dynasty", "Soomra dynasty"]', 1, 'Sindh General Knowledge', 'Medium', 'He was defeated at Aror (Rohri) region.', NOW(), NOW()),
(@sg1, '"Chachnama" is a historical account of:', '["The Sikh rule", "The Mughal Empire", "The British conquest", "The Arab conquest of Sindh"]', 3, 'Sindh General Knowledge', 'Medium', 'It was translated into Persian in the 13th century.', NOW(), NOW()),
(@sg1, 'The Soomra dynasty ruled Sindh from about the:', '["8th century only", "11th to 14th century", "17th century", "19th century"]', 1, 'Sindh General Knowledge', 'Medium', 'They were followed by the Sammas.', NOW(), NOW()),
(@sg1, 'The Samma dynasty''s most famous ruler, Jam Nizamuddin II, is buried at:', '["Makli", "Hyderabad", "Sehwan", "Larkana"]', 0, 'Sindh General Knowledge', 'Medium', 'His tomb is a fine example of stone carving.', NOW(), NOW()),
(@sg1, 'The Kalhora dynasty founded the city of:', '["Sukkur", "Hyderabad (1768)", "Karachi", "Thatta"]', 1, 'Sindh General Knowledge', 'Medium', 'Mian Ghulam Shah Kalhoro founded it.', NOW(), NOW()),
(@sg1, 'Hyderabad, Sindh, was founded by:', '["Mian Ghulam Shah Kalhoro", "Raja Dahir", "Charles Napier", "Mir Fateh Ali Talpur"]', 0, 'Sindh General Knowledge', 'Medium', 'It was built on the Ganjo Takar hills.', NOW(), NOW()),
(@sg1, 'The Talpur Mirs came to power in Sindh after defeating the Kalhoras in:', '["1947", "1783 (Battle of Halani)", "1700", "1843"]', 1, 'Sindh General Knowledge', 'Medium', 'They ruled until the British conquest.', NOW(), NOW()),
(@sg1, 'The British conquered Sindh in:', '["1799", "1857", "1843", "1936"]', 2, 'Sindh General Knowledge', 'Medium', 'Charles Napier defeated the Talpurs.', NOW(), NOW()),
(@sg1, 'The Battle of Miani (1843) was fought between the British and:', '["The Talpur Mirs", "The Marathas", "The Kalhoras", "The Sikhs"]', 0, 'Sindh General Knowledge', 'Medium', 'Napier won the battle near Hyderabad.', NOW(), NOW()),
(@sg1, 'The phrase "Peccavi" ("I have sinned") is associated with:', '["Lord Dalhousie", "Lord Mountbatten", "Robert Clive", "Charles Napier''s conquest of Sindh"]', 3, 'Sindh General Knowledge', 'Medium', 'It was a famous pun, though possibly apocryphal.', NOW(), NOW()),
(@sg1, 'Hosh Muhammad Sheedi is remembered for the slogan:', '["\\"Mar veesun, Sindh na deesun\\" (We will die but not give up Sindh)", "\\"Sindh Sindhiyon ka\\"", "\\"Inquilab Zindabad\\"", "\\"Pakistan Zindabad\\""]', 0, 'Sindh General Knowledge', 'Medium', 'He died fighting at the Battle of Dubbo (1843).', NOW(), NOW()),
(@sg1, 'After conquest, Sindh was annexed to the Bombay Presidency in:', '["1900", "1847", "1857", "1843"]', 1, 'Sindh General Knowledge', 'Medium', 'It remained so until 1936.', NOW(), NOW()),
(@sg1, 'Shah Abdul Latif Bhittai''s poetic compilation is:', '["Heer Ranjha", "Diwan-e-Ghalib", "Shah Jo Risalo", "Kalam-e-Sachal"]', 2, 'Sindh General Knowledge', 'Medium', 'He is the greatest Sindhi poet.', NOW(), NOW()),
(@sg1, 'Shah Abdul Latif Bhittai''s shrine is located in:', '["Sehwan", "Thatta", "Daraza", "Bhit Shah, Matiari"]', 3, 'Sindh General Knowledge', 'Medium', 'His Urs is held in Safar.', NOW(), NOW()),
(@sg1, 'Sachal Sarmast, the Sufi poet of seven languages, is buried at:', '["Daraza Sharif, Khairpur", "Bhit Shah", "Hala", "Sehwan"]', 0, 'Sindh General Knowledge', 'Medium', 'He is called "Sachal" for his truthfulness.', NOW(), NOW()),
(@sg1, 'Famous folk tales of Sindh in Shah Jo Risalo include:', '["Laila Majnu only", "Shirin Farhad only", "Heer Ranjha only", "Sassui Punhun, Umar Marvi and Sohni Mahiwal"]', 3, 'Sindh General Knowledge', 'Medium', 'Shah Latif presented women as heroines.', NOW(), NOW()),
(@sg1, 'Marvi, in the folk tale Umar Marvi, belonged to:', '["Thar (Malir)", "Larkana", "Sehwan", "Karachi"]', 0, 'Sindh General Knowledge', 'Medium', 'She symbolises love of the homeland.', NOW(), NOW()),
(@sg1, 'The Sindhi script in its current Arabic-based form was standardised by the British in:', '["1700", "1947", "1853", "1900"]', 2, 'Sindh General Knowledge', 'Medium', 'It has 52 letters.', NOW(), NOW()),
(@sg1, 'The Sindhi alphabet has:', '["52 letters", "40 letters", "28 letters", "36 letters"]', 0, 'Sindh General Knowledge', 'Medium', 'It is based on the Perso-Arabic script.', NOW(), NOW()),
(@sg1, 'The Sindhi Language Authority is located in:', '["Karachi", "Larkana", "Sukkur", "Hyderabad"]', 3, 'Sindh General Knowledge', 'Medium', 'It was established in 1990.', NOW(), NOW()),
(@sg1, 'Sindhi was made a compulsory subject and official language of Sindh by the:', '["Sindh Teaching, Promotion and Use of Sindhi Language Act 1972", "2010 Act", "1936 Act", "1956 Constitution"]', 0, 'Sindh General Knowledge', 'Medium', 'The 1972 language bill caused tensions.', NOW(), NOW()),
(@sg1, 'The traditional Sindhi printed cloth with deep red and indigo patterns is:', '["Shalwar", "Chunri", "Rilli", "Ajrak"]', 3, 'Sindh General Knowledge', 'Medium', 'Ajrak is a symbol of Sindhi culture.', NOW(), NOW()),
(@sg1, 'Rilli is a traditional Sindhi:', '["Patchwork quilt", "Dance", "Musical instrument", "Cap"]', 0, 'Sindh General Knowledge', 'Medium', 'It is made of colourful fabric pieces.', NOW(), NOW()),
(@sg1, 'Sindhi Culture Day is celebrated on:', '["The first Sunday of December", "14 August", "23 March", "1 April"]', 0, 'Sindh General Knowledge', 'Medium', 'People wear ajrak and Sindhi topi.', NOW(), NOW()),
(@sg1, 'The Sindhi topi is a:', '["Drum", "Shoe", "Cap decorated with mirror work and embroidery", "Shawl"]', 2, 'Sindh General Knowledge', 'Medium', 'It is worn with ajrak on cultural occasions.', NOW(), NOW()),
(@sg1, 'The traditional Sindhi musical instrument with one string is the:', '["Tabla", "Sarangi", "Yaktaro", "Sitar"]', 2, 'Sindh General Knowledge', 'Medium', 'The borindo is a clay wind instrument.', NOW(), NOW()),
(@sg1, 'Borindo is an ancient Sindhi:', '["Dance", "Clay wind instrument", "Dish", "Cap"]', 1, 'Sindh General Knowledge', 'Medium', 'Its origins go back to the Indus civilisation.', NOW(), NOW()),
(@sg1, 'The famous Sindhi folk singer known as "Queen of the Desert" was:', '["Mai Bhagi", "Noor Jehan", "Abida Parveen", "Reshma"]', 0, 'Sindh General Knowledge', 'Medium', 'She was from Tharparkar.', NOW(), NOW()),
(@sg1, 'Abida Parveen, the renowned Sufi singer, was born in:', '["Hyderabad", "Larkana", "Sukkur", "Karachi"]', 1, 'Sindh General Knowledge', 'Medium', 'She is famous for singing Sufi poetry.', NOW(), NOW()),
(@sg1, 'The University of Sindh is located at:', '["Sukkur", "Jamshoro", "Hyderabad city", "Karachi"]', 1, 'Sindh General Knowledge', 'Medium', 'It was established in 1947.', NOW(), NOW()),
(@sg1, 'Mehran University of Engineering and Technology is located at:', '["Nawabshah", "Karachi", "Larkana", "Jamshoro"]', 3, 'Sindh General Knowledge', 'Medium', 'It is a leading engineering university.', NOW(), NOW()),
(@sg1, 'Liaquat University of Medical and Health Sciences is located at:', '["Karachi", "Jamshoro", "Sukkur", "Larkana"]', 1, 'Sindh General Knowledge', 'Medium', 'It was formerly Liaquat Medical College.', NOW(), NOW()),
(@sg1, 'The University of Karachi was established in:', '["1947", "1960", "1951", "1972"]', 2, 'Sindh General Knowledge', 'Medium', 'It is one of Pakistan''s largest universities.', NOW(), NOW()),
(@sg1, 'Dow University of Health Sciences is located in:', '["Larkana", "Karachi", "Sukkur", "Hyderabad"]', 1, 'Sindh General Knowledge', 'Medium', 'Dow Medical College dates from 1945.', NOW(), NOW()),
(@sg1, 'Sukkur IBA University is known for:', '["Agriculture only", "Mining", "Medicine only", "Business administration and education outreach"]', 3, 'Sindh General Knowledge', 'Medium', 'It runs community schools across Sindh.', NOW(), NOW()),
(@sg1, 'Shah Abdul Latif University is located in:', '["Hyderabad", "Bhit Shah", "Larkana", "Khairpur"]', 3, 'Sindh General Knowledge', 'Medium', 'It was established in 1987.', NOW(), NOW()),
(@sg1, 'Shaheed Benazir Bhutto Medical University is located in:', '["Larkana", "Karachi", "Nawabshah", "Hyderabad"]', 0, 'Sindh General Knowledge', 'Medium', 'Chandka Medical College is part of it.', NOW(), NOW()),
(@sg1, 'NED University of Engineering and Technology is in:', '["Sukkur", "Hyderabad", "Karachi", "Jamshoro"]', 2, 'Sindh General Knowledge', 'Medium', 'It was founded in 1921 as a college.', NOW(), NOW()),
(@sg1, 'The area of Sindh is about:', '["140,914 square kilometres", "347,190 km²", "205,345 km²", "79,610 km²"]', 0, 'Sindh General Knowledge', 'Medium', 'It is the third largest province by area.', NOW(), NOW()),
(@sg1, 'According to the 2023 census, Sindh''s population is about:', '["55.7 million", "127 million", "14 million", "30 million"]', 0, 'Sindh General Knowledge', 'Medium', 'It is the second most populous province.', NOW(), NOW()),
(@sg1, 'Sindh is bordered by the Arabian Sea to the:', '["West", "North", "East", "South"]', 3, 'Sindh General Knowledge', 'Medium', 'Its coastline runs from Karachi to Sir Creek.', NOW(), NOW()),
(@sg1, 'To the east, Sindh borders the Indian states of:', '["Kashmir and Himachal", "Rajasthan and Gujarat", "Punjab and Haryana", "Bihar and Bengal"]', 1, 'Sindh General Knowledge', 'Medium', 'Thar desert lies along the border.', NOW(), NOW()),
(@sg1, 'To the west, Sindh borders:', '["Afghanistan", "Balochistan", "Punjab", "India"]', 1, 'Sindh General Knowledge', 'Medium', 'The Kirthar range lies along the border.', NOW(), NOW()),
(@sg1, 'To the north, Sindh borders:', '["Afghanistan", "India", "Punjab and Balochistan", "Arabian Sea"]', 2, 'Sindh General Knowledge', 'Medium', 'The Indus enters Sindh from Punjab.', NOW(), NOW()),
(@sg1, 'The main river of Sindh is the:', '["Indus", "Chenab", "Jhelum", "Hub"]', 0, 'Sindh General Knowledge', 'Medium', 'The Indus flows from north to south through Sindh.', NOW(), NOW()),
(@sg1, 'The Indus River falls into the Arabian Sea near:', '["Pasni", "Gwadar", "Ormara", "Keti Bandar (Thatta)"]', 3, 'Sindh General Knowledge', 'Medium', 'The delta has many creeks.', NOW(), NOW()),
(@sg1, 'The Hub River forms part of the boundary between Sindh and:', '["Punjab", "Balochistan", "India", "Afghanistan"]', 1, 'Sindh General Knowledge', 'Medium', 'Hub Dam supplies water to Karachi.', NOW(), NOW()),
(@sg1, 'The Kirthar Range lies along the border of Sindh and:', '["India", "Punjab", "Balochistan", "Gilgit-Baltistan"]', 2, 'Sindh General Knowledge', 'Medium', 'Its highest area includes Gorakh Hill.', NOW(), NOW()),
(@sg1, 'Gorakh Hill station is located in district:', '["Dadu", "Sanghar", "Tharparkar", "Thatta"]', 0, 'Sindh General Knowledge', 'Medium', 'It is about 5,600 feet above sea level.', NOW(), NOW()),
(@sg1, 'Kirthar National Park is located mainly in district:', '["Sanghar", "Jamshoro", "Thatta", "Tharparkar"]', 1, 'Sindh General Knowledge', 'Medium', 'It is home to Sindh ibex and urial.', NOW(), NOW()),
(@sg1, 'Keenjhar (Kalri) Lake, a major water source for Karachi, is in district:', '["Thatta", "Jamshoro", "Sanghar", "Badin"]', 0, 'Sindh General Knowledge', 'Medium', 'It is associated with the tale of Noori Jam Tamachi.', NOW(), NOW()),
(@sg1, 'The folk tale of Noori Jam Tamachi is associated with:', '["Keenjhar Lake", "Haleji Lake", "Manchar Lake", "Hub Dam"]', 0, 'Sindh General Knowledge', 'Medium', 'Noori was a fisherwoman.', NOW(), NOW()),
(@sg1, 'Haleji Lake, famous for migratory birds, is in district:', '["Larkana", "Hyderabad", "Thatta", "Karachi"]', 2, 'Sindh General Knowledge', 'Medium', 'It is a Ramsar site.', NOW(), NOW()),
(@sg1, 'The Thar desert in Sindh is mainly in district:', '["Tharparkar", "Larkana", "Dadu", "Jacobabad"]', 0, 'Sindh General Knowledge', 'Medium', 'Its headquarters is Mithi.', NOW(), NOW()),
(@sg1, 'The headquarters of Tharparkar district is:', '["Mithi", "Nagarparkar", "Umerkot", "Islamkot"]', 0, 'Sindh General Knowledge', 'Medium', 'Mithi is known for interfaith harmony.', NOW(), NOW()),
(@sg1, 'Karoonjhar mountains are located in:', '["Karachi", "Dadu", "Khairpur", "Nagarparkar, Tharparkar"]', 3, 'Sindh General Knowledge', 'Medium', 'They are granite hills.', NOW(), NOW()),
(@sg1, 'Thar coalfield is located in:', '["Tharparkar", "Jamshoro", "Badin", "Thatta"]', 0, 'Sindh General Knowledge', 'Medium', 'It has about 175 billion tonnes of lignite.', NOW(), NOW()),
(@sg1, 'Mughal Emperor Akbar was born in 1542 at:', '["Umerkot", "Hyderabad", "Thatta", "Sukkur"]', 0, 'Sindh General Knowledge', 'Medium', 'Humayun was in exile at the time.', NOW(), NOW()),
(@sg1, 'Jacobabad, one of the hottest places in the world, is named after:', '["General John Jacob", "Lord Dalhousie", "Charles Napier", "John Marshall"]', 0, 'Sindh General Knowledge', 'Medium', 'Temperatures exceed 50 °C in summer.', NOW(), NOW()),
(@sg1, 'Nawabshah district was renamed:', '["Shaheedabad", "Bhuttoabad", "Shaheed Benazirabad (2008)", "Benazirabad only in 1990"]', 2, 'Sindh General Knowledge', 'Medium', 'It was renamed after Benazir Bhutto''s assassination.', NOW(), NOW()),
(@sg1, 'Sukkur Barrage was completed in:', '["1947", "1932", "1962", "1955"]', 1, 'Sindh General Knowledge', 'Medium', 'It was originally called Lloyd Barrage.', NOW(), NOW()),
(@sg1, 'Sukkur Barrage was originally called the:', '["Jinnah Barrage", "Lloyd Barrage", "Guddu Barrage", "Ghulam Muhammad Barrage"]', 1, 'Sindh General Knowledge', 'Medium', 'It irrigates millions of acres.', NOW(), NOW()),
(@sg1, 'Kotri Barrage near Hyderabad is also called the:', '["Lloyd Barrage", "Ghulam Muhammad Barrage", "Chashma Barrage", "Taunsa Barrage"]', 1, 'Sindh General Knowledge', 'Medium', 'It was completed in 1955.', NOW(), NOW()),
(@sg1, 'Guddu Barrage, the northernmost barrage in Sindh, was completed in:', '["1962", "1955", "1932", "1972"]', 0, 'Sindh General Knowledge', 'Medium', 'It is near Kashmore.', NOW(), NOW()),
(@sg1, 'The Lansdowne Bridge at Sukkur, opened in 1889, was once:', '["A fort", "The longest rigid girder bridge in the world", "A suspension bridge in Karachi", "A dam"]', 1, 'Sindh General Knowledge', 'Medium', 'It connects Sukkur and Rohri.', NOW(), NOW()),
(@sg1, 'The Indus River Dolphin is mainly found between:', '["Tarbela and Mangla", "Guddu and Sukkur barrages", "Hub and Keti Bandar", "Karachi and Thatta"]', 1, 'Sindh General Knowledge', 'Medium', 'The area is the Indus Dolphin Reserve.', NOW(), NOW()),
(@sg1, 'Sindh''s major crops include:', '["Tobacco only", "Tea and coffee", "Apples and cherries", "Cotton, wheat, rice and sugarcane"]', 3, 'Sindh General Knowledge', 'Medium', 'Sindh is also famous for mangoes and bananas.', NOW(), NOW()),
(@sg1, 'Dates in Sindh are mainly grown in:', '["Thatta", "Badin", "Karachi", "Khairpur"]', 3, 'Sindh General Knowledge', 'Medium', 'Aseel is a famous Khairpur variety.', NOW(), NOW()),
(@sg1, 'Larkana is famous for:', '["Tea", "Copper", "Guavas and its political history", "Apples"]', 2, 'Sindh General Knowledge', 'Medium', 'It is the home district of the Bhutto family.', NOW(), NOW()),
(@sg1, 'Zulfikar Ali Bhutto was born in 1928 in:', '["Larkana", "Karachi", "Sukkur", "Hyderabad"]', 0, 'Sindh General Knowledge', 'Medium', 'He founded the Pakistan Peoples Party in 1967.', NOW(), NOW()),
(@sg1, 'The Bhutto family mausoleum is located at:', '["Naudero", "Sukkur", "Karachi", "Garhi Khuda Bakhsh, Larkana"]', 3, 'Sindh General Knowledge', 'Medium', 'Z. A. Bhutto and Benazir Bhutto are buried there.', NOW(), NOW()),
(@sg1, 'Benazir Bhutto became the first female Prime Minister of Pakistan in:', '["1971", "1977", "1988", "1993"]', 2, 'Sindh General Knowledge', 'Medium', 'She was born in Karachi in 1953.', NOW(), NOW()),
(@sg1, 'The Pakistan Peoples Party was founded in 1967 in:', '["Karachi", "Islamabad", "Lahore", "Larkana"]', 2, 'Sindh General Knowledge', 'Medium', 'It was founded by Zulfikar Ali Bhutto.', NOW(), NOW()),
(@sg1, 'Karachi''s main seaports are:', '["Keti Bandar only", "Gwadar and Ormara", "Karachi Port and Port Muhammad Bin Qasim", "Pasni and Jiwani"]', 2, 'Sindh General Knowledge', 'Medium', 'They handle most of Pakistan''s trade.', NOW(), NOW()),
(@sg1, 'Port Qasim is located:', '["East of Karachi near Bin Qasim Town", "In Hyderabad", "In Gwadar", "In Thatta city"]', 0, 'Sindh General Knowledge', 'Medium', 'It is Pakistan''s second major port.', NOW(), NOW()),
(@sg1, 'Pakistan Steel Mills is located at:', '["Kotri", "Bin Qasim, Karachi", "Hyderabad", "Sukkur"]', 1, 'Sindh General Knowledge', 'Medium', 'It was built with Soviet assistance.', NOW(), NOW()),
(@sg1, 'The Gharo–Keti Bandar wind corridor is located in:', '["Tharparkar", "Thatta district", "Larkana", "Jacobabad"]', 1, 'Sindh General Knowledge', 'Medium', 'Jhimpir has many wind farms.', NOW(), NOW()),
(@sg1, 'Jhimpir, known for wind power, is in district:', '["Badin", "Jamshoro", "Thatta", "Sanghar"]', 2, 'Sindh General Knowledge', 'Medium', 'Several wind farms supply the national grid.', NOW(), NOW()),
(@sg1, 'Badin district is known for:', '["Mountains", "Apples", "Oil and gas fields and coastal wetlands", "Coal only"]', 2, 'Sindh General Knowledge', 'Medium', 'It is in lower Sindh.', NOW(), NOW()),
(@sg1, 'Sanghar district has significant:', '["Copper mines", "Oil and gas fields and cotton production", "Glaciers", "Tea gardens"]', 1, 'Sindh General Knowledge', 'Medium', 'It also has desert areas.', NOW(), NOW()),
(@sg1, 'The Sindh Assembly has a total of:', '["124 seats", "130 seats", "371 seats", "168 seats"]', 3, 'Sindh General Knowledge', 'Medium', '130 general, 29 women and 9 non-Muslim seats.', NOW(), NOW()),
(@sg1, 'The Sindh High Court is located in:', '["Larkana", "Sukkur", "Karachi", "Hyderabad"]', 2, 'Sindh General Knowledge', 'Medium', 'It also has benches at Hyderabad, Sukkur and Larkana.', NOW(), NOW()),
(@sg1, 'The Sindh Public Service Commission is headquartered at:', '["Sukkur", "Karachi", "Hyderabad", "Larkana"]', 2, 'Sindh General Knowledge', 'Medium', 'It recruits for provincial government posts.', NOW(), NOW()),
(@sg1, 'Karachi Metropolitan Corporation is governed under the:', '["Municipal Act 1911", "Karachi Act 1990", "Sindh Local Government Act 2013", "Police Order 2002"]', 2, 'Sindh General Knowledge', 'Medium', 'Local governments manage civic services.', NOW(), NOW()),
(@sg1, 'The Sindh Police is headed by the:', '["Inspector General of Police (IGP) Sindh", "Home Minister only", "Chief Minister", "Chief Secretary"]', 0, 'Sindh General Knowledge', 'Medium', 'Karachi has its own Additional IG.', NOW(), NOW()),
(@sg1, 'The administrative head of the Sindh government bureaucracy is the:', '["Governor", "Chief Secretary", "Speaker", "Chief Justice"]', 1, 'Sindh General Knowledge', 'Medium', 'He heads the civil service in the province.', NOW(), NOW()),
(@sg1, 'The constitutional head of Sindh province is the:', '["Speaker", "Chief Minister", "Governor", "Chief Secretary"]', 2, 'Sindh General Knowledge', 'Medium', 'The Governor is appointed by the President.', NOW(), NOW()),
(@sg1, 'The executive head of the Sindh government is the:', '["Governor", "Advocate-General", "Chief Minister", "Chief Secretary"]', 2, 'Sindh General Knowledge', 'Medium', 'The CM is elected by the Provincial Assembly.', NOW(), NOW()),
(@sg1, 'Mazar-e-Quaid is located in:', '["Hyderabad", "Karachi", "Thatta", "Lahore"]', 1, 'Sindh General Knowledge', 'Medium', 'It was completed in 1971.', NOW(), NOW()),
(@sg1, 'Mazar-e-Quaid was designed by:', '["Nayyar Ali Dada", "Yahya Merchant", "Michel Ecochard", "Vedat Dalokay"]', 1, 'Sindh General Knowledge', 'Medium', 'It is built of white marble.', NOW(), NOW()),
(@sg1, 'Frere Hall in Karachi was built in honour of:', '["John Jacob", "Sir Bartle Frere", "Charles Napier", "Lord Dalhousie"]', 1, 'Sindh General Knowledge', 'Medium', 'It is a Venetian-Gothic building.', NOW(), NOW()),
(@sg1, 'Mohatta Palace in Karachi was built by:', '["Jinnah", "Talpurs", "Shivratan Mohatta", "Kalhoras"]', 2, 'Sindh General Knowledge', 'Medium', 'It later housed Fatima Jinnah and is now a museum.', NOW(), NOW()),
(@sg1, 'Empress Market in Karachi was built in honour of:', '["Queen Elizabeth II", "Empress Nur Jahan", "Empress Catherine", "Queen Victoria"]', 3, 'Sindh General Knowledge', 'Medium', 'It was completed in 1889.', NOW(), NOW()),
(@sg1, 'Clifton and Sea View are coastal areas of:', '["Thatta", "Karachi", "Gwadar", "Badin"]', 1, 'Sindh General Knowledge', 'Medium', 'The Abdullah Shah Ghazi shrine is in Clifton.', NOW(), NOW()),
(@sg1, 'The shrine of Abdullah Shah Ghazi is located in:', '["Hyderabad", "Clifton, Karachi", "Sehwan", "Thatta"]', 1, 'Sindh General Knowledge', 'Medium', 'He is regarded as Karachi''s patron saint.', NOW(), NOW()),
(@sg1, 'Manora Island lies at the entrance to:', '["Gwadar port", "Port Qasim", "Keti Bandar", "Karachi harbour"]', 3, 'Sindh General Knowledge', 'Medium', 'It has a historic lighthouse.', NOW(), NOW()),
(@sg1, 'The Pakka Qila (fort) is located in:', '["Hyderabad", "Larkana", "Karachi", "Sukkur"]', 0, 'Sindh General Knowledge', 'Medium', 'It was built by Mian Ghulam Shah Kalhoro.', NOW(), NOW()),
(@sg1, 'The Sindh Museum is located in:', '["Sukkur", "Thatta", "Karachi", "Hyderabad"]', 3, 'Sindh General Knowledge', 'Medium', 'It displays Sindh''s history and culture.', NOW(), NOW()),
(@sg1, 'The National Museum of Pakistan is located in:', '["Karachi", "Islamabad", "Peshawar", "Lahore"]', 0, 'Sindh General Knowledge', 'Medium', 'It moved to its present building in Burns Garden in 1970.', NOW(), NOW()),
(@sg1, 'The Rohri canal originates from:', '["Kotri Barrage", "Tarbela", "Guddu Barrage", "Sukkur Barrage"]', 3, 'Sindh General Knowledge', 'Medium', 'It irrigates central Sindh.', NOW(), NOW()),
(@sg1, 'The Nara Canal, the largest canal from Sukkur Barrage, irrigates:', '["Eastern Sindh including Sanghar and Mirpur Khas", "Balochistan", "Punjab", "Western Sindh only"]', 0, 'Sindh General Knowledge', 'Medium', 'It follows an old river channel.', NOW(), NOW()),
(@sg1, 'The Begari canal originates from:', '["Guddu Barrage", "Sukkur Barrage", "Tarbela", "Kotri Barrage"]', 0, 'Sindh General Knowledge', 'Medium', 'It irrigates upper Sindh areas.', NOW(), NOW()),
(@sg1, 'The Kalri Baghar (KB) Feeder carries water from Kotri Barrage to:', '["Hyderabad only", "Thar", "Keenjhar Lake and Karachi", "Sukkur"]', 2, 'Sindh General Knowledge', 'Medium', 'It is vital for Karachi''s water supply.', NOW(), NOW()),
(@sg1, 'Karachi''s main bulk water supply comes from:', '["Desalination only", "Rainwater only", "Groundwater only", "The Indus via Keenjhar Lake, and Hub Dam"]', 3, 'Sindh General Knowledge', 'Medium', 'Water shortage is a major issue.', NOW(), NOW()),
(@sg1, 'The K-IV project aims to:', '["Build a motorway", "Generate nuclear power", "Expand the port", "Supply additional water to Karachi from Keenjhar Lake"]', 3, 'Sindh General Knowledge', 'Medium', 'It is the Greater Karachi Bulk Water Supply Scheme.', NOW(), NOW()),
(@sg1, 'Sea intrusion is a serious problem in:', '["Upper Sindh only", "The Indus delta districts of Thatta and Badin", "Karachi city centre", "Jacobabad"]', 1, 'Sindh General Knowledge', 'Medium', 'Reduced river flows allow seawater to advance.', NOW(), NOW()),
(@sg1, 'Sindh''s coastline is approximately:', '["1,000 km", "50 km", "700 km", "350 kilometres long"]', 3, 'Sindh General Knowledge', 'Medium', 'Balochistan has the longer coastline.', NOW(), NOW()),
(@sg1, 'The Sir Creek dispute is between Pakistan and India over:', '["A tidal estuary in the Rann of Kutch area", "Kashmir", "Siachen", "The Indus waters"]', 0, 'Sindh General Knowledge', 'Medium', 'It affects maritime boundaries.', NOW(), NOW()),
(@sg1, 'The Rann of Kutch dispute led to an international tribunal award in:', '["1968", "1965", "1947", "1971"]', 0, 'Sindh General Knowledge', 'Medium', 'Pakistan was awarded about 10% of the claimed area.', NOW(), NOW()),
(@sg1, 'Indus Delta mangroves are among:', '["Pine forests", "The smallest forests", "Tropical rainforests", "The largest arid-climate mangrove forests in the world"]', 3, 'Sindh General Knowledge', 'Medium', 'Sindh has expanded mangrove plantations.', NOW(), NOW()),
(@sg1, 'The Sindh Forest Department has been praised for:', '["Clearing all forests", "Large-scale mangrove plantation in the Indus delta", "Banning trees", "Planting conifers in Thar"]', 1, 'Sindh General Knowledge', 'Medium', 'Records were set for planting mangroves in a day.', NOW(), NOW()),
(@sg1, 'The Sindh ibex is found mainly in:', '["Thar desert", "Indus delta", "Karachi city", "Kirthar Range"]', 3, 'Sindh General Knowledge', 'Medium', 'It is a wild goat.', NOW(), NOW()),
(@sg1, 'The Houbara bustard winters in Sindh''s:', '["Mangroves", "Desert areas such as Thar", "Mountains only", "Cities"]', 1, 'Sindh General Knowledge', 'Medium', 'Its hunting is regulated.', NOW(), NOW()),
(@sg1, 'The Indus Valley Civilisation flourished around:', '["1000 CE", "500 BCE", "1500 CE", "2600–1900 BCE"]', 3, 'Sindh General Knowledge', 'Medium', 'Mohenjo-daro was one of its largest cities.', NOW(), NOW()),
(@sg1, 'The Great Bath is a famous structure of:', '["Kot Diji", "Harappa", "Taxila", "Mohenjo-daro"]', 3, 'Sindh General Knowledge', 'Medium', 'It may have been used for ritual bathing.', NOW(), NOW()),
(@sg1, 'Amri, an early Indus site, is located in district:', '["Karachi", "Larkana", "Jamshoro", "Badin"]', 2, 'Sindh General Knowledge', 'Medium', 'Amri culture predates mature Harappan phase.', NOW(), NOW()),
(@sg1, 'Kot Diji archaeological site shows evidence of:', '["British rule", "Mughal rule", "Pre-Harappan (early Indus) culture", "Buddhist stupas only"]', 2, 'Sindh General Knowledge', 'Medium', 'It is near Khairpur.', NOW(), NOW()),
(@sg1, 'The Arab historian who described Sindh in "Futuh al-Buldan" was:', '["Al-Baladhuri", "Ibn Khaldun", "Ibn Battuta", "Al-Biruni"]', 0, 'Sindh General Knowledge', 'Medium', 'It describes early Muslim conquests.', NOW(), NOW()),
(@sg1, 'Ibn Battuta visited Sindh in the:', '["10th century", "19th century", "14th century", "17th century"]', 2, 'Sindh General Knowledge', 'Medium', 'He described Sehwan and Thatta.', NOW(), NOW()),
(@sg1, 'Thatta was a major centre of learning and trade under the:', '["British only", "Kalhoras only", "Talpurs only", "Samma and Mughal periods"]', 3, 'Sindh General Knowledge', 'Medium', 'It declined as the river shifted.', NOW(), NOW()),
(@sg1, 'The Arghun and Tarkhan dynasties ruled Sindh in the:', '["19th century", "16th century", "8th century", "11th century"]', 1, 'Sindh General Knowledge', 'Medium', 'Sindh then came under the Mughals.', NOW(), NOW()),
(@sg1, 'Sindh became part of the Mughal Empire under:', '["Aurangzeb", "Babur", "Shah Jahan", "Akbar (1591)"]', 3, 'Sindh General Knowledge', 'Medium', 'It was governed from Thatta.', NOW(), NOW()),
(@sg1, 'The Talpur rulers were of:', '["Turkish origin", "Rajput origin", "Arab origin", "Baloch origin"]', 3, 'Sindh General Knowledge', 'Medium', 'They divided Sindh into Hyderabad, Khairpur and Mirpur Khas branches.', NOW(), NOW()),
(@sg1, 'Khairpur State, ruled by a Talpur branch, merged into West Pakistan in:', '["1936", "1947", "1970", "1955"]', 3, 'Sindh General Knowledge', 'Medium', 'It had been a princely state.', NOW(), NOW()),
(@sg1, 'One Unit, which merged Sindh into West Pakistan, was created in:', '["1970", "1955", "1947", "1962"]', 1, 'Sindh General Knowledge', 'Medium', 'It was dissolved in 1970.', NOW(), NOW()),
(@sg1, 'Sindh was restored as a province after the dissolution of One Unit on:', '["1 July 1970", "23 March 1956", "14 August 1947", "1 April 1936"]', 0, 'Sindh General Knowledge', 'Medium', 'Provinces were re-established.', NOW(), NOW()),
(@sg1, 'The Movement for the Restoration of Democracy (MRD) in 1983 was particularly strong in:', '["KP", "Balochistan", "Punjab", "Sindh"]', 3, 'Sindh General Knowledge', 'Medium', 'It opposed General Zia''s rule.', NOW(), NOW()),
(@sg1, 'The National Finance Commission Award of 2009 was signed at:', '["Lahore", "Karachi", "Gwadar", "Islamabad"]', 2, 'Sindh General Knowledge', 'Medium', 'It increased provinces'' share of resources.', NOW(), NOW()),
(@sg1, 'The 18th Amendment increased Sindh''s control over:', '["Defence", "Provincial subjects such as education, health and agriculture", "Currency", "Foreign policy"]', 1, 'Sindh General Knowledge', 'Medium', 'The concurrent list was abolished.', NOW(), NOW()),
(@sg1, 'The Sindh Revenue Board collects:', '["Income tax", "Customs duties", "Federal excise", "Sales tax on services in Sindh"]', 3, 'Sindh General Knowledge', 'Medium', 'It was set up after the 18th Amendment.', NOW(), NOW()),
(@sg1, 'The largest city of Sindh after Karachi is:', '["Sukkur", "Nawabshah", "Larkana", "Hyderabad"]', 3, 'Sindh General Knowledge', 'Medium', 'Hyderabad is the second largest city.', NOW(), NOW()),
(@sg1, 'Sukkur is located on the:', '["Hub River", "Right (west) bank of the Indus", "Arabian Sea coast", "Thar desert"]', 1, 'Sindh General Knowledge', 'Medium', 'Rohri is on the opposite bank.', NOW(), NOW()),
(@sg1, 'The Sadh Belo temple is on an island in the Indus near:', '["Sukkur", "Thatta", "Hyderabad", "Karachi"]', 0, 'Sindh General Knowledge', 'Medium', 'It is a Hindu pilgrimage site.', NOW(), NOW()),
(@sg1, 'The Hinglaj Mata temple, a major Hindu pilgrimage site, is in:', '["Sindh", "Punjab", "KP", "Balochistan (Hingol)"]', 3, 'Sindh General Knowledge', 'Medium', 'Many Sindhi Hindus travel there.', NOW(), NOW()),
(@sg1, 'Umerkot district has a large population of:', '["Hindus", "Christians", "Sikhs", "Parsis"]', 0, 'Sindh General Knowledge', 'Medium', 'Many live in Tharparkar and Umerkot.', NOW(), NOW()),
(@sg1, 'The Parsi community has historically contributed to:', '["Mining in Thar", "Agriculture in Larkana", "Karachi''s civic and educational institutions", "Fishing only"]', 2, 'Sindh General Knowledge', 'Medium', 'Jamshed Nusserwanjee was a famous mayor.', NOW(), NOW()),
(@sg1, 'Jamshed Nusserwanjee Mehta is remembered as:', '["A cricketer", "A poet", "Karachi''s first mayor (1933) and \\"maker of modern Karachi\\"", "Sindh''s first governor"]', 2, 'Sindh General Knowledge', 'Medium', 'Jamshed Road is named after him.', NOW(), NOW()),
(@sg1, 'Abdullah Haroon was a prominent:', '["Saint", "Muslim League leader and businessman from Karachi", "Mughal governor", "Poet"]', 1, 'Sindh General Knowledge', 'Medium', 'He hosted the 1938 Sindh Provincial Muslim League conference in Karachi.', NOW(), NOW()),
(@sg1, 'The Sindh Provincial Muslim League Conference of 1938 was held in:', '["Hyderabad", "Karachi", "Lahore", "Sukkur"]', 1, 'Sindh General Knowledge', 'Medium', 'Quaid-e-Azam attended it.', NOW(), NOW()),
(@sg1, 'Sheikh Ayaz was a famous:', '["Singer", "Sindhi poet and Vice-Chancellor of Sindh University", "Painter", "Politician only"]', 1, 'Sindh General Knowledge', 'Medium', 'He translated Shah Jo Risalo into Urdu.', NOW(), NOW()),
(@sg1, 'Shaikh Ayaz translated Shah Jo Risalo into:', '["Arabic", "Persian", "English", "Urdu"]', 3, 'Sindh General Knowledge', 'Medium', 'His Urdu translation is widely read.', NOW(), NOW()),
(@sg1, 'Mirza Qaleech Baig is known as:', '["A Mughal general", "A pioneer of modern Sindhi literature", "A British officer", "A Sufi saint"]', 1, 'Sindh General Knowledge', 'Medium', 'He wrote hundreds of books.', NOW(), NOW()),
(@sg1, 'Ustad Bukhari and Shaikh Ayaz are known as:', '["Sindhi poets", "Painters", "Judges", "Cricketers"]', 0, 'Sindh General Knowledge', 'Medium', 'Sindhi literature has a rich poetic tradition.', NOW(), NOW()),
(@sg1, 'Mohenjo-daro''s script:', '["Is Arabic", "Has not yet been deciphered", "Was deciphered by John Marshall", "Is identical to Sanskrit"]', 1, 'Sindh General Knowledge', 'Medium', 'Seals carry short inscriptions.', NOW(), NOW()),
(@sg1, 'The famous seal from Mohenjo-daro depicting a horned figure is called the:', '["Unicorn seal only", "Priest seal", "Pashupati seal", "Bull seal only"]', 2, 'Sindh General Knowledge', 'Medium', 'It shows a figure surrounded by animals.', NOW(), NOW()),
(@sg1, 'The traditional Sindhi dish made from rice, lentils and spices is:', '["Nihari", "Chapli kabab", "Sajji", "Sindhi biryani (and khichri)"]', 3, 'Sindh General Knowledge', 'Medium', 'Sindhi biryani is famous across Pakistan.', NOW(), NOW()),
(@sg1, 'Sai Bhaji is a traditional Sindhi dish made mainly from:', '["Rice only", "Fish", "Meat", "Spinach and lentils"]', 3, 'Sindh General Knowledge', 'Medium', 'It is often served with rice.', NOW(), NOW()),
(@sg1, 'Palla fish, a delicacy of Sindh, is caught in the:', '["Indus River", "Hub Dam", "Arabian Sea only", "Manchar Lake only"]', 0, 'Sindh General Knowledge', 'Medium', 'Its numbers have declined with reduced river flows.', NOW(), NOW()),
(@sg1, 'Dhamal is a devotional dance performed at:', '["Mazar-e-Quaid", "Makli", "Mohenjo-daro", "Lal Shahbaz Qalandar''s shrine"]', 3, 'Sindh General Knowledge', 'Medium', 'It is accompanied by drums.', NOW(), NOW()),
(@sg1, 'The annual Urs of Lal Shahbaz Qalandar is held in:', '["Bhit Shah", "Sehwan Sharif", "Thatta", "Karachi"]', 1, 'Sindh General Knowledge', 'Medium', 'Hundreds of thousands attend.', NOW(), NOW()),
(@sg1, 'The Sindh government department responsible for coal mines is the:', '["Agriculture Department", "Energy Department", "Health Department", "Education Department"]', 1, 'Sindh General Knowledge', 'Medium', 'It includes the Inspectorate of Coal Mines.', NOW(), NOW()),
(@sg1, 'The Sindh Coal Authority promotes:', '["Tourism", "Development of Thar and other coalfields", "Fisheries", "Agriculture"]', 1, 'Sindh General Knowledge', 'Medium', 'Thar coal is a major provincial resource.', NOW(), NOW()),
(@sg1, 'The Sindh Engro Coal Mining Company is a joint venture between the Government of Sindh and:', '["WAPDA", "Engro and partners", "PSO", "NTDC"]', 1, 'Sindh General Knowledge', 'Medium', 'It mines Thar Block-II.', NOW(), NOW()),
(@sg1, 'The Sindh Electric Inspectorate is responsible for:', '["Building dams", "Generating electricity", "Electrical safety inspections and enforcement in Sindh", "Billing consumers"]', 2, 'Sindh General Knowledge', 'Medium', 'It works under the Energy Department.', NOW(), NOW()),
(@sg1, 'The Sindh Transmission and Despatch Company was established to:', '["Run railways", "Distribute gas", "Collect taxes", "Build provincial transmission lines for power evacuation"]', 3, 'Sindh General Knowledge', 'Medium', 'It connects projects such as Jhimpir wind farms.', NOW(), NOW()),
(@sg1, 'Sindh Solar Energy Project aims to:', '["Expand solar power, including home systems for off-grid households", "Mine copper", "Build coal plants", "Import oil"]', 0, 'Sindh General Knowledge', 'Medium', 'It is supported by the World Bank.', NOW(), NOW()),
(@sg1, 'Village electrification programmes in Sindh aim to:', '["Provide electricity connections to unelectrified villages", "Build cities", "Produce gas", "Mine coal"]', 0, 'Sindh General Knowledge', 'Medium', 'Many villages in Thar lacked grid access.', NOW(), NOW()),
(@sg1, 'Sindh''s Alternative Energy Directorate promotes:', '["Coal only", "Oil only", "Wind, solar and other renewable energy", "Nuclear only"]', 2, 'Sindh General Knowledge', 'Medium', 'Sindh has the best wind sites in Pakistan.', NOW(), NOW()),
(@sg1, 'The Forest and Wildlife Department of Sindh is responsible for:', '["Electricity", "Roads", "Coal mines", "Forests, protected areas and wildlife conservation"]', 3, 'Sindh General Knowledge', 'Medium', 'It manages Kirthar National Park and game reserves.', NOW(), NOW()),
(@sg1, 'The Sindh Wildlife Protection, Preservation, Conservation and Management Act was passed in:', '["1972", "1990", "2010", "2020"]', 3, 'Sindh General Knowledge', 'Medium', 'It replaced the Sindh Wildlife Protection Ordinance 1972.', NOW(), NOW()),
(@sg1, 'Sindh''s first wildlife law, the Sindh Wildlife Protection Ordinance, dates from:', '["1936", "1972", "1947", "2001"]', 1, 'Sindh General Knowledge', 'Medium', 'It established protected areas.', NOW(), NOW()),
(@sg1, 'Riverine forests of Sindh grow along the:', '["Indus river floodplain", "Kirthar mountains", "Coast only", "Thar desert"]', 0, 'Sindh General Knowledge', 'Medium', 'Babul (acacia) is common.', NOW(), NOW()),
(@sg1, 'The most common tree of Sindh''s riverine forests is:', '["Babul (Acacia nilotica)", "Pine", "Deodar", "Oak"]', 0, 'Sindh General Knowledge', 'Medium', 'It needs periodic flooding.', NOW(), NOW()),
(@sg1, 'Agriculture in Sindh depends mainly on:', '["Canal irrigation from the Indus", "Rainfall only", "Glacier melt directly", "Groundwater only"]', 0, 'Sindh General Knowledge', 'Medium', 'Barrages divert water into canals.', NOW(), NOW()),
(@sg1, 'Rice in Sindh is mainly grown in:', '["Thar", "Kirthar hills", "Karachi", "Larkana and upper Sindh (right bank)"]', 3, 'Sindh General Knowledge', 'Medium', 'Irri-6 is a common variety.', NOW(), NOW()),
(@sg1, 'Cotton in Sindh is mainly grown in:', '["Karachi", "Sanghar, Nawabshah and Mirpur Khas", "Kirthar", "Thar"]', 1, 'Sindh General Knowledge', 'Medium', 'It is a major cash crop.', NOW(), NOW()),
(@sg1, 'Sugarcane in Sindh is a major crop in:', '["Thar", "Mountains", "Lower Sindh including Badin and Thatta", "Karachi"]', 2, 'Sindh General Knowledge', 'Medium', 'Many sugar mills are located there.', NOW(), NOW()),
(@sg1, 'Fishing is a major livelihood in:', '["Jacobabad", "Coastal Sindh and Indus delta, especially Ibrahim Hyderi and Keti Bandar", "Larkana", "Thar"]', 1, 'Sindh General Knowledge', 'Medium', 'Karachi Fish Harbour is a major hub.', NOW(), NOW()),
(@sg1, 'The Karachi Fish Harbour is located at:', '["Gwadar", "West Wharf", "Ormara", "Port Qasim"]', 1, 'Sindh General Knowledge', 'Medium', 'It handles most of Sindh''s marine catch.', NOW(), NOW()),
(@sg1, 'Sindh contributes the largest share of Pakistan''s:', '["Hydropower", "Apples", "Wheat", "Natural gas production"]', 3, 'Sindh General Knowledge', 'Medium', 'Many major gas fields are in Sindh.', NOW(), NOW()),
(@sg1, 'Kandhkot gas field is located in district:', '["Thatta", "Sanghar", "Kashmore", "Badin"]', 2, 'Sindh General Knowledge', 'Medium', 'It supplies gas to Guddu power plant.', NOW(), NOW()),
(@sg1, 'Guddu Thermal Power Station is located in:', '["Kashmore district", "Hyderabad", "Karachi", "Thatta"]', 0, 'Sindh General Knowledge', 'Medium', 'It uses natural gas.', NOW(), NOW()),
(@sg1, 'Lakhra coalfield is located in district:', '["Tharparkar", "Badin", "Jamshoro", "Sanghar"]', 2, 'Sindh General Knowledge', 'Medium', 'It has a coal-fired power plant.', NOW(), NOW()),
(@sg1, 'Jamshoro Power Station is located in:', '["Karachi", "Thatta", "Sukkur", "Jamshoro"]', 3, 'Sindh General Knowledge', 'Medium', 'It is a thermal power plant.', NOW(), NOW()),
(@sg1, 'K-Electric''s main power station in Karachi is:', '["Jamshoro", "Bin Qasim Power Station", "Guddu", "Tarbela"]', 1, 'Sindh General Knowledge', 'Medium', 'It was converted to use gas and RLNG.', NOW(), NOW()),
(@sg1, 'The two nuclear power plants K-2 and K-3 are located near:', '["Karachi (Paradise Point)", "Hyderabad", "Chashma", "Sukkur"]', 0, 'Sindh General Knowledge', 'Medium', 'They are Hualong One reactors.', NOW(), NOW()),
(@sg1, 'The Sindh Building Control Authority regulates:', '["Wildlife", "Coal mines", "Building construction in Sindh", "Electricity"]', 2, 'Sindh General Knowledge', 'Medium', 'It approves building plans.', NOW(), NOW()),
(@sg1, 'The Sindh Environmental Protection Agency enforces:', '["Factories Act only", "Sindh Environmental Protection Act 2014", "PPC", "Mines Act only"]', 1, 'Sindh General Knowledge', 'Medium', 'It was set up after devolution.', NOW(), NOW()),
(@sg1, 'The Sindh Environmental Protection Act was passed in:', '["2020", "2010", "1997", "2014"]', 3, 'Sindh General Knowledge', 'Medium', 'It replaced the federal law in Sindh.', NOW(), NOW()),
(@sg1, 'The Sindh Food Authority was established to:', '["Set crop prices", "Grow food", "Ensure food safety and quality in Sindh", "Import wheat"]', 2, 'Sindh General Knowledge', 'Medium', 'It was established in 2016–17.', NOW(), NOW()),
(@sg1, 'The Sindh Healthcare Commission regulates:', '["Hospitals in Punjab", "Drug prices", "Medical education", "Healthcare establishments in Sindh"]', 3, 'Sindh General Knowledge', 'Medium', 'It was established in 2013–14.', NOW(), NOW()),
(@sg1, 'The Sindh Institute of Urology and Transplantation (SIUT) was founded by:', '["Abdul Sattar Edhi", "Dr. Adibul Hasan Rizvi", "Dr. Abdul Qadeer Khan", "Dr. Ruth Pfau"]', 1, 'Sindh General Knowledge', 'Medium', 'It provides free treatment.', NOW(), NOW()),
(@sg1, 'The Edhi Foundation, the world''s largest volunteer ambulance network, was founded by:', '["Hakim Said", "Ansar Burney", "Abdul Sattar Edhi", "Dr. Adibul Hasan Rizvi"]', 2, 'Sindh General Knowledge', 'Medium', 'It is based in Karachi.', NOW(), NOW()),
(@sg1, 'Dr. Ruth Pfau is remembered for her work against:', '["Polio", "Malaria", "Leprosy in Pakistan", "Cancer"]', 2, 'Sindh General Knowledge', 'Medium', 'She worked in Karachi from 1960.', NOW(), NOW()),
(@sg1, 'Hakim Muhammad Said founded:', '["Edhi Foundation", "Hamdard Foundation and Madinat-al-Hikmah in Karachi", "SIUT", "Aga Khan Hospital"]', 1, 'Sindh General Knowledge', 'Medium', 'He was Governor of Sindh (1993–94).', NOW(), NOW()),
(@sg1, 'The Aga Khan University Hospital is located in:', '["Hyderabad", "Lahore", "Karachi", "Islamabad"]', 2, 'Sindh General Knowledge', 'Medium', 'It is a leading private medical institution.', NOW(), NOW()),
(@sg1, 'The Jinnah Postgraduate Medical Centre (JPMC) is in:', '["Karachi", "Hyderabad", "Sukkur", "Larkana"]', 0, 'Sindh General Knowledge', 'Medium', 'It is a major public hospital.', NOW(), NOW()),
(@sg1, 'The Karachi Stock Exchange merged into the Pakistan Stock Exchange in:', '["2016", "2000", "2010", "1990"]', 0, 'Sindh General Knowledge', 'Medium', 'PSX is headquartered in Karachi.', NOW(), NOW()),
(@sg1, 'The State Bank of Pakistan is headquartered in:', '["Lahore", "Rawalpindi", "Karachi", "Islamabad"]', 2, 'Sindh General Knowledge', 'Medium', 'It was inaugurated by Quaid-e-Azam on 1 July 1948.', NOW(), NOW()),
(@sg1, 'Karachi is called the economic hub of Pakistan because it:', '["Hosts major ports, industry, finance and the stock exchange", "Has most agricultural land", "Is the capital", "Has hydropower"]', 0, 'Sindh General Knowledge', 'Medium', 'It generates a large share of revenue.', NOW(), NOW()),
(@sg1, 'SITE in Karachi stands for:', '["Sindh Industrial Trading Estate", "Sindh International Trade Exchange", "Sukkur Industrial Trade Estate", "Sindh Information Technology Enterprise"]', 0, 'Sindh General Knowledge', 'Medium', 'It is one of the oldest industrial areas.', NOW(), NOW()),
(@sg1, 'Karachi''s Korangi and Landhi areas are known for:', '["Wildlife reserves", "Industrial zones", "Archaeology", "Agriculture"]', 1, 'Sindh General Knowledge', 'Medium', 'They host many factories.', NOW(), NOW()),
(@sg1, 'The Lyari Expressway runs along the:', '["Indus River", "Hub River", "Malir River", "Lyari River"]', 3, 'Sindh General Knowledge', 'Medium', 'It reduces traffic congestion.', NOW(), NOW()),
(@sg1, 'Karachi''s first Bus Rapid Transit line is the:', '["Green Line", "Red Line", "Orange Line", "Blue Line"]', 0, 'Sindh General Knowledge', 'Medium', 'It began operations in 2021–22.', NOW(), NOW()),
(@sg1, 'The M-9 motorway connects Karachi with:', '["Hyderabad", "Quetta", "Lahore", "Sukkur"]', 0, 'Sindh General Knowledge', 'Medium', 'It is also called the Karachi–Hyderabad Motorway.', NOW(), NOW()),
(@sg1, 'The M-5 motorway connects:', '["Lahore and Islamabad", "Karachi and Hyderabad", "Peshawar and Islamabad", "Multan and Sukkur"]', 3, 'Sindh General Knowledge', 'Medium', 'It is part of the Peshawar–Karachi motorway (CPEC).', NOW(), NOW()),
(@sg1, 'The Hyderabad–Sukkur motorway is designated:', '["M-6", "M-2", "M-5", "M-9"]', 0, 'Sindh General Knowledge', 'Medium', 'Its construction has been delayed.', NOW(), NOW()),
(@sg1, 'The National Highway N-5 runs from Karachi to:', '["Gilgit", "Gwadar", "Torkham via Lahore and Peshawar", "Quetta"]', 2, 'Sindh General Knowledge', 'Medium', 'It is Pakistan''s longest highway.', NOW(), NOW()),
(@sg1, 'The coastal highway N-10 connects Karachi with:', '["Gwadar", "Sukkur", "Hyderabad", "Larkana"]', 0, 'Sindh General Knowledge', 'Medium', 'It is the Makran Coastal Highway.', NOW(), NOW()),
(@sg1, 'The Indus Highway N-55 connects Karachi with:', '["Quetta only", "Peshawar via the right bank of the Indus", "Gwadar", "Lahore directly"]', 1, 'Sindh General Knowledge', 'Medium', 'It passes through Sehwan and Dera Ismail Khan.', NOW(), NOW()),
(@sg1, 'The 2022 floods devastated many districts of Sindh, especially:', '["Thar only", "No districts", "Dadu, Khairpur, Larkana and Jacobabad", "Karachi city only"]', 2, 'Sindh General Knowledge', 'Medium', 'Lake Manchar overflowed.', NOW(), NOW()),
(@sg1, 'The 2010 floods in Sindh affected:', '["No areas", "Only Thar", "Only Karachi", "Large areas along the Indus, including Thatta and Jacobabad"]', 3, 'Sindh General Knowledge', 'Medium', 'Millions were displaced.', NOW(), NOW()),
(@sg1, 'Drought and malnutrition crises have repeatedly hit:', '["Tharparkar", "Karachi", "Hyderabad city", "Sukkur city"]', 0, 'Sindh General Knowledge', 'Medium', 'Child deaths have drawn national attention.', NOW(), NOW()),
(@sg1, 'The Provincial Disaster Management Authority (PDMA) Sindh is responsible for:', '["Disaster preparedness and response in Sindh", "Electricity tariffs", "School exams", "Coal mining"]', 0, 'Sindh General Knowledge', 'Medium', 'It coordinates flood relief.', NOW(), NOW()),
(@sg1, 'Sindh''s literacy rate is lower in rural areas mainly because of:', '["Too many teachers", "Excess schools", "High incomes", "Poverty, distance to schools and gender barriers"]', 3, 'Sindh General Knowledge', 'Medium', 'Urban–rural gaps are large.', NOW(), NOW()),
(@sg1, 'The Sindh Education Foundation supports:', '["Water supply", "Coal mining", "Railways", "Public-private partnerships in education"]', 3, 'Sindh General Knowledge', 'Medium', 'It funds community schools.', NOW(), NOW()),
(@sg1, 'The Sindh Textbook Board is located in:', '["Sukkur", "Larkana", "Karachi", "Jamshoro"]', 3, 'Sindh General Knowledge', 'Medium', 'It publishes school textbooks.', NOW(), NOW()),
(@sg1, 'The Board of Intermediate Education Karachi (BIEK) conducts:', '["Intermediate examinations in Karachi", "Matric exams in Hyderabad", "University degrees", "Medical entry tests only"]', 0, 'Sindh General Knowledge', 'Medium', 'BSEK conducts matric exams.', NOW(), NOW()),
(@sg1, 'The Sindh Employees Social Security Institution (SESSI) provides:', '["Bank loans", "Housing only", "Health and social security benefits to registered workers", "Pensions to civil servants"]', 2, 'Sindh General Knowledge', 'Medium', 'It is a provincial institution.', NOW(), NOW()),
(@sg1, 'The Benazir Income Support Programme was launched in:', '["2015", "2020", "2008", "1998"]', 2, 'Sindh General Knowledge', 'Medium', 'It is named after Benazir Bhutto.', NOW(), NOW()),
(@sg1, 'Sindh''s largest district by area is:', '["Larkana", "Hyderabad", "Tharparkar", "Karachi"]', 2, 'Sindh General Knowledge', 'Medium', 'It covers about 20,000 km².', NOW(), NOW()),
(@sg1, 'Karachi Division is divided into how many districts (since 2020)?', '["Three", "Five", "Ten", "Seven"]', 3, 'Sindh General Knowledge', 'Medium', 'Keamari became a district in 2020.', NOW(), NOW()),
(@sg1, 'Keamari district was created in:', '["2020", "2010", "1990", "2023"]', 0, 'Sindh General Knowledge', 'Medium', 'It was carved out of Karachi West.', NOW(), NOW()),
(@sg1, 'The Sindh Local Government Act was enacted in:', '["2001", "2013", "1979", "2020"]', 1, 'Sindh General Knowledge', 'Medium', 'It governs local councils in Sindh.', NOW(), NOW()),
(@sg1, 'Sindh''s official provincial symbol animal is the:', '["Sindh ibex", "Snow leopard", "Markhor", "Camel"]', 0, 'Sindh General Knowledge', 'Medium', 'The ibex lives in the Kirthar range.', NOW(), NOW()),
(@sg1, 'Sindh''s provincial bird is the:', '["Black partridge", "Peacock", "Chukar", "Houbara"]', 0, 'Sindh General Knowledge', 'Medium', 'It is common in Sindh''s plains.', NOW(), NOW()),
(@sg1, 'The Indus Delta mangrove species that dominates Sindh''s coast is:', '["Rhizophora only", "Pinus", "Avicennia marina", "Acacia"]', 2, 'Sindh General Knowledge', 'Medium', 'Planting has also introduced Rhizophora mucronata.', NOW(), NOW()),
(@sg1, 'The Kirthar National Park was established in:', '["2010", "1947", "1990", "1974"]', 3, 'Sindh General Knowledge', 'Medium', 'It is one of Pakistan''s largest national parks.', NOW(), NOW()),
(@sg1, 'Rann of Kutch Wildlife Sanctuary is located in:', '["Badin and Tharparkar districts", "Karachi", "Larkana", "Jacobabad"]', 0, 'Sindh General Knowledge', 'Medium', 'It is a vast salt marsh area.', NOW(), NOW()),
(@sg1, 'Nara Desert Wildlife Sanctuary is in district:', '["Karachi", "Badin", "Thatta", "Khairpur"]', 3, 'Sindh General Knowledge', 'Medium', 'It includes desert and wetland areas.', NOW(), NOW()),
(@sg1, 'The marsh crocodile (mugger) is found in Sindh at:', '["Thar desert", "Kirthar peaks", "Haleji Lake, Nara canal and Mangho Pir", "Karachi beaches"]', 2, 'Sindh General Knowledge', 'Medium', 'Mangho Pir has a famous crocodile pond.', NOW(), NOW()),
(@sg1, 'Green turtles nest on Karachi''s beaches at:', '["Manora only", "Sandspit and Hawke''s Bay", "Clifton only", "Port Qasim"]', 1, 'Sindh General Knowledge', 'Medium', 'Sindh Wildlife runs turtle conservation.', NOW(), NOW()),
(@sg1, 'Astola is an island off the coast of:', '["India", "Punjab", "Sindh", "Balochistan"]', 3, 'Sindh General Knowledge', 'Medium', 'Sindh''s islands include Churna and Bundal.', NOW(), NOW()),
(@sg1, 'Churna Island, popular for diving, lies near:', '["Thatta", "Gwadar", "The Sindh–Balochistan coast west of Karachi", "Port Qasim"]', 2, 'Sindh General Knowledge', 'Medium', 'It is near the Hub River mouth.', NOW(), NOW()),
(@sg1, 'Bundal Island is located near:', '["Thatta", "Sukkur", "Gwadar", "Karachi (Port Qasim area)"]', 3, 'Sindh General Knowledge', 'Medium', 'Development plans there have been controversial.', NOW(), NOW()),
(@sg1, 'The Thar coal power project uses which mining method?', '["Underground mining", "Placer mining", "Dredging", "Open-pit mining"]', 3, 'Sindh General Knowledge', 'Medium', 'Overburden is removed to reach lignite.', NOW(), NOW()),
(@sg1, 'Islamkot in Tharparkar is near:', '["Mithi airport only", "Karoonjhar", "Thar coal Block-II", "Keti Bandar"]', 2, 'Sindh General Knowledge', 'Medium', 'It is the hub of Thar coal operations.', NOW(), NOW()),
(@sg1, 'The Thar Foundation works on:', '["Port operations", "Oil refining", "Cotton marketing", "Community development in Thar coal areas"]', 3, 'Sindh General Knowledge', 'Medium', 'It runs schools and health facilities.', NOW(), NOW()),
(@sg1, 'Gorano reservoir in Thar is used for:', '["Drinking water for Karachi", "Fishing", "Storing saline water from coal mine dewatering", "Irrigation of rice"]', 2, 'Sindh General Knowledge', 'Medium', 'It has caused local concerns.', NOW(), NOW()),
(@sg1, 'Sindh''s GDP contribution to Pakistan is about:', '["10%", "30%", "60%", "5%"]', 1, 'Sindh General Knowledge', 'Medium', 'Karachi dominates Sindh''s economy.', NOW(), NOW()),
(@sg1, 'Karachi Port Trust (KPT) manages:', '["Ormara", "Gwadar Port", "Port Qasim", "Karachi Port"]', 3, 'Sindh General Knowledge', 'Medium', 'Port Qasim Authority manages Port Qasim.', NOW(), NOW()),
(@sg1, 'Sindh''s major industries include:', '["Copper smelting only", "Apple juice only", "Tea processing only", "Textiles, cement, steel, chemicals and food processing"]', 3, 'Sindh General Knowledge', 'Medium', 'Most are in Karachi.', NOW(), NOW()),
(@sg1, 'The famous handicrafts of Hala include:', '["Copper utensils only", "Ceramics, lacquerware (jandi) and handloom", "Carpets only", "Silk only"]', 1, 'Sindh General Knowledge', 'Medium', 'Hala is in Matiari district.', NOW(), NOW()),
(@sg1, 'Hala is famous for the shrine of:', '["Lal Shahbaz Qalandar", "Makhdoom Nooh", "Sachal Sarmast", "Shah Latif"]', 1, 'Sindh General Knowledge', 'Medium', 'Makhdoom Nooh translated the Quran into Persian.', NOW(), NOW()),
(@sg1, 'The Sindhi month of Chet marks the:', '["Winter season", "Spring season", "Monsoon", "Harvest of rice"]', 1, 'Sindh General Knowledge', 'Medium', 'Cheti Chand is a Sindhi Hindu festival.', NOW(), NOW()),
(@sg1, 'Cheti Chand is celebrated by Sindhi Hindus as the birth anniversary of:', '["Guru Nanak", "Jhulelal", "Krishna", "Shiva"]', 1, 'Sindh General Knowledge', 'Medium', 'It marks the Sindhi New Year.', NOW(), NOW()),
(@sg1, 'Jhulelal is revered by both Hindus and Muslims of Sindh, and is associated with:', '["The sea only", "The mountains", "The Indus River", "The desert"]', 2, 'Sindh General Knowledge', 'Medium', 'Muslims associate him with Khwaja Khizr.', NOW(), NOW()),
(@sg1, 'Muhammad Ayub Khuhro served as Chief Minister of Sindh and was known for:', '["Founding Karachi University", "Writing Shah Jo Risalo", "Building Mohenjo-daro", "Opposing Karachi''s separation from Sindh in 1948"]', 3, 'Sindh General Knowledge', 'Medium', 'Karachi was made a federal capital territory.', NOW(), NOW()),
(@sg1, 'Karachi was separated from Sindh as a federal capital territory in:', '["1955", "1970", "1948", "1936"]', 2, 'Sindh General Knowledge', 'Medium', 'It was later merged back into Sindh.', NOW(), NOW()),
(@sg1, 'Allah Bux Soomro was a Sindhi leader who:', '["Became Governor-General", "Founded the Muslim League", "Wrote poetry", "Opposed the Pakistan movement and was assassinated in 1943"]', 3, 'Sindh General Knowledge', 'Medium', 'He served as Premier of Sindh twice.', NOW(), NOW()),
(@sg1, 'Ghulam Murtaza Syed (G. M. Syed) is associated with:', '["Founding PPP", "The Khilafat movement only", "Sindhi nationalism (Sindhudesh)", "Building Sukkur Barrage"]', 2, 'Sindh General Knowledge', 'Medium', 'He was born in Sann, Jamshoro.', NOW(), NOW()),
(@sg1, 'Sir Shahnawaz Bhutto was a Sindhi politician and father of:', '["Mumtaz Bhutto", "Zulfikar Ali Bhutto", "Benazir Bhutto", "Murtaza Bhutto"]', 1, 'Sindh General Knowledge', 'Medium', 'He was Dewan of Junagadh in 1947.', NOW(), NOW()),
(@sg1, 'Pir Pagara is the spiritual leader of the:', '["Sufi order of Bhit Shah", "Kalhora dynasty", "Talpur dynasty", "Hur movement and followers in Sanghar and Khairpur"]', 3, 'Sindh General Knowledge', 'Medium', 'The Hurs resisted British rule.', NOW(), NOW()),
(@sg1, 'The Hur movement opposed:', '["British rule in Sindh", "One Unit only", "Arab conquest", "Mughal rule"]', 0, 'Sindh General Knowledge', 'Medium', 'Pir Sibghatullah Shah II was executed by the British in 1943.', NOW(), NOW()),
(@sg1, 'Sorhiya Badshah was the title of:', '["Shah Latif", "G. M. Syed", "Hosh Muhammad Sheedi", "Pir Sibghatullah Shah Rashdi II"]', 3, 'Sindh General Knowledge', 'Medium', 'He led the Hur uprising.', NOW(), NOW()),
(@sg1, 'The Sindhi word "Sain" is used as a:', '["Musical instrument", "Term of respect", "Name of a river", "Type of dish"]', 1, 'Sindh General Knowledge', 'Medium', 'It is used for elders and dignitaries.', NOW(), NOW()),
(@sg1, 'Thari people traditionally live in round huts called:', '["Chaunra", "Haveli", "Yurt", "Igloo"]', 0, 'Sindh General Knowledge', 'Medium', 'They suit the desert climate.', NOW(), NOW()),
(@sg1, 'Peacocks are a famous sight in:', '["Sukkur", "Tharparkar", "Karachi", "Hyderabad"]', 1, 'Sindh General Knowledge', 'Medium', 'Ranikhet disease outbreaks have killed many.', NOW(), NOW()),
(@sg1, 'The main source of drinking water in Thar has traditionally been:', '["Canals", "Glaciers", "Dug wells and rainwater ponds", "Desalination plants"]', 2, 'Sindh General Knowledge', 'Medium', 'Water is often brackish.', NOW(), NOW()),
(@sg1, 'The Sindh government''s flagship program for safe water in Thar has used:', '["Reverse osmosis (RO) plants", "Glacier water", "Canal diversion", "Imported water"]', 0, 'Sindh General Knowledge', 'Medium', 'Many RO plants faced maintenance problems.', NOW(), NOW()),
(@sg1, '"Kawish" and "Awami Awaz" are:', '["English dailies", "TV channels", "Sindhi newspapers", "Urdu magazines"]', 2, 'Sindh General Knowledge', 'Medium', 'Kawish is a major Sindhi daily.', NOW(), NOW()),
(@sg1, 'The English daily "Dawn" was founded by Quaid-e-Azam and is published from:', '["Islamabad", "Lahore", "Karachi", "Hyderabad"]', 2, 'Sindh General Knowledge', 'Medium', 'It was founded in Delhi in 1941 and moved to Karachi.', NOW(), NOW()),
(@sg1, 'KTN is a:', '["Sindhi-language television channel", "Radio station only", "Newspaper", "Airline"]', 0, 'Sindh General Knowledge', 'Medium', 'It is based in Karachi.', NOW(), NOW()),
(@sg1, 'Jinnah International Airport is located in:', '["Larkana", "Karachi", "Hyderabad", "Sukkur"]', 1, 'Sindh General Knowledge', 'Medium', 'Sukkur and Moenjodaro also have airports.', NOW(), NOW()),
(@sg1, 'Moenjodaro Airport serves the district of:', '["Dadu", "Sukkur", "Larkana", "Thatta"]', 2, 'Sindh General Knowledge', 'Medium', 'It is near the archaeological site.', NOW(), NOW()),
(@sg1, 'The Sindh Police''s anti-terrorism unit is the:', '["Rangers only", "NAB", "FIA", "Counter Terrorism Department (CTD)"]', 3, 'Sindh General Knowledge', 'Medium', 'Sindh Rangers are a federal paramilitary force.', NOW(), NOW()),
(@sg1, 'Pakistan Rangers (Sindh) is a:', '["Federal paramilitary force under the Ministry of Interior", "Provincial police", "Private security", "Army regiment"]', 0, 'Sindh General Knowledge', 'Medium', 'It has been deployed for Karachi operations.', NOW(), NOW()),
(@sg1, 'The Sindh Coal Mines inspectorate enforces safety mainly under the:', '["Factories Act only", "Police Order", "Mines Act 1923", "Electricity Act"]', 2, 'Sindh General Knowledge', 'Medium', 'Provinces administer mines safety after devolution.', NOW(), NOW()),
(@sg1, 'Sindh''s largest wetland complex in the Indus delta region includes:', '["Keti Bandar and Indus Delta Ramsar site", "Karachi", "Thar", "Kirthar"]', 0, 'Sindh General Knowledge', 'Medium', 'It is internationally important.', NOW(), NOW()),
(@sg1, 'The Sindh Coastal Development Authority works on:', '["Electricity tariffs", "Universities", "Development of coastal districts", "Thar coal"]', 2, 'Sindh General Knowledge', 'Medium', 'It covers Thatta, Sujawal and Badin coast.', NOW(), NOW()),
(@sg1, 'Sujawal district was created in:', '["2005", "2013", "1990", "2020"]', 1, 'Sindh General Knowledge', 'Medium', 'It was carved out of Thatta.', NOW(), NOW()),
(@sg1, 'Sukkur is home to the famous Satyan Jo Aastan, the tomb of:', '["British officers", "Mughal kings", "Seven virgins (seven ladies) on the Indus bank", "Talpur rulers"]', 2, 'Sindh General Knowledge', 'Medium', 'It is a historic site near Rohri.', NOW(), NOW()),
(@sg1, 'Masum Shah Jo Minaro, a historic tower, is located in:', '["Karachi", "Hyderabad", "Thatta", "Sukkur"]', 3, 'Sindh General Knowledge', 'Medium', 'It was built by Mir Masum Shah Bakhri around 1600.', NOW(), NOW()),
(@sg1, 'The Rohri hills are famous for:', '["Glaciers", "Mangroves", "Coal mines", "Prehistoric flint tool workshops"]', 3, 'Sindh General Knowledge', 'Medium', 'They are among the oldest archaeological sites in Sindh.', NOW(), NOW()),
(@sg1, 'Aror (Alor), near Rohri, was the capital of:', '["The British", "The Talpurs", "Raja Dahir''s kingdom", "The Kalhoras"]', 2, 'Sindh General Knowledge', 'Medium', 'The Indus changed course and the city declined.', NOW(), NOW()),
(@sg1, 'The Sindh Public Service Commission conducts:', '["Combined Competitive Examinations and recruitment tests for Sindh", "Medical licensing", "University admissions", "CSS exams"]', 0, 'Sindh General Knowledge', 'Medium', 'It is a constitutional body under provincial law.', NOW(), NOW()),
(@sg1, 'The CCE conducted by SPSC recruits for:', '["Federal services", "Banks", "Army", "Provincial services such as PCS and PMS in Sindh"]', 3, 'Sindh General Knowledge', 'Medium', 'CSS is conducted by FPSC.', NOW(), NOW()),
(@sg1, 'Sindh''s area is about 140,914 km² and population about 55.7 million. Its population density is about:', '["39.5 per km²", "3,950 per km²", "140 per km²", "395 persons per km²"]', 3, 'Sindh General Knowledge', 'Hard', '55,700,000 ÷ 140,914 ≈ 395.', NOW(), NOW()),
(@sg1, 'If Sindh Assembly has 130 general seats, 29 women''s seats and 9 non-Muslim seats, total seats are:', '["139", "159", "168", "171"]', 2, 'Sindh General Knowledge', 'Hard', '130 + 29 + 9 = 168.', NOW(), NOW()),
(@sg1, 'The Indus River enters Sindh from:', '["Balochistan", "India", "Arabian Sea", "Punjab, near Kashmore"]', 3, 'Sindh General Knowledge', 'Medium', 'It flows south to the delta.', NOW(), NOW()),
(@sg1, 'Sehwan Sharif is located in district:', '["Thatta", "Jamshoro", "Dadu", "Larkana"]', 1, 'Sindh General Knowledge', 'Medium', 'It lies on the right bank of the Indus.', NOW(), NOW()),
(@sg1, 'Mithi, Islamkot and Nagarparkar are towns of:', '["Badin", "Tharparkar", "Sanghar", "Khairpur"]', 1, 'Sindh General Knowledge', 'Medium', 'They are in the Thar desert.', NOW(), NOW()),
(@sg1, 'The famous Sufi poet Sami is associated with:', '["Urdu ghazals", "Vedantic and Sufi poetry in Sindhi", "Persian epics", "English verse"]', 1, 'Sindh General Knowledge', 'Medium', 'He lived in Shikarpur in the 18th–19th centuries.', NOW(), NOW()),
(@sg1, 'Shikarpur was historically famous as a:', '["Port city", "Coal town", "Trading and banking centre", "Mountain resort"]', 2, 'Sindh General Knowledge', 'Medium', 'Its merchants traded across Central Asia.', NOW(), NOW()),
(@sg1, 'The city of Larkana is located near:', '["Karachi", "The Thar desert", "The Arabian Sea", "The Indus on the right bank in upper Sindh"]', 3, 'Sindh General Knowledge', 'Medium', 'Mohenjo-daro is nearby.', NOW(), NOW()),
(@sg1, 'Kashmore is the:', '["Southernmost district", "Northernmost district of Sindh", "Capital", "Largest city"]', 1, 'Sindh General Knowledge', 'Medium', 'It borders Punjab and Balochistan.', NOW(), NOW()),
(@sg1, 'Thatta was the capital of Sindh under the:', '["British", "Talpurs", "Kalhoras only", "Samma and Mughal rulers"]', 3, 'Sindh General Knowledge', 'Medium', 'Later capitals were Khudabad and Hyderabad.', NOW(), NOW()),
(@sg1, 'The Indus Delta has historically had how many major creeks?', '["5", "2", "About 17", "100"]', 2, 'Sindh General Knowledge', 'Medium', 'Reduced flows have shrunk the active delta.', NOW(), NOW()),
(@sg1, 'Sindh''s main winter crop is:', '["Sugarcane", "Wheat", "Cotton", "Rice"]', 1, 'Sindh General Knowledge', 'Medium', 'It is sown in November–December.', NOW(), NOW()),
(@sg1, 'Manchar Lake, near Sehwan, is fed mainly by:', '["Sea water", "Hill torrents from the Kirthar range and Indus water through canals", "Groundwater only", "Glaciers"]', 1, 'Sindh General Knowledge', 'Medium', 'It overflowed during the 2022 floods.', NOW(), NOW());
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT t.`job_posting_id`, t.`question`, t.`options`, t.`correct`, t.`subject`, t.`difficulty`, t.`explanation`, t.`created_at`, t.`updated_at` FROM `tmp_new_mcqs` t
WHERE t.`job_posting_id` IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = t.`job_posting_id` AND x.`question` = t.`question`);
DROP TEMPORARY TABLE `tmp_new_mcqs`;

-- Junior Inspector of Coal Mines: new MCQ set(s)
SET @mn1 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-junior-inspector-of-coal-mines-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@mn1 IS NULL, 'NOT FOUND: Junior Inspector of Coal Mines', CONCAT('Junior Inspector of Coal Mines: job id ', @mn1)) AS status;
SET @has_new := (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @mn1 AND `subject` = 'Mining Engineering & Geology');
SELECT IF(@has_new > 0, 'Mining Engineering & Geology already present - existing questions will be skipped (safe to re-run)', 'Adding 300 Mining Engineering & Geology MCQs') AS status;
DROP TEMPORARY TABLE IF EXISTS `tmp_new_mcqs`;
CREATE TEMPORARY TABLE `tmp_new_mcqs` LIKE `mcqs`;
INSERT INTO `tmp_new_mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`) VALUES
(@mn1, 'A mineral is:', '["A naturally occurring inorganic solid with a definite chemical composition and crystal structure", "Any rock", "An organic substance", "A fossil"]', 0, 'Mining Engineering & Geology', 'Medium', 'Rocks are aggregates of minerals.', NOW(), NOW()),
(@mn1, 'Mohs scale measures the:', '["Relative hardness of minerals", "Melting point", "Density", "Colour"]', 0, 'Mining Engineering & Geology', 'Medium', 'It ranges from 1 (talc) to 10 (diamond).', NOW(), NOW()),
(@mn1, 'On the Mohs scale, the softest mineral is:', '["Talc", "Quartz", "Gypsum", "Calcite"]', 0, 'Mining Engineering & Geology', 'Medium', 'Gypsum is 2 and calcite is 3.', NOW(), NOW()),
(@mn1, 'On the Mohs scale, quartz has a hardness of:', '["5", "3", "9", "7"]', 3, 'Mining Engineering & Geology', 'Medium', 'Topaz is 8 and corundum is 9.', NOW(), NOW()),
(@mn1, 'The hardest natural mineral is:', '["Topaz", "Corundum", "Diamond", "Quartz"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is pure carbon.', NOW(), NOW()),
(@mn1, 'Streak of a mineral is the colour of its:', '["Surface", "Powder", "Fracture", "Crystal faces"]', 1, 'Mining Engineering & Geology', 'Medium', 'It is tested on unglazed porcelain.', NOW(), NOW()),
(@mn1, 'Cleavage in minerals refers to:', '["Hardness", "Breaking along smooth planes of weakness", "Colour", "Irregular breaking"]', 1, 'Mining Engineering & Geology', 'Medium', 'Mica has perfect cleavage in one direction.', NOW(), NOW()),
(@mn1, 'The most abundant mineral group in the Earth''s crust is:', '["Carbonates", "Oxides", "Sulphides", "Silicates"]', 3, 'Mining Engineering & Geology', 'Medium', 'Feldspars and quartz are silicates.', NOW(), NOW()),
(@mn1, 'The most abundant element in the Earth''s crust is:', '["Oxygen", "Silicon", "Iron", "Aluminium"]', 0, 'Mining Engineering & Geology', 'Medium', 'Silicon is second.', NOW(), NOW()),
(@mn1, 'The most abundant metal in the Earth''s crust is:', '["Copper", "Iron", "Aluminium", "Gold"]', 2, 'Mining Engineering & Geology', 'Medium', 'Iron is the second most abundant metal.', NOW(), NOW()),
(@mn1, 'Galena is the main ore of:', '["Zinc", "Copper", "Lead", "Iron"]', 2, 'Mining Engineering & Geology', 'Medium', 'Sphalerite is the main ore of zinc.', NOW(), NOW()),
(@mn1, 'Haematite is an ore of:', '["Tin", "Iron", "Copper", "Aluminium"]', 1, 'Mining Engineering & Geology', 'Medium', 'Magnetite is another iron ore.', NOW(), NOW()),
(@mn1, 'Bauxite is the main ore of:', '["Iron", "Copper", "Aluminium", "Lead"]', 2, 'Mining Engineering & Geology', 'Medium', 'Aluminium is extracted by electrolysis.', NOW(), NOW()),
(@mn1, 'Chalcopyrite is an ore of:', '["Lead", "Copper", "Gold", "Zinc"]', 1, 'Mining Engineering & Geology', 'Medium', 'It is a copper iron sulphide.', NOW(), NOW()),
(@mn1, 'Chromite is the ore of chromium and is mined in Pakistan at:', '["Thar", "Khewra", "Muslim Bagh, Balochistan", "Chiniot"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is found in ophiolite rocks.', NOW(), NOW()),
(@mn1, 'Pyrite is commonly known as:', '["Fool''s gold", "Black gold", "White gold", "Rose gold"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is iron sulphide.', NOW(), NOW()),
(@mn1, 'Gypsum is chemically:', '["Hydrated calcium sulphate", "Sodium chloride", "Calcium carbonate", "Silicon dioxide"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is used in cement and plaster.', NOW(), NOW()),
(@mn1, 'Rock salt (halite) is mined at Khewra in the:', '["Salt Range, Punjab", "Thar desert", "Chagai hills", "Kirthar Range"]', 0, 'Mining Engineering & Geology', 'Medium', 'Khewra is one of the oldest salt mines in the world.', NOW(), NOW()),
(@mn1, 'Reko Diq in Chagai district is known for:', '["Copper and gold", "Gypsum", "Salt", "Coal"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is one of the world''s largest undeveloped copper-gold deposits.', NOW(), NOW()),
(@mn1, 'Saindak project in Balochistan produces:', '["Copper and gold", "Chromite", "Iron ore", "Coal"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is operated with Chinese partners.', NOW(), NOW()),
(@mn1, 'Chiniot in Punjab has significant deposits of:', '["Coal", "Salt", "Copper", "Iron ore"]', 3, 'Mining Engineering & Geology', 'Medium', 'Discoveries were announced in 2015.', NOW(), NOW()),
(@mn1, 'The rock cycle describes:', '["Mineral prices", "Water movement", "Plate motion only", "Transformation of rocks among igneous, sedimentary and metamorphic types"]', 3, 'Mining Engineering & Geology', 'Medium', 'Weathering, melting and metamorphism drive it.', NOW(), NOW()),
(@mn1, 'Granite is an example of an:', '["Intrusive igneous rock", "Metamorphic rock", "Sedimentary rock", "Extrusive igneous rock"]', 0, 'Mining Engineering & Geology', 'Medium', 'It cools slowly underground forming large crystals.', NOW(), NOW()),
(@mn1, 'Basalt is an example of an:', '["Sedimentary rock", "Intrusive igneous rock", "Extrusive igneous rock", "Metamorphic rock"]', 2, 'Mining Engineering & Geology', 'Medium', 'It cools quickly at the surface.', NOW(), NOW()),
(@mn1, 'Limestone metamorphoses into:', '["Marble", "Gneiss", "Slate", "Quartzite"]', 0, 'Mining Engineering & Geology', 'Medium', 'Pakistan has large marble deposits.', NOW(), NOW()),
(@mn1, 'Shale metamorphoses into:', '["Marble", "Granite", "Slate", "Quartzite"]', 2, 'Mining Engineering & Geology', 'Medium', 'Further metamorphism forms phyllite and schist.', NOW(), NOW()),
(@mn1, 'Sandstone metamorphoses into:', '["Marble", "Quartzite", "Slate", "Schist"]', 1, 'Mining Engineering & Geology', 'Medium', 'It is very hard and resistant.', NOW(), NOW()),
(@mn1, 'Coal is classified as a:', '["Sedimentary (organic) rock", "Igneous rock", "Metamorphic rock always", "Mineral"]', 0, 'Mining Engineering & Geology', 'Medium', 'Anthracite is sometimes considered metamorphic.', NOW(), NOW()),
(@mn1, 'The law of superposition states that in undisturbed strata:', '["Layers are vertical", "Older layers lie below younger layers", "All layers are the same age", "Younger layers are at the bottom"]', 1, 'Mining Engineering & Geology', 'Medium', 'It was formulated by Nicolas Steno.', NOW(), NOW()),
(@mn1, 'The principle of uniformitarianism states that:', '["Present processes explain the geological past", "Fossils are random", "Catastrophes only shaped the Earth", "The Earth is unchanging"]', 0, 'Mining Engineering & Geology', 'Medium', '"The present is the key to the past" (Hutton, Lyell).', NOW(), NOW()),
(@mn1, 'The founder of modern geology is often considered to be:', '["Charles Darwin", "Alfred Wegener", "Isaac Newton", "James Hutton"]', 3, 'Mining Engineering & Geology', 'Medium', 'He proposed uniformitarianism.', NOW(), NOW()),
(@mn1, 'Continental drift was proposed by:', '["James Hutton", "Alfred Wegener", "Harry Hess", "Charles Lyell"]', 1, 'Mining Engineering & Geology', 'Medium', 'He suggested the supercontinent Pangaea.', NOW(), NOW()),
(@mn1, 'An anticline is a fold that is:', '["Flat", "Vertical only", "Arched downward", "Arched upward with oldest rocks at the core"]', 3, 'Mining Engineering & Geology', 'Medium', 'A syncline is folded downward.', NOW(), NOW()),
(@mn1, 'A syncline is a fold that is:', '["A joint", "A fault", "Folded downward with youngest rocks at the core", "Arched upward"]', 2, 'Mining Engineering & Geology', 'Medium', 'Coal seams are often preserved in synclines.', NOW(), NOW()),
(@mn1, 'Strike of a bed is the:', '["Angle of inclination", "Thickness", "Direction of a horizontal line on the bedding plane", "Age"]', 2, 'Mining Engineering & Geology', 'Medium', 'Dip is measured at right angles to strike.', NOW(), NOW()),
(@mn1, 'Dip of a bed is the:', '["Angle between the bedding plane and the horizontal", "Direction of horizontal line", "Thickness", "Length"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is measured with a clinometer.', NOW(), NOW()),
(@mn1, 'A Brunton compass is used by geologists to measure:', '["Temperature", "Rock age", "Strike and dip", "Hardness"]', 2, 'Mining Engineering & Geology', 'Medium', 'It combines compass and clinometer.', NOW(), NOW()),
(@mn1, 'A normal fault occurs when the hanging wall moves:', '["Down relative to the footwall", "Not at all", "Horizontally only", "Up relative to the footwall"]', 0, 'Mining Engineering & Geology', 'Medium', 'It results from tension.', NOW(), NOW()),
(@mn1, 'A reverse (thrust) fault occurs when the hanging wall moves:', '["Up relative to the footwall", "Not at all", "Horizontally only", "Down"]', 0, 'Mining Engineering & Geology', 'Medium', 'It results from compression.', NOW(), NOW()),
(@mn1, 'A strike-slip fault involves:', '["Vertical movement only", "No movement", "Horizontal movement along the fault", "Folding"]', 2, 'Mining Engineering & Geology', 'Medium', 'The Chaman Fault is a major strike-slip fault.', NOW(), NOW()),
(@mn1, 'The Chaman Fault is located in:', '["Gilgit", "Punjab", "Balochistan near the Afghan border", "Sindh"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is a major plate boundary fault.', NOW(), NOW()),
(@mn1, 'A joint differs from a fault in that a joint:', '["Shows large displacement", "Shows no significant displacement", "Is a mineral", "Is a fold"]', 1, 'Mining Engineering & Geology', 'Medium', 'Joints control blasting and stability.', NOW(), NOW()),
(@mn1, 'An unconformity represents:', '["A fault", "A fold", "A continuous sequence", "A gap in the geological record due to erosion or non-deposition"]', 3, 'Mining Engineering & Geology', 'Medium', 'It marks missing time.', NOW(), NOW()),
(@mn1, 'An outcrop is:', '["An underground mine", "A mineral crystal", "A fossil", "Exposure of bedrock at the surface"]', 3, 'Mining Engineering & Geology', 'Medium', 'Geological mapping studies outcrops.', NOW(), NOW()),
(@mn1, 'A geological map shows:', '["Distribution of rock units and structures", "Population", "Only rivers", "Only roads"]', 0, 'Mining Engineering & Geology', 'Medium', 'It uses colours and symbols for formations.', NOW(), NOW()),
(@mn1, 'Exploration drilling for minerals is mainly done to:', '["Ventilate mines", "Pump water", "Obtain core samples and assess deposit size and grade", "Transport ore"]', 2, 'Mining Engineering & Geology', 'Medium', 'Diamond core drilling is common.', NOW(), NOW()),
(@mn1, 'Ore grade refers to:', '["Depth of mine", "Price of ore", "Size of the mine", "Concentration of valuable mineral in the ore"]', 3, 'Mining Engineering & Geology', 'Medium', 'Low-grade ores need large-scale mining.', NOW(), NOW()),
(@mn1, 'Cut-off grade is the:', '["Average grade", "Minimum grade at which ore can be mined economically", "Waste grade", "Maximum grade"]', 1, 'Mining Engineering & Geology', 'Medium', 'It separates ore from waste.', NOW(), NOW()),
(@mn1, 'Overburden is:', '["Mine water", "Mine gas", "The ore itself", "Waste rock or soil overlying a mineral deposit"]', 3, 'Mining Engineering & Geology', 'Medium', 'It is removed in surface mining.', NOW(), NOW()),
(@mn1, 'Stripping ratio in open-pit mining is:', '["Volume of overburden removed per unit of ore", "Depth per year", "Price per tonne", "Ore per worker"]', 0, 'Mining Engineering & Geology', 'Medium', 'Higher ratios increase costs.', NOW(), NOW()),
(@mn1, 'Open-pit mining is suitable when:', '["Only underground", "Deposits are very deep and narrow", "Only for coal seams below 1 km", "Deposits are near the surface and large"]', 3, 'Mining Engineering & Geology', 'Medium', 'Thar coal is mined by open-pit.', NOW(), NOW()),
(@mn1, 'Strip mining is commonly used for:', '["Oil", "Salt domes only", "Shallow, flat-lying coal seams", "Deep vein gold"]', 2, 'Mining Engineering & Geology', 'Medium', 'Overburden is removed in strips.', NOW(), NOW()),
(@mn1, 'Underground mining is used when:', '["Only for sand", "Deposits are too deep for economical surface mining", "Overburden is thin", "Deposits are at the surface"]', 1, 'Mining Engineering & Geology', 'Medium', 'Most Balochistan coal mines are underground.', NOW(), NOW()),
(@mn1, 'An adit is:', '["A waste dump", "A horizontal or nearly horizontal entrance to a mine from a hillside", "A vertical shaft", "A ventilation fan"]', 1, 'Mining Engineering & Geology', 'Medium', 'It allows drainage by gravity.', NOW(), NOW()),
(@mn1, 'A shaft is:', '["An ore dump", "A blast hole", "A horizontal tunnel", "A vertical or steeply inclined opening from the surface to underground workings"]', 3, 'Mining Engineering & Geology', 'Medium', 'It is used for hoisting and ventilation.', NOW(), NOW()),
(@mn1, 'An incline in mining is:', '["A sloping roadway from the surface or between levels", "A waste pile", "A flat drift", "A vertical shaft"]', 0, 'Mining Engineering & Geology', 'Medium', 'Inclines are common in small coal mines.', NOW(), NOW()),
(@mn1, 'A winze is:', '["A fan", "An upward opening", "A vertical or inclined opening driven downward from a level underground", "A surface pit"]', 2, 'Mining Engineering & Geology', 'Medium', 'A raise is driven upward.', NOW(), NOW()),
(@mn1, 'A raise is:', '["A haul road", "An opening driven upward from a level", "A surface shaft", "An opening driven downward"]', 1, 'Mining Engineering & Geology', 'Medium', 'Raises connect levels for ventilation and ore passes.', NOW(), NOW()),
(@mn1, 'A stope is:', '["A ventilation door", "An access tunnel", "A shaft station", "An underground excavation from which ore is extracted"]', 3, 'Mining Engineering & Geology', 'Medium', 'Stoping methods vary with ore body geometry.', NOW(), NOW()),
(@mn1, 'Room and pillar (bord and pillar) mining involves:', '["Block caving", "Surface stripping", "Extracting coal in rooms while leaving pillars to support the roof", "Removing the whole seam in one long face"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is widely used in Pakistani coal mines.', NOW(), NOW()),
(@mn1, 'Longwall mining involves:', '["Hand digging only", "Open-pit mining", "Leaving permanent pillars only", "Extracting coal along a long face with powered supports, allowing the roof to cave behind"]', 3, 'Mining Engineering & Geology', 'Medium', 'It has high recovery and productivity.', NOW(), NOW()),
(@mn1, 'In longwall mining, the caved area behind the face is called the:', '["Goaf (gob)", "Raise", "Adit", "Stope"]', 0, 'Mining Engineering & Geology', 'Medium', 'Goaf gases can be hazardous.', NOW(), NOW()),
(@mn1, 'Depillaring in bord and pillar mining means:', '["Leaving pillars forever", "Building pillars", "Extracting the pillars left during development", "Ventilating pillars"]', 2, 'Mining Engineering & Geology', 'Medium', 'It increases recovery but raises roof-fall risk.', NOW(), NOW()),
(@mn1, 'Cut-and-fill stoping involves:', '["Mining ore in slices and filling the void with waste or tailings", "Leaving open stopes", "Surface mining", "Caving the ore"]', 0, 'Mining Engineering & Geology', 'Medium', 'It suits irregular, steep ore bodies.', NOW(), NOW()),
(@mn1, 'Block caving is:', '["A surface method", "A mass underground method where ore caves under its own weight", "Hand mining", "Strip mining"]', 1, 'Mining Engineering & Geology', 'Medium', 'It suits large, low-grade ore bodies.', NOW(), NOW()),
(@mn1, 'Sublevel stoping is used for:', '["Steeply dipping, competent ore bodies", "Flat coal seams only", "Salt domes only", "Placer deposits"]', 0, 'Mining Engineering & Geology', 'Medium', 'Ore is blasted from sublevels into an open stope.', NOW(), NOW()),
(@mn1, 'Placer mining extracts:', '["Salt from domes", "Coal from seams", "Oil", "Heavy minerals such as gold from river sediments"]', 3, 'Mining Engineering & Geology', 'Medium', 'Panning and dredging are placer methods.', NOW(), NOW()),
(@mn1, 'Solution mining is commonly used for:', '["Copper only", "Salt and potash", "Coal", "Iron ore"]', 1, 'Mining Engineering & Geology', 'Medium', 'Water dissolves the mineral, which is pumped out.', NOW(), NOW()),
(@mn1, 'Mine ventilation is required to:', '["Supply fresh air and dilute and remove harmful gases and dust", "Cool the surface", "Increase dust", "Store gas"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is a legal requirement in mines.', NOW(), NOW()),
(@mn1, 'The main fan in a mine may operate as:', '["Only filtering", "Only cooling", "Only heating", "Exhausting or forcing"]', 3, 'Mining Engineering & Geology', 'Medium', 'Exhausting fans are common in coal mines.', NOW(), NOW()),
(@mn1, 'Brattice cloth is used underground to:', '["Direct ventilation air to the working face", "Drain water", "Carry coal", "Support the roof"]', 0, 'Mining Engineering & Geology', 'Medium', 'It forms temporary partitions.', NOW(), NOW()),
(@mn1, 'Ventilation doors (air-lock doors) in mines are used to:', '["Store explosives", "Support the roof", "Control and direct airflow", "Keep miners out"]', 2, 'Mining Engineering & Geology', 'Medium', 'Doors are often installed in pairs.', NOW(), NOW()),
(@mn1, 'An anemometer is used in mines to measure:', '["Gas concentration", "Rock hardness", "Temperature", "Air velocity"]', 3, 'Mining Engineering & Geology', 'Medium', 'Air quantity = velocity x area.', NOW(), NOW()),
(@mn1, 'Firedamp is the miners'' term for:', '["Methane", "Carbon dioxide", "Carbon monoxide", "Hydrogen sulphide"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is the main explosive gas in coal mines.', NOW(), NOW()),
(@mn1, 'Methane is explosive in air at concentrations of about:', '["5% to 15%", "50% to 80%", "0.1% to 1%", "20% to 40%"]', 0, 'Mining Engineering & Geology', 'Medium', 'The most explosive mixture is around 9.5%.', NOW(), NOW()),
(@mn1, 'Methane is lighter than air, so it tends to accumulate:', '["In water", "Near the roof and in cavities", "Near the floor", "Only outside"]', 1, 'Mining Engineering & Geology', 'Medium', 'Roof layering must be dispersed.', NOW(), NOW()),
(@mn1, 'Blackdamp (chokedamp) is:', '["Methane", "Carbon monoxide", "Hydrogen sulphide", "Oxygen-deficient air with excess carbon dioxide and nitrogen"]', 3, 'Mining Engineering & Geology', 'Medium', 'It can cause suffocation.', NOW(), NOW()),
(@mn1, 'Whitedamp is the miners'' term for:', '["Carbon dioxide", "Methane", "Carbon monoxide", "Nitrogen"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is highly toxic and odourless.', NOW(), NOW()),
(@mn1, 'Afterdamp is the mixture of gases produced after:', '["Ventilation", "A mine fire or explosion", "Pumping water", "Blasting only in quarries"]', 1, 'Mining Engineering & Geology', 'Medium', 'It contains carbon monoxide and kills many miners.', NOW(), NOW()),
(@mn1, 'Stinkdamp is:', '["Methane", "Carbon monoxide", "Hydrogen sulphide", "Carbon dioxide"]', 2, 'Mining Engineering & Geology', 'Medium', 'It smells like rotten eggs.', NOW(), NOW()),
(@mn1, 'The flame safety lamp was invented in 1815 by:', '["Thomas Edison", "Humphry Davy", "James Watt", "George Stephenson"]', 1, 'Mining Engineering & Geology', 'Medium', 'It was used to detect methane safely.', NOW(), NOW()),
(@mn1, 'In a flame safety lamp, the presence of methane is shown by:', '["Change in flame colour to red", "A blue cap (halo) above the flame", "No change", "Lamp going off immediately always"]', 1, 'Mining Engineering & Geology', 'Medium', 'The cap height indicates the percentage.', NOW(), NOW()),
(@mn1, 'A methanometer is used to:', '["Measure rock strength", "Measure dust", "Measure methane concentration", "Measure noise"]', 2, 'Mining Engineering & Geology', 'Medium', 'Modern mines use electronic gas detectors.', NOW(), NOW()),
(@mn1, 'Coal dust explosions are prevented by:', '["Adding more coal dust", "Using open flames", "Reducing ventilation", "Stone dusting with inert limestone dust"]', 3, 'Mining Engineering & Geology', 'Medium', 'Inert dust suppresses flame propagation.', NOW(), NOW()),
(@mn1, 'A self-rescuer is:', '["A lamp", "A first aid kit", "A personal breathing device used to escape from toxic gases", "A rope"]', 2, 'Mining Engineering & Geology', 'Medium', 'Filter self-rescuers protect against CO.', NOW(), NOW()),
(@mn1, 'Mine rescue teams use:', '["Breathing apparatus to enter irrespirable atmospheres", "Only shovels", "Bicycles", "Only ropes"]', 0, 'Mining Engineering & Geology', 'Medium', 'Regular training is required.', NOW(), NOW()),
(@mn1, 'Spontaneous combustion of coal is caused by:', '["Lightning", "Electric sparks only", "Slow oxidation of coal generating heat", "Water"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is a risk in goaf areas and stockpiles.', NOW(), NOW()),
(@mn1, 'Roof falls are a leading cause of:', '["Gas explosions", "Noise", "Fatalities in underground coal mines", "Mine flooding"]', 2, 'Mining Engineering & Geology', 'Medium', 'Proper roof support reduces them.', NOW(), NOW()),
(@mn1, 'Roof bolting supports the roof by:', '["Adding water", "Ventilation", "Anchoring rock layers together", "Removing the roof"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is widely used in modern mines.', NOW(), NOW()),
(@mn1, 'Timber supports in mines include:', '["Props, cogs and bars", "Brattice", "Steel ropes only", "Concrete slabs only"]', 0, 'Mining Engineering & Geology', 'Medium', 'Timber gives audible warning before failure.', NOW(), NOW()),
(@mn1, 'Steel arches are used to support:', '["Fans", "Roadways and tunnels underground", "Surface buildings", "Shafts only"]', 1, 'Mining Engineering & Geology', 'Medium', 'They are common in main haulage roads.', NOW(), NOW()),
(@mn1, 'Subsidence above underground mines is:', '["Rockburst", "Sinking of the ground surface due to extraction", "Flooding", "Uplift of land"]', 1, 'Mining Engineering & Geology', 'Medium', 'It can damage buildings and roads.', NOW(), NOW()),
(@mn1, 'A rockburst is:', '["A fault", "A sudden violent failure of rock under high stress", "A gas explosion", "A planned blast"]', 1, 'Mining Engineering & Geology', 'Medium', 'It occurs in deep hard-rock mines.', NOW(), NOW()),
(@mn1, 'Mine drainage is required to:', '["Cool fans", "Supply drinking water", "Ventilate", "Remove water entering mine workings"]', 3, 'Mining Engineering & Geology', 'Medium', 'Pumps and sumps are used.', NOW(), NOW()),
(@mn1, 'A sump in a mine is:', '["A ventilation fan", "A shaft station", "A storage for explosives", "A low point where water collects to be pumped out"]', 3, 'Mining Engineering & Geology', 'Medium', 'Pumps lift water to the surface.', NOW(), NOW()),
(@mn1, 'Inrush of water in mines is prevented by:', '["Removing all pillars", "Ignoring old maps", "Blasting near water", "Leaving barrier pillars and advance drilling near old workings"]', 3, 'Mining Engineering & Geology', 'Medium', 'Accurate mine plans are vital.', NOW(), NOW()),
(@mn1, 'Accurate mine plans are important because they:', '["Decorate offices", "Are optional", "Show workings, hazards and old abandoned areas", "Show only surface roads"]', 2, 'Mining Engineering & Geology', 'Medium', 'Errors can cause inrushes and accidents.', NOW(), NOW()),
(@mn1, 'ANFO is an explosive made from:', '["Ammonium nitrate and fuel oil", "TNT and water", "Gunpowder only", "Nitroglycerine and sand"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is widely used in surface mining.', NOW(), NOW()),
(@mn1, 'Permitted (permissible) explosives are used in coal mines because they:', '["Are more powerful", "Are cheaper", "Are less likely to ignite methane and coal dust", "Produce more flame"]', 2, 'Mining Engineering & Geology', 'Medium', 'They are approved by authorities for gassy mines.', NOW(), NOW()),
(@mn1, 'A detonator is used to:', '["Initiate the main explosive charge", "Measure gas", "Ventilate the mine", "Support the roof"]', 0, 'Mining Engineering & Geology', 'Medium', 'Electric and non-electric detonators are used.', NOW(), NOW()),
(@mn1, 'Delay detonators in blasting help to:', '["Fire holes in sequence to improve fragmentation and reduce vibration", "Avoid explosives", "Cool the explosive", "Fire all holes at once"]', 0, 'Mining Engineering & Geology', 'Medium', 'Delays are in milliseconds.', NOW(), NOW()),
(@mn1, 'A misfire in blasting means:', '["A successful blast", "A charge failed to explode", "A blast in the wrong place", "An early blast"]', 1, 'Mining Engineering & Geology', 'Medium', 'Misfires must be handled by trained shotfirers.', NOW(), NOW()),
(@mn1, 'The person licensed to fire shots (blasts) in a mine is the:', '["Shotfirer (blaster)", "Overman", "Mine manager only", "Sirdar only"]', 0, 'Mining Engineering & Geology', 'Medium', 'He must hold a valid certificate.', NOW(), NOW()),
(@mn1, 'Stemming in a blast hole is:', '["The detonator", "The explosive", "The fuse", "Inert material placed above the charge to confine it"]', 3, 'Mining Engineering & Geology', 'Medium', 'Clay or sand is commonly used.', NOW(), NOW()),
(@mn1, 'Flyrock in surface blasting is:', '["Dust", "Water", "Gas", "Rock fragments thrown dangerously far from the blast"]', 3, 'Mining Engineering & Geology', 'Medium', 'Proper design and stemming reduce it.', NOW(), NOW()),
(@mn1, 'Ground vibration from blasting is measured as:', '["Peak particle velocity (PPV)", "Decibels only", "Tonnes", "Kilowatts"]', 0, 'Mining Engineering & Geology', 'Medium', 'Limits protect nearby structures.', NOW(), NOW()),
(@mn1, 'Haulage in underground mines refers to:', '["Transporting ore and men along roadways", "Blasting", "Pumping", "Ventilation"]', 0, 'Mining Engineering & Geology', 'Medium', 'Belt conveyors and rail haulage are used.', NOW(), NOW()),
(@mn1, 'Hoisting in mines refers to:', '["Raising ore, materials and people through shafts", "Horizontal transport", "Blasting", "Ventilation"]', 0, 'Mining Engineering & Geology', 'Medium', 'Winders and cages or skips are used.', NOW(), NOW()),
(@mn1, 'A cage in a mine shaft carries:', '["Only ore in bulk", "Water", "Air", "Men and materials"]', 3, 'Mining Engineering & Geology', 'Medium', 'Skips carry ore in bulk.', NOW(), NOW()),
(@mn1, 'A headframe is:', '["A waste dump", "An underground pillar", "The structure above a shaft supporting the hoisting sheaves", "A ventilation door"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is a landmark of underground mines.', NOW(), NOW()),
(@mn1, 'A continuous miner is a machine that:', '["Transports men", "Pumps water", "Drills blast holes only", "Cuts and loads coal continuously"]', 3, 'Mining Engineering & Geology', 'Medium', 'It is used in room and pillar mining.', NOW(), NOW()),
(@mn1, 'A shearer is used in:', '["Longwall mining to cut coal along the face", "Open-pit mining", "Shaft sinking", "Ventilation"]', 0, 'Mining Engineering & Geology', 'Medium', 'It travels along an armoured face conveyor.', NOW(), NOW()),
(@mn1, 'Draglines are used in surface mining to:', '["Remove overburden", "Ventilate", "Drill underground", "Hoist men"]', 0, 'Mining Engineering & Geology', 'Medium', 'They have a large bucket on a boom.', NOW(), NOW()),
(@mn1, 'Bucket-wheel excavators are used for:', '["Hard rock underground", "Gold panning", "Continuous excavation of soft overburden and lignite", "Shaft sinking"]', 2, 'Mining Engineering & Geology', 'Medium', 'They are used in large lignite mines.', NOW(), NOW()),
(@mn1, 'Truck-and-shovel systems are common in:', '["Solution mining", "Open-pit mines", "Underground coal faces", "Shafts"]', 1, 'Mining Engineering & Geology', 'Medium', 'Thar coal uses shovels and dump trucks.', NOW(), NOW()),
(@mn1, 'Dewatering in open-pit mines involves:', '["Adding water", "Lowering groundwater levels with wells and pumps", "Diverting rivers only", "Flooding the pit"]', 1, 'Mining Engineering & Geology', 'Medium', 'Thar requires major dewatering.', NOW(), NOW()),
(@mn1, 'Bench height and width in open pits are designed for:', '["Lighting", "Decoration", "Ventilation", "Slope stability and safe equipment operation"]', 3, 'Mining Engineering & Geology', 'Medium', 'Pit slopes must be monitored.', NOW(), NOW()),
(@mn1, 'Mine reclamation means:', '["Restoring mined land after mining", "Abandoning mines without action", "Opening new mines", "Increasing waste"]', 0, 'Mining Engineering & Geology', 'Medium', 'It includes backfilling, topsoil and revegetation.', NOW(), NOW()),
(@mn1, 'Acid mine drainage is caused by:', '["Coal dust", "Fresh rainwater only", "Oxidation of sulphide minerals such as pyrite producing acidic water", "Excess limestone"]', 2, 'Mining Engineering & Geology', 'Medium', 'It pollutes streams with acid and metals.', NOW(), NOW()),
(@mn1, 'Tailings are:', '["Waste materials left after ore processing", "Explosives", "Ore before mining", "Mine gases"]', 0, 'Mining Engineering & Geology', 'Medium', 'They are stored in tailings dams.', NOW(), NOW()),
(@mn1, 'Mineral processing (beneficiation) aims to:', '["Mine ore", "Ventilate mines", "Blast rock", "Separate valuable minerals from waste"]', 3, 'Mining Engineering & Geology', 'Medium', 'Crushing, grinding and flotation are steps.', NOW(), NOW()),
(@mn1, 'Froth flotation separates minerals based on:', '["Colour", "Size only", "Hardness", "Differences in surface properties (hydrophobicity)"]', 3, 'Mining Engineering & Geology', 'Medium', 'It is used for copper and lead-zinc ores.', NOW(), NOW()),
(@mn1, 'Coal washing is done to:', '["Add moisture", "Increase ash", "Reduce ash and sulphur content", "Colour the coal"]', 2, 'Mining Engineering & Geology', 'Medium', 'It improves coal quality.', NOW(), NOW()),
(@mn1, 'Proximate analysis of coal determines:', '["Moisture, volatile matter, ash and fixed carbon", "Density only", "Calorific value only", "Carbon, hydrogen, nitrogen and sulphur"]', 0, 'Mining Engineering & Geology', 'Medium', 'Ultimate analysis gives elemental composition.', NOW(), NOW()),
(@mn1, 'Ultimate analysis of coal determines:', '["Moisture and ash only", "Carbon, hydrogen, nitrogen, sulphur and oxygen", "Volatile matter only", "Price"]', 1, 'Mining Engineering & Geology', 'Medium', 'It is used in combustion calculations.', NOW(), NOW()),
(@mn1, 'High ash content in coal:', '["Has no effect", "Increases heating value", "Improves combustion", "Reduces its heating value"]', 3, 'Mining Engineering & Geology', 'Medium', 'Ash must be disposed of.', NOW(), NOW()),
(@mn1, 'High sulphur coal causes:', '["No problems", "Less pollution", "Sulphur dioxide emissions and acid rain", "Higher heating value only"]', 2, 'Mining Engineering & Geology', 'Medium', 'Many Pakistani coals are high in sulphur.', NOW(), NOW()),
(@mn1, 'Lakhra coalfield is located in:', '["Jamshoro district, Sindh", "Balochistan", "Tharparkar", "Punjab"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is one of Sindh''s older coalfields.', NOW(), NOW()),
(@mn1, 'Sonda–Thatta and Meting–Jhimpir are:', '["Coalfields in Sindh", "Salt mines", "Gas fields", "Gold mines"]', 0, 'Mining Engineering & Geology', 'Medium', 'They have lignite to sub-bituminous coal.', NOW(), NOW()),
(@mn1, 'Coal in Balochistan is mined in areas such as:', '["Lakhra", "Khewra", "Duki, Sor Range, Degari and Mach", "Thar"]', 2, 'Mining Engineering & Geology', 'Medium', 'Mines are mostly underground.', NOW(), NOW()),
(@mn1, 'Coal in Punjab is found in the:', '["Salt Range and Makarwal", "Lahore", "Cholistan", "Thar"]', 0, 'Mining Engineering & Geology', 'Medium', 'Production is relatively small.', NOW(), NOW()),
(@mn1, 'Coal in Khyber Pakhtunkhwa is mined at:', '["Cherat and Hangu areas", "Lakhra", "Thar", "Duki"]', 0, 'Mining Engineering & Geology', 'Medium', 'Coal also occurs in the Darra Adam Khel area.', NOW(), NOW()),
(@mn1, 'Pakistan Mineral Development Corporation (PMDC) operates:', '["Coal and salt mines including Khewra", "Oil refineries", "Railways", "Power plants"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is a federal public sector company.', NOW(), NOW()),
(@mn1, 'The Mines Act in force in Pakistan dates from:', '["2010", "1947", "1923", "1973"]', 2, 'Mining Engineering & Geology', 'Medium', 'Provinces administer it after devolution.', NOW(), NOW()),
(@mn1, 'Coal mines in Pakistan are regulated by the Mines Act 1923 and the:', '["Factories Act 1934 only", "Electricity Act", "Coal Mines Regulations 1926", "Police Order"]', 2, 'Mining Engineering & Geology', 'Medium', 'They set safety standards.', NOW(), NOW()),
(@mn1, 'Under the Mines Act, the person responsible for overall management of a mine is the:', '["Mine Manager", "Sirdar", "Shotfirer", "Labourer"]', 0, 'Mining Engineering & Geology', 'Medium', 'He must hold a manager''s certificate of competency.', NOW(), NOW()),
(@mn1, 'The Inspectorate of Mines is responsible for:', '["Selling coal", "Fixing coal prices", "Building roads", "Enforcing safety laws and investigating accidents in mines"]', 3, 'Mining Engineering & Geology', 'Medium', 'Inspectors can stop unsafe work.', NOW(), NOW()),
(@mn1, 'A Mine Sirdar is:', '["The mine owner", "A truck driver", "A supervisory official responsible for safety in a district of the mine", "An accountant"]', 2, 'Mining Engineering & Geology', 'Medium', 'A Sirdar certificate is required.', NOW(), NOW()),
(@mn1, 'An Overman in a mine supervises:', '["Only accounts", "Only surface offices", "Only blasting", "Sirdars and work in several districts of the mine"]', 3, 'Mining Engineering & Geology', 'Medium', 'He reports to the manager or assistant manager.', NOW(), NOW()),
(@mn1, 'A Mine Surveyor''s certificate is required to:', '["Fire explosives", "Prepare and maintain statutory mine plans", "Manage finances", "Drive trucks"]', 1, 'Mining Engineering & Geology', 'Medium', 'Mine plans must be kept up to date.', NOW(), NOW()),
(@mn1, 'Mine surveying differs from ordinary surveying because it:', '["Must connect surface and underground surveys accurately", "Uses only maps", "Ignores elevations", "Uses no instruments"]', 0, 'Mining Engineering & Geology', 'Medium', 'Underground conditions are difficult.', NOW(), NOW()),
(@mn1, 'Correlation of surface and underground surveys through a vertical shaft is done by:', '["Guesswork", "Chain only", "Shaft plumbing (two-wire method) or gyro-theodolite", "Compass only"]', 2, 'Mining Engineering & Geology', 'Medium', 'It transfers bearings underground.', NOW(), NOW()),
(@mn1, 'A gyro-theodolite determines:', '["Magnetic north only", "Elevation", "Distance", "True north without reference to surface stations"]', 3, 'Mining Engineering & Geology', 'Medium', 'It is useful in underground surveys.', NOW(), NOW()),
(@mn1, 'A miner''s dial is a type of:', '["Pressure gauge", "Gas detector", "Compass-based surveying instrument used underground", "Clock"]', 2, 'Mining Engineering & Geology', 'Medium', 'It has been largely replaced by theodolites.', NOW(), NOW()),
(@mn1, 'In mine surveying, levelling is used to determine:', '["Ore grade", "Air velocity", "Gradients of roadways and heights of workings", "Gas levels"]', 2, 'Mining Engineering & Geology', 'Medium', 'It aids drainage planning.', NOW(), NOW()),
(@mn1, 'A mine plan should show:', '["Only surface buildings", "Only roads", "Only the owner''s name", "Workings, boundaries, faults, water and ventilation arrangements"]', 3, 'Mining Engineering & Geology', 'Medium', 'Statutory plans have specified contents.', NOW(), NOW()),
(@mn1, 'Scale commonly used for detailed underground mine plans is:', '["1:250,000", "1:1,000,000", "1:50,000 only", "Large scale such as 1:1000 or 1:2500"]', 3, 'Mining Engineering & Geology', 'Medium', 'Detail is required for safety.', NOW(), NOW()),
(@mn1, 'Contours on a mine plan of a coal seam (floor contours) show:', '["Coal price", "Ventilation", "Elevation of the seam floor", "Surface roads"]', 2, 'Mining Engineering & Geology', 'Medium', 'They help plan drainage and haulage.', NOW(), NOW()),
(@mn1, 'A traverse in mine surveying is:', '["A haul road", "A blast pattern", "A series of connected survey lines with measured angles and distances", "A ventilation route"]', 2, 'Mining Engineering & Geology', 'Medium', 'Closed traverses allow error checks.', NOW(), NOW()),
(@mn1, 'Pneumoconiosis is a lung disease caused by:', '["Bacteria", "Viruses", "Smoking only", "Inhalation of mineral dust"]', 3, 'Mining Engineering & Geology', 'Medium', 'Coal workers'' pneumoconiosis is "black lung".', NOW(), NOW()),
(@mn1, 'Silicosis is caused by inhalation of:', '["Asbestos", "Coal dust only", "Pollen", "Crystalline silica dust"]', 3, 'Mining Engineering & Geology', 'Medium', 'It affects workers in quarrying and stone crushing.', NOW(), NOW()),
(@mn1, 'Asbestosis is caused by:', '["Coal dust", "Inhaling asbestos fibres", "Smoke", "Silica"]', 1, 'Mining Engineering & Geology', 'Medium', 'Asbestos also causes mesothelioma.', NOW(), NOW()),
(@mn1, 'Dust suppression in mines is achieved by:', '["Water sprays, ventilation and wet drilling", "Dry drilling", "Reducing ventilation", "Using open flames"]', 0, 'Mining Engineering & Geology', 'Medium', 'It protects workers'' lungs.', NOW(), NOW()),
(@mn1, 'Personal protective equipment for miners includes:', '["Nothing", "Helmets, cap lamps, safety boots and respirators", "Only uniforms", "Only sandals"]', 1, 'Mining Engineering & Geology', 'Medium', 'Self-rescuers are also carried.', NOW(), NOW()),
(@mn1, 'A medical examination of miners is required to:', '["Increase wages", "Detect occupational diseases and fitness for work", "Check identity only", "Reduce production"]', 1, 'Mining Engineering & Geology', 'Medium', 'Periodic examinations are mandated.', NOW(), NOW()),
(@mn1, 'Heat stress in deep mines is reduced by:', '["Closing fans", "Wearing heavy clothes", "Ventilation and air cooling", "Increasing work hours"]', 2, 'Mining Engineering & Geology', 'Medium', 'Rock temperature rises with depth.', NOW(), NOW()),
(@mn1, 'The geothermal gradient is about:', '["100 °C per km", "0 °C", "25–30 °C per kilometre of depth", "1 °C per km"]', 2, 'Mining Engineering & Geology', 'Medium', 'It affects deep mine temperatures.', NOW(), NOW()),
(@mn1, 'Noise-induced hearing loss in mines is prevented by:', '["Removing helmets", "Ear protection and noise control", "Louder machines", "Longer shifts"]', 1, 'Mining Engineering & Geology', 'Medium', 'Exposure limits apply.', NOW(), NOW()),
(@mn1, 'The 2011 Sanjdi coal mine disaster in Balochistan was caused by:', '["Flooding", "Collapse of a shaft only", "Earthquake", "A methane gas explosion"]', 3, 'Mining Engineering & Geology', 'Medium', 'Dozens of miners were killed.', NOW(), NOW()),
(@mn1, 'Most fatal accidents in Pakistan''s coal mines are due to:', '["Methane explosions and roof falls", "Floods only", "Traffic", "Snakes"]', 0, 'Mining Engineering & Geology', 'Medium', 'Safety enforcement is weak in many small mines.', NOW(), NOW()),
(@mn1, 'The International Labour Organization convention on safety and health in mines is:', '["C176 (1995)", "C182", "C100", "C29"]', 0, 'Mining Engineering & Geology', 'Medium', 'Pakistan has not ratified it as of recent years.', NOW(), NOW()),
(@mn1, 'Mining royalty is paid by mine operators to:', '["The government (province) for extracting minerals", "Workers", "Customers", "Banks"]', 0, 'Mining Engineering & Geology', 'Medium', 'Rates are set by provincial rules.', NOW(), NOW()),
(@mn1, 'After the 18th Amendment, mineral resources (except nuclear and oil and gas jointly) became mainly a:', '["Federal subject only", "Local government subject", "Provincial subject", "Military subject"]', 2, 'Mining Engineering & Geology', 'Medium', 'Provinces issue mining concessions.', NOW(), NOW()),
(@mn1, 'A prospecting licence allows a holder to:', '["Explore for minerals in a defined area", "Export only", "Mine and sell minerals", "Build factories"]', 0, 'Mining Engineering & Geology', 'Medium', 'A mining lease is needed for extraction.', NOW(), NOW()),
(@mn1, 'A mining lease grants:', '["Only exploration", "Ownership of land", "The right to extract minerals for a specified period", "Only transport"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is issued under provincial mineral rules.', NOW(), NOW()),
(@mn1, 'National Mineral Policy of Pakistan was revised in:', '["1947", "1980", "2013", "2023"]', 2, 'Mining Engineering & Geology', 'Medium', 'Provinces have their own mineral policies.', NOW(), NOW()),
(@mn1, 'Geological Survey of Pakistan was established in:', '["1970", "2005", "1990", "1947"]', 3, 'Mining Engineering & Geology', 'Medium', 'It is headquartered in Quetta.', NOW(), NOW()),
(@mn1, 'The Pakistan Museum of Natural History is located in:', '["Quetta", "Islamabad", "Karachi", "Lahore"]', 1, 'Mining Engineering & Geology', 'Medium', 'It has geological and fossil collections.', NOW(), NOW()),
(@mn1, 'Fossil fuels are formed from:', '["Volcanic rock", "Sea salt", "Remains of ancient organisms", "Meteorites"]', 2, 'Mining Engineering & Geology', 'Medium', 'Coal, oil and gas are fossil fuels.', NOW(), NOW()),
(@mn1, 'Index fossils help geologists to:', '["Date and correlate rock layers", "Find gold", "Find water", "Measure hardness"]', 0, 'Mining Engineering & Geology', 'Medium', 'They are short-lived, widespread species.', NOW(), NOW()),
(@mn1, 'The Indus Basin''s sedimentary rocks were mostly deposited in the:', '["Pacific Ocean", "Tethys Ocean and later river systems", "Arctic Ocean", "Deserts only"]', 1, 'Mining Engineering & Geology', 'Medium', 'The Tethys closed as India collided with Asia.', NOW(), NOW()),
(@mn1, 'The Himalayas formed due to the collision of:', '["African and Eurasian plates", "Pacific and Indian plates", "Arabian and African plates", "Indian and Eurasian plates"]', 3, 'Mining Engineering & Geology', 'Medium', 'Collision began about 50 million years ago.', NOW(), NOW()),
(@mn1, 'The Makran coast is an example of a:', '["Subduction zone (Arabian plate under Eurasian)", "Divergent boundary", "Transform fault only", "Hotspot"]', 0, 'Mining Engineering & Geology', 'Medium', 'It has mud volcanoes and earthquake risk.', NOW(), NOW()),
(@mn1, 'Mud volcanoes in Pakistan are found mainly along the:', '["Potwar", "Makran coast", "Kirthar ridge tops", "Thar desert"]', 1, 'Mining Engineering & Geology', 'Medium', 'Chandragup is a well-known mud volcano.', NOW(), NOW()),
(@mn1, 'Earthquakes are measured on the moment magnitude scale by using:', '["Seismographs", "Barometers", "Anemometers", "Thermometers"]', 0, 'Mining Engineering & Geology', 'Medium', 'Each whole number is about 32 times more energy.', NOW(), NOW()),
(@mn1, 'Weathering is:', '["Melting of rock", "Breakdown of rocks at or near the surface", "Formation of magma", "Deposition of sediments"]', 1, 'Mining Engineering & Geology', 'Medium', 'Physical and chemical weathering occur.', NOW(), NOW()),
(@mn1, 'Erosion differs from weathering because erosion:', '["Forms magma", "Is only chemical", "Involves transport of material", "Happens underground"]', 2, 'Mining Engineering & Geology', 'Medium', 'Water, wind and ice cause erosion.', NOW(), NOW()),
(@mn1, 'Laterite is a soil/rock rich in:', '["Iron and aluminium oxides", "Calcium carbonate", "Salt", "Coal"]', 0, 'Mining Engineering & Geology', 'Medium', 'It forms in hot, wet climates.', NOW(), NOW()),
(@mn1, 'Groundwater is stored in rock layers called:', '["Faults", "Aquitards only", "Aquicludes", "Aquifers"]', 3, 'Mining Engineering & Geology', 'Medium', 'Aquicludes do not transmit water.', NOW(), NOW()),
(@mn1, 'Rock Quality Designation (RQD) measures:', '["Rock hardness", "Percentage of core pieces longer than 10 cm in a drill run", "Water content", "Rock colour"]', 1, 'Mining Engineering & Geology', 'Medium', 'It indicates rock mass quality.', NOW(), NOW()),
(@mn1, 'The RMR (Rock Mass Rating) system was developed by:', '["Terzaghi", "Bieniawski", "Barton", "Hoek"]', 1, 'Mining Engineering & Geology', 'Medium', 'It is used for tunnel and mine support design.', NOW(), NOW()),
(@mn1, 'The Q-system for rock mass classification was developed by:', '["Barton and colleagues at NGI", "Bieniawski", "Terzaghi", "Coulomb"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is used for tunnelling support.', NOW(), NOW()),
(@mn1, 'Uniaxial compressive strength of rock is measured on:', '["Loose sand", "Cylindrical core samples in a testing machine", "Water samples", "Gas samples"]', 1, 'Mining Engineering & Geology', 'Medium', 'It is a key rock property.', NOW(), NOW()),
(@mn1, 'The point load test is used to estimate:', '["Water flow", "Rock strength in the field", "Mineral content", "Rock age"]', 1, 'Mining Engineering & Geology', 'Medium', 'It is quick and portable.', NOW(), NOW()),
(@mn1, 'Factor of safety for a mine slope is the ratio of:', '["Ore to waste", "Resisting forces to driving forces", "Height to width", "Driving to resisting forces"]', 1, 'Mining Engineering & Geology', 'Medium', 'Values above 1 indicate stability.', NOW(), NOW()),
(@mn1, 'Pillar strength in room and pillar mining depends on:', '["Ventilation only", "Pillar width-to-height ratio and rock strength", "Number of miners", "Colour of coal"]', 1, 'Mining Engineering & Geology', 'Medium', 'Undersized pillars can collapse.', NOW(), NOW()),
(@mn1, 'Extraction ratio in room and pillar mining is:', '["Ventilation ratio", "Ore grade", "Ratio of men to machines", "Proportion of coal removed from a panel"]', 3, 'Mining Engineering & Geology', 'Medium', 'Higher extraction reduces pillar support.', NOW(), NOW()),
(@mn1, 'Barrier pillars are left to:', '["Hide coal", "Store explosives", "Separate panels, protect roadways and prevent water inrush", "Increase production"]', 2, 'Mining Engineering & Geology', 'Medium', 'They are larger than ordinary pillars.', NOW(), NOW()),
(@mn1, 'Shaft pillar is:', '["A support beam", "A ventilation door", "A haulage road", "A block of coal left around a shaft to protect it"]', 3, 'Mining Engineering & Geology', 'Medium', 'It prevents shaft damage from subsidence.', NOW(), NOW()),
(@mn1, 'Mine development refers to:', '["Closing the mine", "Selling coal", "Driving roadways and openings to access the ore body", "Extracting pillars"]', 2, 'Mining Engineering & Geology', 'Medium', 'It precedes production.', NOW(), NOW()),
(@mn1, 'In coal mining, a "gallery" refers to:', '["A ventilation fan", "A roadway driven in the seam", "A waste pile", "A shaft"]', 1, 'Mining Engineering & Geology', 'Medium', 'Galleries form the room-and-pillar layout.', NOW(), NOW()),
(@mn1, 'Intake airway carries:', '["Fresh air into the mine", "Return air out", "Water", "Coal"]', 0, 'Mining Engineering & Geology', 'Medium', 'Return airways carry used air out.', NOW(), NOW()),
(@mn1, 'Return airway carries:', '["Contaminated air out of the mine", "Water only", "Men only", "Fresh air in"]', 0, 'Mining Engineering & Geology', 'Medium', 'It leads to the upcast shaft.', NOW(), NOW()),
(@mn1, 'Downcast shaft is the shaft through which:', '["Water is pumped", "Coal is hoisted only", "Fresh air enters the mine", "Air leaves the mine"]', 2, 'Mining Engineering & Geology', 'Medium', 'The upcast shaft exhausts air.', NOW(), NOW()),
(@mn1, 'Natural ventilation in mines is caused by:', '["Fans", "Compressors", "Differences in air density due to temperature", "Explosions"]', 2, 'Mining Engineering & Geology', 'Medium', 'It varies with season.', NOW(), NOW()),
(@mn1, 'Mine air should contain at least about:', '["50% oxygen", "10% oxygen", "19.5% oxygen", "5% oxygen"]', 2, 'Mining Engineering & Geology', 'Medium', 'Lower levels are dangerous.', NOW(), NOW()),
(@mn1, 'The threshold limit for carbon monoxide in mine air is very low because:', '["CO is heavier than air only", "CO is explosive only", "CO is highly toxic even at small concentrations", "CO is harmless"]', 2, 'Mining Engineering & Geology', 'Medium', 'It binds to haemoglobin.', NOW(), NOW()),
(@mn1, 'Carbon dioxide being heavier than air tends to collect:', '["Near the floor and in low-lying areas", "In fans", "Outside only", "Near the roof"]', 0, 'Mining Engineering & Geology', 'Medium', 'It can create blackdamp pockets.', NOW(), NOW()),
(@mn1, 'Hydrogen sulphide is dangerous because it:', '["Is harmless", "Is explosive only", "Smells pleasant", "Is toxic and paralyses the sense of smell at high concentrations"]', 3, 'Mining Engineering & Geology', 'Medium', 'It may occur in some mines and oil fields.', NOW(), NOW()),
(@mn1, 'Gas monitoring systems in modern mines provide:', '["Continuous real-time readings of methane, CO and oxygen", "Only temperature", "Only humidity", "Only daily reports"]', 0, 'Mining Engineering & Geology', 'Medium', 'Alarms trigger at set levels.', NOW(), NOW()),
(@mn1, 'Barometric pressure falls can increase:', '["Rock strength", "Mine oxygen", "Methane emission from goaf areas", "Production"]', 2, 'Mining Engineering & Geology', 'Medium', 'Gas flows out of old workings.', NOW(), NOW()),
(@mn1, 'Methane drainage in gassy mines involves:', '["Drilling boreholes to capture methane before or during mining", "Closing fans", "Adding methane", "Flooding the mine"]', 0, 'Mining Engineering & Geology', 'Medium', 'Captured gas can be used for power.', NOW(), NOW()),
(@mn1, 'Coal bed methane differs from mine methane drainage because CBM:', '["Comes from oil wells", "Is synthetic", "Is a waste gas only", "Is extracted from unmined coal seams as a gas resource"]', 3, 'Mining Engineering & Geology', 'Medium', 'Both target methane in coal.', NOW(), NOW()),
(@mn1, 'Underground coal gasification converts coal into gas:', '["In oil refineries", "In a surface factory only", "In situ, without mining", "In power stations"]', 2, 'Mining Engineering & Geology', 'Medium', 'It was piloted in Thar.', NOW(), NOW()),
(@mn1, 'Coal rank increases with:', '["Decreasing heat value", "Increasing ash", "Increasing moisture", "Increasing carbon content and decreasing moisture"]', 3, 'Mining Engineering & Geology', 'Medium', 'Lignite has the lowest rank of true coals.', NOW(), NOW()),
(@mn1, 'Coking coal is used to make:', '["Fertiliser", "Cement only", "Electricity only", "Coke for steel production"]', 3, 'Mining Engineering & Geology', 'Medium', 'Pakistan imports most of its coking coal.', NOW(), NOW()),
(@mn1, 'Fixed carbon in coal is the:', '["Moisture", "Volatile matter", "Solid combustible residue after volatile matter is driven off, excluding ash", "Ash"]', 2, 'Mining Engineering & Geology', 'Medium', 'It contributes to heating value.', NOW(), NOW()),
(@mn1, 'Volatile matter in coal affects:', '["Ease of ignition and flame characteristics", "Colour", "Density only", "Hardness"]', 0, 'Mining Engineering & Geology', 'Medium', 'Lignite has high volatile matter.', NOW(), NOW()),
(@mn1, 'Lignite is prone to spontaneous combustion because of its:', '["Low moisture", "High carbon", "High moisture and reactivity", "Low volatility"]', 2, 'Mining Engineering & Geology', 'Medium', 'Stockpiles must be managed carefully.', NOW(), NOW()),
(@mn1, 'The calorific value of Thar lignite is relatively low because of its:', '["High sulphur only", "High moisture content", "High carbon", "Low ash"]', 1, 'Mining Engineering & Geology', 'Medium', 'It is best used near the mine.', NOW(), NOW()),
(@mn1, 'Mining engineering registration in Pakistan is with the:', '["SECP", "Pakistan Engineering Council", "HEC only", "PMDC"]', 1, 'Mining Engineering & Geology', 'Medium', 'Engineers must be registered to practise.', NOW(), NOW()),
(@mn1, 'A Diploma of Associate Engineer (DAE) in Mining is awarded by:', '["NAB", "PEC", "Universities only", "Boards of Technical Education"]', 3, 'Mining Engineering & Geology', 'Medium', 'Sindh Board of Technical Education is one.', NOW(), NOW()),
(@mn1, 'The main tasks of a Survey & Drawing Officer in a mines inspectorate include:', '["Accounting", "Prosecuting cases only", "Checking mine plans and preparing survey drawings", "Prescribing medicine"]', 2, 'Mining Engineering & Geology', 'Medium', 'Accurate plans support inspections.', NOW(), NOW()),
(@mn1, 'The main role of a Prosecuting Inspector in a mines inspectorate is to:', '["Sell coal", "Prosecute violations of mining laws in court", "Operate machines", "Survey mines"]', 1, 'Mining Engineering & Geology', 'Medium', 'He prepares and files cases.', NOW(), NOW()),
(@mn1, 'A Medical Inspector of Mines mainly:', '["Prosecutes owners", "Surveys mine plans", "Fires explosives", "Examines miners'' health and occupational diseases"]', 3, 'Mining Engineering & Geology', 'Medium', 'Occupational health is a statutory concern.', NOW(), NOW()),
(@mn1, 'Junior Inspector of Coal Mines duties include:', '["Selling coal", "Inspecting mines for compliance with safety laws", "Collecting royalty only", "Running power plants"]', 1, 'Mining Engineering & Geology', 'Medium', 'Inspectors investigate accidents.', NOW(), NOW()),
(@mn1, 'An accident in a mine must be reported to the:', '["No one", "Inspector of Mines within the prescribed time", "Media only", "Local shopkeeper"]', 1, 'Mining Engineering & Geology', 'Medium', 'Serious accidents require immediate notice.', NOW(), NOW()),
(@mn1, 'Rescue stations in coal mining regions provide:', '["Trained rescue teams and equipment", "Banking services", "Coal sales", "Schools"]', 0, 'Mining Engineering & Geology', 'Medium', 'Rapid response saves lives.', NOW(), NOW()),
(@mn1, 'First aid training for miners is important because:', '["It is optional", "Mines are often far from hospitals", "It increases production", "It is only for managers"]', 1, 'Mining Engineering & Geology', 'Medium', 'Quick treatment saves lives.', NOW(), NOW()),
(@mn1, 'Fatigue and long working hours in mines increase:', '["Ventilation", "The risk of accidents", "Safety", "Productivity always"]', 1, 'Mining Engineering & Geology', 'Medium', 'Working hours are regulated by law.', NOW(), NOW()),
(@mn1, 'Child labour in mines is:', '["Not regulated", "Allowed for light work underground", "Encouraged", "Prohibited by law"]', 3, 'Mining Engineering & Geology', 'Medium', 'Pakistan law prohibits employing children in mines.', NOW(), NOW()),
(@mn1, 'Underground employment of women in mines in Pakistan is:', '["Encouraged", "Unregulated", "Required", "Prohibited"]', 3, 'Mining Engineering & Geology', 'Medium', 'The Mines Act restricts it.', NOW(), NOW()),
(@mn1, 'Mine closure planning should include:', '["Simply leaving the site", "Flooding all shafts without planning", "Selling equipment only", "Safety of openings, environmental rehabilitation and community impacts"]', 3, 'Mining Engineering & Geology', 'Medium', 'It should begin at the start of mining.', NOW(), NOW()),
(@mn1, 'Environmental impacts of coal mining include:', '["Cleaner air", "Land degradation, water pollution, dust and greenhouse gas emissions", "No impacts", "Only benefits"]', 1, 'Mining Engineering & Geology', 'Medium', 'EIA is required for mining projects.', NOW(), NOW()),
(@mn1, 'In open-pit mines, haul road design considers:', '["Driver''s age", "Coal price", "Gradient, width and drainage", "Colour of trucks"]', 2, 'Mining Engineering & Geology', 'Medium', 'Steep gradients increase accidents.', NOW(), NOW()),
(@mn1, 'Pit slope failures can be detected early by:', '["Ignoring cracks", "Adding water", "Removing benches", "Slope monitoring radar and survey prisms"]', 3, 'Mining Engineering & Geology', 'Medium', 'Movement trends give warning.', NOW(), NOW()),
(@mn1, 'Geotechnical engineering in mining deals with:', '["Ventilation only", "Explosives only", "Ore prices", "Stability of rock and soil in excavations"]', 3, 'Mining Engineering & Geology', 'Medium', 'It guides support and slope design.', NOW(), NOW()),
(@mn1, 'Hydrogeology in mining deals with:', '["Rock age only", "Gas flow", "Ore grade", "Groundwater flow and control in and around mines"]', 3, 'Mining Engineering & Geology', 'Medium', 'Dewatering design depends on it.', NOW(), NOW()),
(@mn1, 'The permeability of rock affects:', '["Water inflow into mines", "Colour", "Ore grade", "Hardness"]', 0, 'Mining Engineering & Geology', 'Medium', 'Highly permeable aquifers cause large inflows.', NOW(), NOW()),
(@mn1, 'Electric equipment in gassy coal mines must be:', '["Open-sparking", "Ordinary domestic type", "Flameproof (explosion-proof)", "Uninsulated"]', 2, 'Mining Engineering & Geology', 'Medium', 'This prevents ignition of methane.', NOW(), NOW()),
(@mn1, 'Trailing cables for underground machines must be:', '["Joined with tape only", "Left damaged", "Properly protected and inspected", "Laid in water"]', 2, 'Mining Engineering & Geology', 'Medium', 'Damaged cables can spark and electrocute.', NOW(), NOW()),
(@mn1, 'Conveyor belts underground must be:', '["Made of ordinary rubber", "Unguarded", "Unmonitored", "Fire-resistant and guarded"]', 3, 'Mining Engineering & Geology', 'Medium', 'Belt fires are a major hazard.', NOW(), NOW()),
(@mn1, 'Lockout/tagout before repairing mine machinery prevents:', '["Communication", "Production", "Accidental start-up", "Ventilation"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is a key safety practice.', NOW(), NOW()),
(@mn1, 'Mine communication systems include:', '["Smoke signals", "Only shouting", "Only flags", "Telephones, leaky feeder radios and tracking systems"]', 3, 'Mining Engineering & Geology', 'Medium', 'They help in emergencies.', NOW(), NOW()),
(@mn1, 'A refuge chamber in a mine provides:', '["Storage for coal", "An office", "A ventilation fan", "A safe place to survive until rescue"]', 3, 'Mining Engineering & Geology', 'Medium', 'It has air, water and communication.', NOW(), NOW()),
(@mn1, 'The term "gassy mine" refers to a mine where:', '["Methane is present in hazardous amounts", "There is no gas", "Only oxygen exists", "Only CO₂ exists"]', 0, 'Mining Engineering & Geology', 'Medium', 'Special precautions apply.', NOW(), NOW()),
(@mn1, 'Mine statistics such as fatality rate per million tonnes are used to:', '["Design shafts", "Measure and compare safety performance", "Set coal prices", "Count miners only"]', 1, 'Mining Engineering & Geology', 'Medium', 'They help target improvements.', NOW(), NOW()),
(@mn1, 'An open-pit mine removes 6 million m³ of overburden to recover 2 million tonnes of coal. The stripping ratio is:', '["0.33 m³ per tonne", "8 m³ per tonne", "12 m³ per tonne", "3 m³ per tonne"]', 3, 'Mining Engineering & Geology', 'Hard', '6,000,000 ÷ 2,000,000 = 3.', NOW(), NOW()),
(@mn1, 'Air velocity in a roadway is 2 m/s and the cross-section is 10 m². The air quantity is:', '["200 m³/s", "20 m³/s", "12 m³/s", "5 m³/s"]', 1, 'Mining Engineering & Geology', 'Hard', 'Q = V x A = 2 x 10.', NOW(), NOW()),
(@mn1, 'Specific gravity of a mineral is:', '["Its melting point", "Its density relative to water", "Its hardness", "Its colour"]', 1, 'Mining Engineering & Geology', 'Medium', 'Galena has high specific gravity (about 7.5).', NOW(), NOW()),
(@mn1, 'Lustre of a mineral describes:', '["Its density", "Its hardness", "How its surface reflects light", "Its streak"]', 2, 'Mining Engineering & Geology', 'Medium', 'Metallic and vitreous are types.', NOW(), NOW()),
(@mn1, 'Calcite reacts with dilute hydrochloric acid by:', '["Melting", "Turning blue", "Effervescing (fizzing)", "No reaction"]', 2, 'Mining Engineering & Geology', 'Medium', 'It releases CO₂.', NOW(), NOW()),
(@mn1, 'Quartz is chemically:', '["Silicon dioxide", "Calcium carbonate", "Sodium chloride", "Iron sulphide"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is common in sandstone and granite.', NOW(), NOW()),
(@mn1, 'Feldspar is the most abundant mineral group in the:', '["Atmosphere", "Earth''s crust", "Core", "Oceans"]', 1, 'Mining Engineering & Geology', 'Medium', 'It weathers to clay minerals.', NOW(), NOW()),
(@mn1, 'Kaolinite is a:', '["Clay mineral used in ceramics", "Metal ore", "Coal type", "Gemstone"]', 0, 'Mining Engineering & Geology', 'Medium', 'China clay is mostly kaolinite.', NOW(), NOW()),
(@mn1, 'Barite (barytes) is used mainly as:', '["Fuel", "Fertiliser", "Building stone only", "A weighting agent in drilling mud"]', 3, 'Mining Engineering & Geology', 'Medium', 'Pakistan produces barite in Balochistan and KP.', NOW(), NOW()),
(@mn1, 'Fluorite is used in:', '["Fertiliser only", "Fuel", "Glass only", "Steel making and chemicals"]', 3, 'Mining Engineering & Geology', 'Medium', 'It is calcium fluoride.', NOW(), NOW()),
(@mn1, 'Pakistan''s onyx and marble are mainly found in:', '["Punjab plains", "Balochistan and KP", "GB only", "Sindh only"]', 1, 'Mining Engineering & Geology', 'Medium', 'Chagai is known for onyx.', NOW(), NOW()),
(@mn1, 'Emeralds in Pakistan are mined in:', '["Thar", "Swat", "Khewra", "Lakhra"]', 1, 'Mining Engineering & Geology', 'Medium', 'Swat emeralds are internationally known.', NOW(), NOW()),
(@mn1, 'Rubies in Pakistan are found in:', '["Sukkur", "Thar", "Hunza", "Karachi"]', 2, 'Mining Engineering & Geology', 'Medium', 'The Hunza valley has ruby deposits.', NOW(), NOW()),
(@mn1, 'Placer gold in Pakistan is found along the:', '["Thar dunes", "Hub River only", "Arabian Sea", "Indus and Gilgit rivers"]', 3, 'Mining Engineering & Geology', 'Medium', 'Local communities pan for gold.', NOW(), NOW()),
(@mn1, 'A clinometer measures:', '["Air velocity", "Gas concentration", "Angle of slope or dip", "Distance"]', 2, 'Mining Engineering & Geology', 'Medium', 'It is used in geology and mining.', NOW(), NOW()),
(@mn1, 'A total station measures:', '["Water flow", "Angles and distances electronically", "Gas levels", "Rock strength"]', 1, 'Mining Engineering & Geology', 'Medium', 'It is widely used in mine surveying.', NOW(), NOW()),
(@mn1, 'GPS can be used in surface mine surveying but not underground because:', '["It is too expensive", "It measures only time", "Satellite signals do not penetrate rock", "It is illegal"]', 2, 'Mining Engineering & Geology', 'Medium', 'Underground surveys use other methods.', NOW(), NOW()),
(@mn1, 'Laser scanning in mines is used to:', '["Measure gas", "Fire shots", "Create 3D models of excavations", "Detect water"]', 2, 'Mining Engineering & Geology', 'Medium', 'It helps volume calculations.', NOW(), NOW()),
(@mn1, 'Drones are used in surface mining for:', '["Underground haulage", "Surveying stockpiles and pit progress", "Blasting", "Ventilation"]', 1, 'Mining Engineering & Geology', 'Medium', 'They provide quick aerial data.', NOW(), NOW()),
(@mn1, 'Stockpile volume is calculated to determine:', '["Rock strength", "Water level", "Quantity of material stored", "Gas content"]', 2, 'Mining Engineering & Geology', 'Medium', 'Volume x density gives tonnage.', NOW(), NOW()),
(@mn1, 'Tonnage of ore is calculated as:', '["Volume ÷ density", "Volume x bulk density", "Area x grade", "Price x volume"]', 1, 'Mining Engineering & Geology', 'Medium', 'Density depends on the material.', NOW(), NOW()),
(@mn1, 'Ore reserve estimation methods include:', '["Price forecasting", "Polygonal, cross-section and geostatistical (kriging) methods", "Ventilation surveys", "Guessing"]', 1, 'Mining Engineering & Geology', 'Medium', 'Kriging is a geostatistical technique.', NOW(), NOW()),
(@mn1, 'JORC and NI 43-101 are:', '["Safety laws", "International codes for reporting mineral resources and reserves", "Mining machines", "Explosive types"]', 1, 'Mining Engineering & Geology', 'Medium', 'They ensure transparent reporting.', NOW(), NOW()),
(@mn1, 'Mineral resources become reserves when:', '["They are mapped only", "Prices fall", "Mining is shown to be technically and economically feasible", "They are discovered"]', 2, 'Mining Engineering & Geology', 'Medium', 'Feasibility studies support reserves.', NOW(), NOW()),
(@mn1, 'A feasibility study for a mine evaluates:', '["Only price", "Only geology", "Only labour", "Technical, economic, environmental and social viability"]', 3, 'Mining Engineering & Geology', 'Medium', 'It supports investment decisions.', NOW(), NOW()),
(@mn1, 'Net Present Value in mine evaluation is positive when:', '["Ore grade is zero", "Costs exceed revenue", "The mine is closed", "Discounted cash inflows exceed outflows"]', 3, 'Mining Engineering & Geology', 'Medium', 'NPV guides investment.', NOW(), NOW()),
(@mn1, 'The life of a mine is estimated as:', '["Price ÷ cost", "Reserves ÷ annual production", "Depth ÷ width", "Production ÷ reserves"]', 1, 'Mining Engineering & Geology', 'Medium', 'Changes in price affect reserves.', NOW(), NOW()),
(@mn1, 'Sustainable mining practices aim to:', '["Avoid regulation", "Minimise environmental and social harm while extracting resources", "Maximise waste", "Ignore communities"]', 1, 'Mining Engineering & Geology', 'Medium', 'They include rehabilitation and community engagement.', NOW(), NOW()),
(@mn1, 'Social licence to operate refers to:', '["A driving licence", "Ongoing acceptance of a mine by local communities", "An export permit", "A government licence only"]', 1, 'Mining Engineering & Geology', 'Medium', 'It depends on trust and benefits.', NOW(), NOW()),
(@mn1, 'Artisanal and small-scale mining is common in Pakistan for:', '["Natural gas", "Uranium only", "Coal, gemstones and chromite", "Oil"]', 2, 'Mining Engineering & Geology', 'Medium', 'It often has poor safety standards.', NOW(), NOW()),
(@mn1, 'Contract mining (pattidari) systems in Balochistan coal mines often lead to:', '["Better safety", "Weak safety accountability", "Higher wages always", "No production"]', 1, 'Mining Engineering & Geology', 'Medium', 'Lease holders sublet to contractors.', NOW(), NOW()),
(@mn1, 'The Inspectorate of Coal Mines in Sindh works under the:', '["WAPDA", "Federal Ministry of Interior", "Sindh Police", "Energy Department, Government of Sindh"]', 3, 'Mining Engineering & Geology', 'Medium', 'It has offices in Karachi and Hyderabad.', NOW(), NOW()),
(@mn1, 'The Directorate General Coal Mines Development in Sindh works on:', '["Developing Sindh''s coal resources", "Electricity billing", "Forest protection", "School education"]', 0, 'Mining Engineering & Geology', 'Medium', 'It is part of the Energy Department.', NOW(), NOW()),
(@mn1, 'A mine has reserves of 90 million tonnes and produces 3 million tonnes a year. Its life is:', '["60 years", "30 years", "6 years", "270 years"]', 1, 'Mining Engineering & Geology', 'Easy', 'Reserves ÷ annual production.', NOW(), NOW()),
(@mn1, '2,000,000 tonnes of ore grading 0.3% copper contains:', '["600,000 tonnes of copper", "6,000 tonnes of copper", "60,000 tonnes of copper", "600 tonnes of copper"]', 1, 'Mining Engineering & Geology', 'Medium', '2,000,000 x 0.3%.', NOW(), NOW()),
(@mn1, 'On a mine plan at scale 1:500, a distance of 8 cm represents:', '["4 m", "40 m", "400 m", "4,000 m"]', 1, 'Mining Engineering & Geology', 'Easy', '8 cm x 500 = 4000 cm.', NOW(), NOW()),
(@mn1, 'A mineral block is 200 m long, 100 m wide and 3 m thick with density 2.5 t/m³. Its tonnage is about:', '["300,000 tonnes", "150,000 tonnes", "60,000 tonnes", "24,000 tonnes"]', 1, 'Mining Engineering & Geology', 'Hard', 'Volume 60,000 m³ x 2.5.', NOW(), NOW()),
(@mn1, 'To mine 3 million tonnes of coal, 15 million m³ of overburden is removed. The stripping ratio is:', '["45 m³/t", "5 m³/t", "12 m³/t", "0.2 m³/t"]', 1, 'Mining Engineering & Geology', 'Medium', 'Overburden ÷ ore.', NOW(), NOW()),
(@mn1, 'To mine 3 million tonnes of coal, 9 million m³ of overburden is removed. The stripping ratio is:', '["27 m³/t", "0.33 m³/t", "6 m³/t", "3 m³/t"]', 3, 'Mining Engineering & Geology', 'Medium', 'Overburden ÷ ore.', NOW(), NOW()),
(@mn1, 'A mineral block is 300 m long, 100 m wide and 2 m thick with density 2.5 t/m³. Its tonnage is about:', '["300,000 tonnes", "60,000 tonnes", "24,000 tonnes", "150,000 tonnes"]', 3, 'Mining Engineering & Geology', 'Hard', 'Volume 60,000 m³ x 2.5.', NOW(), NOW()),
(@mn1, 'A mine produces 50,000 tonnes at a royalty of Rs. 150 per tonne. The royalty payable is Rs.:', '["7,500,000", "750,000", "50,150", "15,000,000"]', 0, 'Mining Engineering & Geology', 'Easy', '50,000 x 150.', NOW(), NOW()),
(@mn1, 'A coal seam rises 1 m for every 10 m horizontally. Its dip angle is about:', '["11.4°", "10°", "84.3°", "5.7°"]', 3, 'Mining Engineering & Geology', 'Hard', 'Dip = tan⁻¹(rise ÷ run).', NOW(), NOW()),
(@mn1, 'Air flows at 3 m/s through an airway of area 15 m². The air quantity is:', '["45 m³/s", "5 m³/s", "90 m³/s", "18 m³/s"]', 0, 'Mining Engineering & Geology', 'Medium', 'Q = V x A.', NOW(), NOW()),
(@mn1, 'To mine 5 million tonnes of coal, 30 million m³ of overburden is removed. The stripping ratio is:', '["6 m³/t", "0.17 m³/t", "150 m³/t", "25 m³/t"]', 0, 'Mining Engineering & Geology', 'Medium', 'Overburden ÷ ore.', NOW(), NOW()),
(@mn1, 'A mine produces 20,000 tonnes at a royalty of Rs. 200 per tonne. The royalty payable is Rs.:', '["4,000,000", "8,000,000", "20,200", "400,000"]', 0, 'Mining Engineering & Geology', 'Easy', '20,000 x 200.', NOW(), NOW()),
(@mn1, '1,000,000 tonnes of ore grading 0.5% copper contains:', '["500,000 tonnes of copper", "500 tonnes of copper", "50,000 tonnes of copper", "5,000 tonnes of copper"]', 3, 'Mining Engineering & Geology', 'Medium', '1,000,000 x 0.5%.', NOW(), NOW()),
(@mn1, 'A mine produces 5,000 tonnes at a royalty of Rs. 300 per tonne. The royalty payable is Rs.:', '["3,000,000", "5,300", "150,000", "1,500,000"]', 3, 'Mining Engineering & Geology', 'Easy', '5,000 x 300.', NOW(), NOW()),
(@mn1, 'Square pillars 25 m wide are left on 35 m centres. The extraction ratio is about:', '["71.4%", "49%", "28.6%", "51%"]', 1, 'Mining Engineering & Geology', 'Hard', '1 - (pillar area ÷ total area).', NOW(), NOW()),
(@mn1, 'On a mine plan at scale 1:1,000, a distance of 12 cm represents:', '["12 m", "12,000 m", "1,200 m", "120 m"]', 3, 'Mining Engineering & Geology', 'Easy', '12 cm x 1000 = 12000 cm.', NOW(), NOW()),
(@mn1, 'To mine 4 million tonnes of coal, 24 million m³ of overburden is removed. The stripping ratio is:', '["96 m³/t", "0.17 m³/t", "20 m³/t", "6 m³/t"]', 3, 'Mining Engineering & Geology', 'Medium', 'Overburden ÷ ore.', NOW(), NOW()),
(@mn1, 'Air flows at 2.5 m/s through an airway of area 6 m². The air quantity is:', '["2.4 m³/s", "15 m³/s", "30 m³/s", "8.5 m³/s"]', 1, 'Mining Engineering & Geology', 'Medium', 'Q = V x A.', NOW(), NOW()),
(@mn1, 'To mine 2 million tonnes of coal, 10 million m³ of overburden is removed. The stripping ratio is:', '["0.2 m³/t", "8 m³/t", "5 m³/t", "20 m³/t"]', 2, 'Mining Engineering & Geology', 'Medium', 'Overburden ÷ ore.', NOW(), NOW()),
(@mn1, 'On a mine plan at scale 1:1,000, a distance of 5 cm represents:', '["50 m", "5,000 m", "500 m", "5 m"]', 0, 'Mining Engineering & Geology', 'Easy', '5 cm x 1000 = 5000 cm.', NOW(), NOW()),
(@mn1, 'A mineral block is 200 m long, 100 m wide and 2 m thick with density 2.5 t/m³. Its tonnage is about:', '["16,000 tonnes", "200,000 tonnes", "100,000 tonnes", "40,000 tonnes"]', 2, 'Mining Engineering & Geology', 'Hard', 'Volume 40,000 m³ x 2.5.', NOW(), NOW()),
(@mn1, 'A mineral block is 100 m long, 100 m wide and 1 m thick with density 2.7 t/m³. Its tonnage is about:', '["3,704 tonnes", "27,000 tonnes", "10,000 tonnes", "54,000 tonnes"]', 1, 'Mining Engineering & Geology', 'Hard', 'Volume 10,000 m³ x 2.7.', NOW(), NOW()),
(@mn1, '100,000 tonnes of ore grading 2% copper contains:', '["20,000 tonnes of copper", "200,000 tonnes of copper", "200 tonnes of copper", "2,000 tonnes of copper"]', 3, 'Mining Engineering & Geology', 'Medium', '100,000 x 2%.', NOW(), NOW()),
(@mn1, 'A coal seam rises 1 m for every 5 m horizontally. Its dip angle is about:', '["11.3°", "78.7°", "22.6°", "5°"]', 0, 'Mining Engineering & Geology', 'Hard', 'Dip = tan⁻¹(rise ÷ run).', NOW(), NOW()),
(@mn1, 'A mine produces 10,000 tonnes at a royalty of Rs. 100 per tonne. The royalty payable is Rs.:', '["10,100", "100,000", "2,000,000", "1,000,000"]', 3, 'Mining Engineering & Geology', 'Easy', '10,000 x 100.', NOW(), NOW()),
(@mn1, 'Return air of 15 m³/s contains 0.75% methane. The methane emission rate is:', '["11.25 m³/s", "20 m³/s", "0.11 m³/s", "1.12 m³/s"]', 2, 'Mining Engineering & Geology', 'Hard', '15 x 0.75%.', NOW(), NOW()),
(@mn1, 'Air flows at 4 m/s through an airway of area 10 m². The air quantity is:', '["80 m³/s", "14 m³/s", "2.5 m³/s", "40 m³/s"]', 3, 'Mining Engineering & Geology', 'Medium', 'Q = V x A.', NOW(), NOW()),
(@mn1, 'A mineral block is 200 m long, 80 m wide and 2 m thick with density 2.7 t/m³. Its tonnage is about:', '["11,852 tonnes", "86,400 tonnes", "172,800 tonnes", "32,000 tonnes"]', 1, 'Mining Engineering & Geology', 'Hard', 'Volume 32,000 m³ x 2.7.', NOW(), NOW()),
(@mn1, 'Air flows at 1.5 m/s through an airway of area 10 m². The air quantity is:', '["11.5 m³/s", "15 m³/s", "30 m³/s", "6.67 m³/s"]', 1, 'Mining Engineering & Geology', 'Medium', 'Q = V x A.', NOW(), NOW()),
(@mn1, 'Square pillars 30 m wide are left on 50 m centres. The extraction ratio is about:', '["40%", "64%", "60%", "36%"]', 1, 'Mining Engineering & Geology', 'Hard', '1 - (pillar area ÷ total area).', NOW(), NOW());
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT t.`job_posting_id`, t.`question`, t.`options`, t.`correct`, t.`subject`, t.`difficulty`, t.`explanation`, t.`created_at`, t.`updated_at` FROM `tmp_new_mcqs` t
WHERE t.`job_posting_id` IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = t.`job_posting_id` AND x.`question` = t.`question`);
DROP TEMPORARY TABLE `tmp_new_mcqs`;

-- Assistant Conservator: new MCQ set(s)
SET @wl1 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-conservator-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@wl1 IS NULL, 'NOT FOUND: Assistant Conservator', CONCAT('Assistant Conservator: job id ', @wl1)) AS status;
SET @has_new := (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @wl1 AND `subject` = 'Wildlife & Forestry');
SELECT IF(@has_new > 0, 'Wildlife & Forestry already present - existing questions will be skipped (safe to re-run)', 'Adding 300 Wildlife & Forestry MCQs') AS status;
DROP TEMPORARY TABLE IF EXISTS `tmp_new_mcqs`;
CREATE TEMPORARY TABLE `tmp_new_mcqs` LIKE `mcqs`;
INSERT INTO `tmp_new_mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`) VALUES
(@wl1, 'Wildlife management is the:', '["Zoo design only", "Hunting for sport only", "Science and practice of managing wild animal populations and their habitats", "Keeping pets"]', 2, 'Wildlife & Forestry', 'Medium', 'It balances conservation and human needs.', NOW(), NOW()),
(@wl1, 'Aldo Leopold is regarded as the father of:', '["Genetics", "Taxidermy", "Forestry in Pakistan", "Wildlife management"]', 3, 'Wildlife & Forestry', 'Medium', 'He wrote "Game Management" (1933) and "A Sand County Almanac".', NOW(), NOW()),
(@wl1, 'Habitat includes:', '["Only food", "Only shelter", "Only water", "Food, water, cover and space needed by a species"]', 3, 'Wildlife & Forestry', 'Medium', 'Habitat loss is the biggest threat to wildlife.', NOW(), NOW()),
(@wl1, 'Edge effect in wildlife ecology refers to:', '["Decline at forest edges always", "Increased diversity where two habitats meet", "Climate effects", "Animals avoiding edges entirely"]', 1, 'Wildlife & Forestry', 'Medium', 'Edges can also increase predation.', NOW(), NOW()),
(@wl1, 'A wildlife corridor is:', '["A zoo enclosure", "A strip of habitat connecting isolated habitat patches", "A hunting area", "A road"]', 1, 'Wildlife & Forestry', 'Medium', 'It allows animal movement and gene flow.', NOW(), NOW()),
(@wl1, 'Population density of wildlife is:', '["Number of individuals per unit area", "Death rate", "Birth rate", "Total population only"]', 0, 'Wildlife & Forestry', 'Medium', 'It is estimated through census methods.', NOW(), NOW()),
(@wl1, 'The line transect method is used to:', '["Estimate population density by counting animals along a line", "Trap animals", "Measure rainfall", "Measure tree height"]', 0, 'Wildlife & Forestry', 'Medium', 'Distance sampling corrects for missed animals.', NOW(), NOW()),
(@wl1, 'The quadrat method is commonly used to sample:', '["Flying birds", "Fish in rivers", "Plants and slow-moving organisms", "Large mammals only"]', 2, 'Wildlife & Forestry', 'Medium', 'Organisms are counted within square plots.', NOW(), NOW()),
(@wl1, 'The capture-recapture (Lincoln-Petersen) method estimates population size as:', '["Total caught ÷ 2", "Area x density", "(Number marked x number caught second time) ÷ number recaptured marked", "Number marked only"]', 2, 'Wildlife & Forestry', 'Medium', 'N = (M x C) ÷ R.', NOW(), NOW()),
(@wl1, 'Camera traps are used in wildlife studies to:', '["Photograph elusive animals automatically", "Feed animals", "Tag birds", "Catch animals"]', 0, 'Wildlife & Forestry', 'Medium', 'They are widely used for snow leopards and leopards.', NOW(), NOW()),
(@wl1, 'Pellet group counts are used to estimate:', '["Abundance of herbivores such as deer", "Fish numbers", "Plant cover", "Bird numbers"]', 0, 'Wildlife & Forestry', 'Medium', 'Dung is counted in sample plots.', NOW(), NOW()),
(@wl1, 'Radio telemetry and GPS collars are used to:', '["Kill animals", "Count plants", "Measure rainfall", "Track animal movements and home ranges"]', 3, 'Wildlife & Forestry', 'Medium', 'Data guide habitat management.', NOW(), NOW()),
(@wl1, 'Home range of an animal is:', '["Its nest only", "The area it normally uses for daily activities", "Its territory always", "Its migration route only"]', 1, 'Wildlife & Forestry', 'Medium', 'A territory is the defended part.', NOW(), NOW()),
(@wl1, 'Territory differs from home range because territory is:', '["Always larger", "Shared freely", "Only for migration", "Actively defended against others"]', 3, 'Wildlife & Forestry', 'Medium', 'Many birds defend breeding territories.', NOW(), NOW()),
(@wl1, 'Migration in birds is mainly driven by:', '["Predators only", "Seasonal changes in food and climate", "Human feeding", "Random wandering"]', 1, 'Wildlife & Forestry', 'Medium', 'Many birds winter in Sindh''s wetlands.', NOW(), NOW()),
(@wl1, 'The Indus Flyway (Green Route) carries migratory birds from:', '["America to Asia", "Africa to Europe", "Australia to Asia", "Siberia and Central Asia to Pakistan"]', 3, 'Wildlife & Forestry', 'Medium', 'It is also called Flyway Number 4.', NOW(), NOW()),
(@wl1, 'Carrying capacity of wildlife habitat depends on:', '["Food, water, cover and space", "Number of hunters only", "Weather only", "Colour of animals"]', 0, 'Wildlife & Forestry', 'Medium', 'Overpopulation degrades habitat.', NOW(), NOW()),
(@wl1, 'Poaching means:', '["Legal hunting", "Wildlife census", "Illegal hunting or capturing of wildlife", "Habitat restoration"]', 2, 'Wildlife & Forestry', 'Medium', 'It threatens many species in Pakistan.', NOW(), NOW()),
(@wl1, 'Trophy hunting programmes in Pakistan are mainly aimed at:', '["Commercial meat trade", "Generating revenue for community-based conservation", "Exterminating species", "Pet trade"]', 1, 'Wildlife & Forestry', 'Medium', 'Markhor and ibex hunts fund local communities.', NOW(), NOW()),
(@wl1, 'Community-based conservation involves:', '["Only government guards", "Only foreign NGOs", "Local people managing and benefiting from wildlife", "Excluding locals completely"]', 2, 'Wildlife & Forestry', 'Medium', 'It has succeeded with markhor in Pakistan.', NOW(), NOW()),
(@wl1, 'In Pakistan, a National Park is an area where:', '["Hunting is allowed", "Mining is allowed", "Farming is encouraged", "Hunting is prohibited and nature is protected for public enjoyment and research"]', 3, 'Wildlife & Forestry', 'Medium', 'National parks have the highest protection.', NOW(), NOW()),
(@wl1, 'In Pakistan, a Wildlife Sanctuary is an area where:', '["Wildlife is given undisturbed protection; hunting is prohibited", "Tourism is banned always", "Industrial use is allowed", "Trophy hunting is encouraged"]', 0, 'Wildlife & Forestry', 'Medium', 'Access may be restricted.', NOW(), NOW()),
(@wl1, 'In Pakistan, a Game Reserve is an area where:', '["Only research is allowed", "Only farming is allowed", "Hunting may be allowed under permit", "Hunting is totally banned"]', 2, 'Wildlife & Forestry', 'Medium', 'Hunting is regulated.', NOW(), NOW()),
(@wl1, 'IUCN Protected Area Category II corresponds to:', '["National Parks", "Natural Monuments", "Protected Landscapes", "Strict Nature Reserves"]', 0, 'Wildlife & Forestry', 'Medium', 'Category Ia is Strict Nature Reserve.', NOW(), NOW()),
(@wl1, 'A biosphere reserve has three zones:', '["North, south and east zones", "Only a core", "Core, buffer and transition zones", "Hunting, farming and urban zones"]', 2, 'Wildlife & Forestry', 'Medium', 'It is designated under UNESCO''s MAB programme.', NOW(), NOW()),
(@wl1, 'UNESCO''s Man and the Biosphere (MAB) programme designates:', '["World Heritage cities", "Biosphere reserves", "National parks", "Ramsar sites"]', 1, 'Wildlife & Forestry', 'Medium', 'Lal Suhanra is a biosphere reserve in Pakistan.', NOW(), NOW()),
(@wl1, 'Kirthar National Park in Sindh is home to:', '["Markhor", "Snow leopard", "Brown bear", "Sindh ibex, urial and chinkara"]', 3, 'Wildlife & Forestry', 'Medium', 'It is one of Pakistan''s largest national parks.', NOW(), NOW()),
(@wl1, 'The urial is a:', '["Antelope", "Deer", "Wild goat", "Wild sheep"]', 3, 'Wildlife & Forestry', 'Medium', 'Ladakh and Punjab urial are subspecies.', NOW(), NOW()),
(@wl1, 'The chinkara is a:', '["Wild goat", "Wild sheep", "Deer", "Gazelle (antelope) of arid areas"]', 3, 'Wildlife & Forestry', 'Medium', 'It is found in Thar and Kirthar.', NOW(), NOW()),
(@wl1, 'The blackbuck in Pakistan is:', '["Common everywhere", "Extinct in the wild but reintroduced in captive-bred populations", "A bird", "A wild goat"]', 1, 'Wildlife & Forestry', 'Medium', 'Lal Suhanra has a blackbuck breeding programme.', NOW(), NOW()),
(@wl1, 'The hog deer in Pakistan inhabits:', '["Deserts", "Mangroves only", "Riverine grasslands and the Indus floodplain", "High mountains"]', 2, 'Wildlife & Forestry', 'Medium', 'It is endangered locally.', NOW(), NOW()),
(@wl1, 'The Asiatic cheetah in Pakistan is:', '["Found in mangroves", "Common in Thar", "Common in Kirthar", "Extinct"]', 3, 'Wildlife & Forestry', 'Medium', 'It now survives only in Iran.', NOW(), NOW()),
(@wl1, 'The Indian pangolin is threatened mainly by:', '["Overfeeding", "Fishing", "Illegal trade for scales and meat", "Climate cooling"]', 2, 'Wildlife & Forestry', 'Medium', 'It is protected and listed on CITES Appendix I.', NOW(), NOW()),
(@wl1, 'The striped hyena is a:', '["Herbivore", "Bird", "Cat species", "Scavenger found in arid areas of Pakistan"]', 3, 'Wildlife & Forestry', 'Medium', 'It is often persecuted.', NOW(), NOW()),
(@wl1, 'The caracal is a:', '["Deer", "Wild dog", "Medium-sized wild cat of arid regions", "Bird of prey"]', 2, 'Wildlife & Forestry', 'Medium', 'It has long black ear tufts.', NOW(), NOW()),
(@wl1, 'The fishing cat in Pakistan is found in:', '["High mountains", "Deserts", "Wetlands of Sindh", "Cities"]', 2, 'Wildlife & Forestry', 'Medium', 'It is a rare wetland cat.', NOW(), NOW()),
(@wl1, 'The smooth-coated otter in Pakistan is found in:', '["Mountain peaks", "Thar desert", "Sindh''s rivers, lakes and canals", "Glaciers"]', 2, 'Wildlife & Forestry', 'Medium', 'It is threatened by fishing conflict and pollution.', NOW(), NOW()),
(@wl1, 'The honey badger (ratel) is known for:', '["Flying", "Its toughness and digging ability", "Living in trees only", "Swimming in the sea"]', 1, 'Wildlife & Forestry', 'Medium', 'It occurs in Pakistan''s plains.', NOW(), NOW()),
(@wl1, 'The grey wolf in Pakistan occurs mainly in:', '["Mangroves", "Indus delta", "Karachi", "Balochistan and northern mountains"]', 3, 'Wildlife & Forestry', 'Medium', 'It is persecuted for livestock predation.', NOW(), NOW()),
(@wl1, 'The common leopard in Pakistan is found in:', '["Mangroves only", "Hill forests including the Margalla Hills and Kirthar range", "Cities only", "Only deserts"]', 1, 'Wildlife & Forestry', 'Medium', 'Human–leopard conflict occurs.', NOW(), NOW()),
(@wl1, 'The Indus river dolphin (bhulan) is:', '["Extinct", "Endemic to the Indus River system", "A marine dolphin", "Common in the Arabian Sea"]', 1, 'Wildlife & Forestry', 'Medium', 'Its population has increased to about 2,000.', NOW(), NOW()),
(@wl1, 'The main threats to the Indus river dolphin are:', '["Cold weather", "Hunting by tigers", "Barrages, low water flows, pollution and fishing nets", "Lack of sunlight"]', 2, 'Wildlife & Forestry', 'Medium', 'Dolphins sometimes get trapped in canals.', NOW(), NOW()),
(@wl1, 'The Indus Dolphin Reserve was established between:', '["Guddu and Sukkur barrages", "Karachi and Thatta", "Tarbela and Mangla", "Chashma and Taunsa only"]', 0, 'Wildlife & Forestry', 'Medium', 'It was declared in 1974.', NOW(), NOW()),
(@wl1, 'The marsh crocodile (mugger) is found in Pakistan mainly in:', '["Sindh and Balochistan wetlands", "Swat", "Gilgit", "Murree"]', 0, 'Wildlife & Forestry', 'Medium', 'It is protected by law.', NOW(), NOW()),
(@wl1, 'The gharial in Pakistan is:', '["Common at Haleji", "Common in the Indus", "Believed extinct", "Found in mangroves only"]', 2, 'Wildlife & Forestry', 'Medium', 'It was historically present in the Indus.', NOW(), NOW()),
(@wl1, 'Marine turtles nesting on Pakistan''s coast include:', '["Hawksbill only", "Leatherback only", "Loggerhead only", "Green turtle and olive ridley"]', 3, 'Wildlife & Forestry', 'Medium', 'Sandspit and Hawke''s Bay are nesting sites.', NOW(), NOW()),
(@wl1, 'Hatchling turtles find the sea mainly by:', '["Moving towards the brightest horizon", "Smell", "Sound", "Following parents"]', 0, 'Wildlife & Forestry', 'Medium', 'Artificial lights can disorient them.', NOW(), NOW()),
(@wl1, 'The whale shark, the largest fish, is sometimes found off:', '["Pakistan''s coast", "Gilgit rivers", "Mangla Dam", "Thar lakes"]', 0, 'Wildlife & Forestry', 'Medium', 'It is a filter feeder.', NOW(), NOW()),
(@wl1, 'The Arabian Sea humpback whale is:', '["A freshwater dolphin", "Common everywhere", "A genetically distinct, endangered non-migratory population", "A shark"]', 2, 'Wildlife & Forestry', 'Medium', 'It lives in the Arabian Sea year-round.', NOW(), NOW()),
(@wl1, 'Bycatch in fisheries refers to:', '["Target fish", "Fish processing", "Fish farming", "Unintended capture of non-target species"]', 3, 'Wildlife & Forestry', 'Medium', 'Turtles and dolphins are often bycaught.', NOW(), NOW()),
(@wl1, 'Gill nets are a major threat to:', '["Trees", "Desert mammals", "Insects", "Dolphins, turtles and sharks"]', 3, 'Wildlife & Forestry', 'Medium', 'WWF-Pakistan trains fishermen to release bycatch.', NOW(), NOW()),
(@wl1, 'The houbara bustard winters in Pakistan mainly in:', '["Cities", "Mangroves", "Deserts of Balochistan, Sindh and Punjab", "Mountains"]', 2, 'Wildlife & Forestry', 'Medium', 'It migrates from Central Asia.', NOW(), NOW()),
(@wl1, 'Falconry has traditionally threatened the:', '["Markhor", "Crocodile", "Indus dolphin", "Houbara bustard"]', 3, 'Wildlife & Forestry', 'Medium', 'Hunting permits are controversial.', NOW(), NOW()),
(@wl1, 'The saker falcon is threatened by:', '["Overfishing", "Mangrove loss", "Glacier melt", "Illegal capture for falconry trade"]', 3, 'Wildlife & Forestry', 'Medium', 'It is listed as Endangered.', NOW(), NOW()),
(@wl1, 'Flamingos in Pakistan are commonly seen at:', '["Coastal wetlands and lakes of Sindh", "Glaciers", "Mountain forests", "Deserts only"]', 0, 'Wildlife & Forestry', 'Medium', 'They feed in shallow saline waters.', NOW(), NOW()),
(@wl1, 'The Siberian crane historically wintered in:', '["Australia", "Antarctica", "South Asia including Pakistan''s wetlands", "Africa only"]', 2, 'Wildlife & Forestry', 'Medium', 'It is critically endangered.', NOW(), NOW()),
(@wl1, 'The Indian peafowl in Pakistan is found mainly in:', '["Murree", "Tharparkar and adjoining areas", "Swat", "Gilgit"]', 1, 'Wildlife & Forestry', 'Medium', 'Disease outbreaks have killed many.', NOW(), NOW()),
(@wl1, 'The black partridge is the:', '["Provincial bird of GB", "National bird of Pakistan", "Provincial bird of Sindh", "Provincial bird of KP"]', 2, 'Wildlife & Forestry', 'Medium', 'The chukar is the national bird.', NOW(), NOW()),
(@wl1, 'The national animal of Pakistan, the markhor, has a population that has recovered mainly due to:', '["Zoo releases", "Feeding stations", "Captive breeding only", "Community-based trophy hunting programmes"]', 3, 'Wildlife & Forestry', 'Medium', 'It was downlisted to Near Threatened in 2015.', NOW(), NOW()),
(@wl1, 'CITES Appendix I lists species that are:', '["Threatened with extinction; commercial trade is generally prohibited", "Freely tradable", "Only plants", "Not threatened"]', 0, 'Wildlife & Forestry', 'Medium', 'Appendix II allows controlled trade.', NOW(), NOW()),
(@wl1, 'CITES Appendix II includes species:', '["Banned completely", "Already extinct", "Not necessarily threatened now but trade must be controlled", "Only domestic animals"]', 2, 'Wildlife & Forestry', 'Medium', 'Permits are required for trade.', NOW(), NOW()),
(@wl1, 'CITES Appendix III includes species:', '["Not regulated", "Extinct", "Banned globally", "Protected in at least one country that asked for help controlling trade"]', 3, 'Wildlife & Forestry', 'Medium', 'Listing is by individual countries.', NOW(), NOW()),
(@wl1, 'Pakistan became a party to CITES in:', '["1976", "1973", "2001", "1990"]', 0, 'Wildlife & Forestry', 'Medium', 'CITES entered into force in 1975.', NOW(), NOW()),
(@wl1, 'The IUCN Red List category "Critically Endangered" indicates:', '["Not evaluated", "Extinct", "Low risk", "Extremely high risk of extinction in the wild"]', 3, 'Wildlife & Forestry', 'Medium', 'Categories include CR, EN and VU.', NOW(), NOW()),
(@wl1, '"Extinct in the Wild" means a species:', '["Is common", "Is unassessed", "Survives only in captivity or outside its natural range", "Is extinct everywhere"]', 2, 'Wildlife & Forestry', 'Medium', 'The scimitar oryx was once so listed.', NOW(), NOW()),
(@wl1, '"Least Concern" in the IUCN Red List means a species is:', '["Widespread and abundant", "Data deficient", "Critically endangered", "Extinct"]', 0, 'Wildlife & Forestry', 'Medium', 'Most common species fall here.', NOW(), NOW()),
(@wl1, '"Data Deficient" means:', '["There is not enough information to assess the species", "The species is endangered", "The species is safe", "The species is extinct"]', 0, 'Wildlife & Forestry', 'Medium', 'More research is needed.', NOW(), NOW()),
(@wl1, 'The Convention on Migratory Species (CMS) is also called the:', '["Bonn Convention", "Basel Convention", "Ramsar Convention", "Rio Convention"]', 0, 'Wildlife & Forestry', 'Medium', 'It protects migratory animals across borders.', NOW(), NOW()),
(@wl1, 'Sindh''s wildlife law currently in force is the:', '["Sindh Wildlife Protection, Preservation, Conservation and Management Act 2020", "Sindh Wildlife Ordinance 1972 only", "Forest Act 1927 only", "Mines Act 1923"]', 0, 'Wildlife & Forestry', 'Medium', 'It strengthened penalties and protected areas.', NOW(), NOW()),
(@wl1, 'Under wildlife laws in Pakistan, protected species:', '["May not be hunted, captured or traded without permission", "Can be kept as pets freely", "Can be hunted freely", "Can be sold in markets"]', 0, 'Wildlife & Forestry', 'Medium', 'Penalties include fines and imprisonment.', NOW(), NOW()),
(@wl1, 'A wildlife officer''s power to seize illegally held wildlife comes from:', '["The Companies Act", "Traffic laws", "The Contract Act", "Provincial wildlife laws"]', 3, 'Wildlife & Forestry', 'Medium', 'Officers can arrest and confiscate.', NOW(), NOW()),
(@wl1, 'The Forest Act in force in Pakistan dates from:', '["1947", "1927", "2010", "1973"]', 1, 'Wildlife & Forestry', 'Medium', 'Provinces have amended it.', NOW(), NOW()),
(@wl1, 'Under the Forest Act 1927, the most strictly protected category of forest is:', '["Village forest", "Reserved forest", "Protected forest", "Private forest"]', 1, 'Wildlife & Forestry', 'Medium', 'Most rights are extinguished in reserved forests.', NOW(), NOW()),
(@wl1, 'Pakistan Forest Institute is located in:', '["Karachi", "Peshawar", "Quetta", "Lahore"]', 1, 'Wildlife & Forestry', 'Medium', 'It trains forest officers.', NOW(), NOW()),
(@wl1, 'Silviculture is concerned with:', '["Fishing", "Wildlife hunting", "Establishment, growth and tending of forests", "Mining"]', 2, 'Wildlife & Forestry', 'Medium', 'It includes regeneration methods.', NOW(), NOW()),
(@wl1, 'Coppicing is:', '["Cutting trees near the ground so they regrow from the stump", "Grafting", "Removing roots", "Planting seeds"]', 0, 'Wildlife & Forestry', 'Medium', 'It is used for fuelwood species.', NOW(), NOW()),
(@wl1, 'Pollarding is:', '["Cutting trees at a height to encourage new shoots", "Uprooting", "Cutting at the ground", "Burning"]', 0, 'Wildlife & Forestry', 'Medium', 'It keeps regrowth out of reach of livestock.', NOW(), NOW()),
(@wl1, 'Rotation in forestry is:', '["Planned number of years between establishment and final harvest", "Fire cycle", "Seasonal migration", "Crop rotation"]', 0, 'Wildlife & Forestry', 'Medium', 'It depends on species and objectives.', NOW(), NOW()),
(@wl1, 'Natural regeneration of forests occurs through:', '["Grafting", "Tissue culture only", "Seeds and sprouts from existing trees", "Planting only"]', 2, 'Wildlife & Forestry', 'Medium', 'It is cheaper than planting.', NOW(), NOW()),
(@wl1, 'Riverine (bela) forests in Sindh depend on:', '["Rainfall only", "Annual inundation by Indus floods", "Irrigation canals only", "Snow melt directly"]', 1, 'Wildlife & Forestry', 'Medium', 'Reduced flooding has degraded them.', NOW(), NOW()),
(@wl1, 'Babul (Acacia nilotica) is valued in Sindh for:', '["Timber, fuelwood, fodder and gum", "Rubber", "Cork", "Fruit only"]', 0, 'Wildlife & Forestry', 'Medium', 'It dominates riverine forests.', NOW(), NOW()),
(@wl1, 'Kandi (Prosopis cineraria) is an important tree of:', '["Mangroves", "Mountains", "Desert areas such as Thar", "Swamps"]', 2, 'Wildlife & Forestry', 'Medium', 'It provides fodder and shade.', NOW(), NOW()),
(@wl1, 'Prosopis juliflora (mesquite) in Sindh is:', '["An invasive species spreading widely", "A conifer", "A native endangered tree", "A mangrove"]', 0, 'Wildlife & Forestry', 'Medium', 'It suppresses native vegetation.', NOW(), NOW()),
(@wl1, 'Mangrove forests in Sindh grow in:', '["Thar desert", "Intertidal zones of the Indus delta", "Sukkur city", "Kirthar hills"]', 1, 'Wildlife & Forestry', 'Medium', 'They tolerate salt water.', NOW(), NOW()),
(@wl1, 'Mangrove pneumatophores are:', '["Flowers", "Leaves", "Aerial roots that help in gas exchange", "Seeds"]', 2, 'Wildlife & Forestry', 'Medium', 'They stick up from the mud.', NOW(), NOW()),
(@wl1, 'Vivipary in some mangroves means:', '["Trees produce no seeds", "Seeds never germinate", "Leaves become roots", "Seeds germinate while still attached to the parent tree"]', 3, 'Wildlife & Forestry', 'Medium', 'Rhizophora shows vivipary.', NOW(), NOW()),
(@wl1, 'Camel grazing and cutting for fodder threaten:', '["Glaciers", "Coral reefs", "Mangroves in the Indus delta", "Deserts"]', 2, 'Wildlife & Forestry', 'Medium', 'Local livelihoods depend on mangroves.', NOW(), NOW()),
(@wl1, 'Linear plantations in Pakistan are planted along:', '["Seashores only", "Roads, canals and railway lines", "Mountain peaks", "Deserts only"]', 1, 'Wildlife & Forestry', 'Medium', 'They are important in treeless plains.', NOW(), NOW()),
(@wl1, 'Irrigated plantations such as Changa Manga were established to supply:', '["Fruit", "Rubber", "Fuelwood and timber", "Paper only"]', 2, 'Wildlife & Forestry', 'Medium', 'Changa Manga is in Punjab.', NOW(), NOW()),
(@wl1, 'Social forestry encourages:', '["Tree planting by communities and farmers", "Only parks", "Only government forests", "Only logging"]', 0, 'Wildlife & Forestry', 'Medium', 'It meets local wood needs.', NOW(), NOW()),
(@wl1, 'Forest fires can be controlled by:', '["Ignoring them", "Planting grass only", "Fire lines, early detection and quick response", "Adding dry fuel"]', 2, 'Wildlife & Forestry', 'Medium', 'Fire lines are cleared strips.', NOW(), NOW()),
(@wl1, 'A forest management (working) plan specifies:', '["Objectives and prescriptions for managing a forest over a period", "Only tourism", "Only staff salaries", "Only boundaries"]', 0, 'Wildlife & Forestry', 'Medium', 'It usually covers 10 years.', NOW(), NOW()),
(@wl1, 'An Assistant Conservator of Forests is:', '["A museum guard", "A forest officer, usually in charge of a forest sub-division", "A taxidermist", "A wildlife hunter"]', 1, 'Wildlife & Forestry', 'Medium', 'Conservators supervise forest circles.', NOW(), NOW()),
(@wl1, 'In wildlife departments, an Assistant Conservator of Wildlife typically:', '["Works in zoos only", "Manages protected areas and enforces wildlife laws in a range", "Sells permits only", "Runs museums only"]', 1, 'Wildlife & Forestry', 'Medium', 'He supervises wildlife staff.', NOW(), NOW()),
(@wl1, 'A Wildlife Ranger is responsible for:', '["Patrolling and protecting wildlife in a specified area", "Accounting", "Teaching", "Surgery"]', 0, 'Wildlife & Forestry', 'Medium', 'Rangers apprehend poachers.', NOW(), NOW()),
(@wl1, 'Zoology is the study of:', '["Plants", "Animals", "Weather", "Rocks"]', 1, 'Wildlife & Forestry', 'Medium', 'It includes taxonomy, physiology and ecology.', NOW(), NOW()),
(@wl1, 'Taxonomy is the science of:', '["Animal behaviour only", "Evolution only", "Cell biology", "Naming, describing and classifying organisms"]', 3, 'Wildlife & Forestry', 'Medium', 'Linnaeus is the father of taxonomy.', NOW(), NOW()),
(@wl1, 'Binomial nomenclature was developed by:', '["Gregor Mendel", "Carl Linnaeus", "Aristotle", "Charles Darwin"]', 1, 'Wildlife & Forestry', 'Medium', 'Each species has a genus and species name.', NOW(), NOW()),
(@wl1, 'The correct hierarchy of classification is:', '["Species, genus, family, kingdom, order", "Kingdom, class, phylum, family, order", "Phylum, kingdom, genus, class", "Kingdom, phylum, class, order, family, genus, species"]', 3, 'Wildlife & Forestry', 'Medium', '"King Philip Came Over For Good Soup".', NOW(), NOW()),
(@wl1, 'The scientific name of the Indus river dolphin is:', '["Platanista gangetica only", "Platanista minor", "Orcinus orca", "Delphinus delphis"]', 1, 'Wildlife & Forestry', 'Medium', 'It was earlier treated as a subspecies of the Ganges dolphin.', NOW(), NOW()),
(@wl1, 'The scientific name of the markhor is:', '["Gazella bennettii", "Capra ibex", "Capra falconeri", "Ovis vignei"]', 2, 'Wildlife & Forestry', 'Medium', 'Ovis vignei is the urial.', NOW(), NOW()),
(@wl1, 'The chinkara''s scientific name is:', '["Antilope cervicapra", "Gazella bennettii", "Capra falconeri", "Axis porcinus"]', 1, 'Wildlife & Forestry', 'Medium', 'Antilope cervicapra is the blackbuck.', NOW(), NOW()),
(@wl1, 'The marsh crocodile''s scientific name is:', '["Gavialis gangeticus", "Crocodylus palustris", "Alligator mississippiensis", "Crocodylus niloticus"]', 1, 'Wildlife & Forestry', 'Medium', 'Gavialis is the gharial.', NOW(), NOW()),
(@wl1, 'Reptiles are characterised by:', '["Moist skin and gills", "Scaly skin and being cold-blooded", "Hair", "Feathers"]', 1, 'Wildlife & Forestry', 'Medium', 'Snakes, lizards and crocodiles are reptiles.', NOW(), NOW()),
(@wl1, 'Amphibians are characterised by:', '["Dry scales", "Moist skin and a life cycle in water and on land", "Feathers", "Hair"]', 1, 'Wildlife & Forestry', 'Medium', 'Frogs and toads are amphibians.', NOW(), NOW()),
(@wl1, 'The Indus river dolphin uses which sense mainly to navigate?', '["Taste", "Smell", "Sight", "Echolocation"]', 3, 'Wildlife & Forestry', 'Medium', 'It is functionally blind.', NOW(), NOW()),
(@wl1, 'Nocturnal animals are active:', '["During the day", "At dawn only", "At night", "Only in winter"]', 2, 'Wildlife & Forestry', 'Medium', 'Many desert mammals are nocturnal.', NOW(), NOW()),
(@wl1, 'Hibernation is:', '["Summer activity", "A state of dormancy in winter", "Breeding", "Migration"]', 1, 'Wildlife & Forestry', 'Medium', 'Brown bears in northern Pakistan hibernate.', NOW(), NOW()),
(@wl1, 'Aestivation is:', '["Migration", "Dormancy during hot, dry periods", "Moulting", "Winter sleep"]', 1, 'Wildlife & Forestry', 'Medium', 'Some desert animals aestivate.', NOW(), NOW()),
(@wl1, 'Herbivores eat:', '["Only insects", "Plants", "Animals", "Both plants and animals"]', 1, 'Wildlife & Forestry', 'Medium', 'Ibex and deer are herbivores.', NOW(), NOW()),
(@wl1, 'Carnivores eat:', '["Seeds only", "Other animals", "Nectar", "Plants only"]', 1, 'Wildlife & Forestry', 'Medium', 'Leopards and wolves are carnivores.', NOW(), NOW()),
(@wl1, 'Omnivores eat:', '["Only meat", "Only insects", "Only plants", "Both plants and animals"]', 3, 'Wildlife & Forestry', 'Medium', 'Bears and wild boar are omnivores.', NOW(), NOW()),
(@wl1, 'Insectivores eat mainly:', '["Fruit", "Grass", "Fish", "Insects"]', 3, 'Wildlife & Forestry', 'Medium', 'Hedgehogs and many bats are insectivores.', NOW(), NOW()),
(@wl1, 'Bats play an important ecological role in:', '["Soil erosion", "Pollination, seed dispersal and insect control", "Coral growth", "Water purification only"]', 1, 'Wildlife & Forestry', 'Medium', 'Fruit bats pollinate many plants.', NOW(), NOW()),
(@wl1, 'Vultures in South Asia declined sharply due to:', '["Diclofenac poisoning from livestock carcasses", "Overhunting only", "Lack of trees only", "Cold weather"]', 0, 'Wildlife & Forestry', 'Medium', 'Diclofenac for veterinary use was banned in Pakistan in 2006.', NOW(), NOW()),
(@wl1, 'Vultures are important because they:', '["Spread disease", "Pollinate flowers", "Eat crops", "Clean up carcasses and reduce disease spread"]', 3, 'Wildlife & Forestry', 'Medium', 'Their loss increased feral dog populations.', NOW(), NOW()),
(@wl1, 'Keystone predators help to:', '["Reduce biodiversity", "Increase prey without limit", "Destroy ecosystems", "Regulate prey populations and maintain ecosystem balance"]', 3, 'Wildlife & Forestry', 'Medium', 'Leopards and wolves can act as keystone predators.', NOW(), NOW()),
(@wl1, 'Zoonotic diseases are diseases that:', '["Can be transmitted between animals and humans", "Affect only plants", "Are genetic", "Affect only fish"]', 0, 'Wildlife & Forestry', 'Medium', 'Rabies and avian influenza are zoonoses.', NOW(), NOW()),
(@wl1, 'Rabies is caused by a:', '["Fungus", "Bacterium", "Parasite", "Virus"]', 3, 'Wildlife & Forestry', 'Medium', 'It is almost always fatal once symptoms appear.', NOW(), NOW()),
(@wl1, 'Anthrax is caused by:', '["A virus", "Bacillus anthracis", "A fungus", "A protozoan"]', 1, 'Wildlife & Forestry', 'Medium', 'It can affect wildlife and livestock.', NOW(), NOW()),
(@wl1, 'Avian influenza (bird flu) mainly spreads through:', '["Air only from fish", "Mosquitoes", "Contaminated rice", "Contact with infected birds and their droppings"]', 3, 'Wildlife & Forestry', 'Medium', 'Migratory birds can carry it.', NOW(), NOW()),
(@wl1, 'Crimean-Congo haemorrhagic fever is transmitted mainly by:', '["Fleas", "Ticks", "Mosquitoes", "Sandflies"]', 1, 'Wildlife & Forestry', 'Medium', 'Livestock handlers are at risk.', NOW(), NOW()),
(@wl1, 'Foot-and-mouth disease can spread from livestock to:', '["Fish", "Birds", "Reptiles", "Wild ungulates such as deer and ibex"]', 3, 'Wildlife & Forestry', 'Medium', 'Disease transmission at the wildlife–livestock interface is a concern.', NOW(), NOW()),
(@wl1, 'Peste des petits ruminants (PPR) is a viral disease of:', '["Fish", "Poultry", "Goats and sheep, and can affect wild caprids", "Horses"]', 2, 'Wildlife & Forestry', 'Medium', 'Outbreaks have killed wild ungulates in Asia.', NOW(), NOW()),
(@wl1, 'Ranikhet (Newcastle) disease outbreaks in Thar have killed many:', '["Peafowl", "Crocodiles", "Ibex", "Dolphins"]', 0, 'Wildlife & Forestry', 'Medium', 'Vaccination of poultry helps reduce spread.', NOW(), NOW()),
(@wl1, 'Chemical immobilisation of wild animals commonly uses:', '["Ketamine combined with xylazine (or medetomidine)", "Vitamins", "Antibiotics only", "Insulin"]', 0, 'Wildlife & Forestry', 'Medium', 'Drugs are delivered by darts.', NOW(), NOW()),
(@wl1, 'Etorphine (M99) is a very potent opioid used to immobilise:', '["Birds only", "Fish", "Large mammals such as elephants and rhinos", "Insects"]', 2, 'Wildlife & Forestry', 'Medium', 'It is extremely dangerous to humans.', NOW(), NOW()),
(@wl1, 'The reversal agent for xylazine is:', '["Lidocaine", "Ketamine", "Atropine only", "Yohimbine or atipamezole"]', 3, 'Wildlife & Forestry', 'Medium', 'Reversal speeds recovery.', NOW(), NOW()),
(@wl1, 'Capture myopathy in wild animals is:', '["A parasite", "An infection", "Muscle damage due to stress and exertion during capture", "A vitamin deficiency"]', 2, 'Wildlife & Forestry', 'Medium', 'It can be fatal; minimising stress helps.', NOW(), NOW()),
(@wl1, 'A dart gun (projectile syringe) is used to:', '["Collect seeds", "Mark trees", "Deliver drugs to wild animals from a distance", "Kill animals"]', 2, 'Wildlife & Forestry', 'Medium', 'Dose depends on body weight and species.', NOW(), NOW()),
(@wl1, 'Quarantine of animals before release or transfer helps to:', '["Speed up release", "Increase stress", "Reduce feeding", "Prevent spread of diseases"]', 3, 'Wildlife & Forestry', 'Medium', 'It is standard in wildlife translocation.', NOW(), NOW()),
(@wl1, 'Translocation in wildlife management means:', '["Feeding animals", "Killing animals", "Moving animals from one area to another", "Counting animals"]', 2, 'Wildlife & Forestry', 'Medium', 'Blackbuck and hog deer have been translocated.', NOW(), NOW()),
(@wl1, 'Captive breeding programmes aim to:', '["Sell animals", "Breed endangered species for possible reintroduction", "Hunt animals", "Replace wild populations permanently"]', 1, 'Wildlife & Forestry', 'Medium', 'Genetic diversity must be maintained.', NOW(), NOW()),
(@wl1, 'Inbreeding depression in small populations leads to:', '["Higher fitness", "Larger body size", "More offspring always", "Reduced fitness and survival"]', 3, 'Wildlife & Forestry', 'Medium', 'Genetic management prevents it.', NOW(), NOW()),
(@wl1, 'Minimum viable population is:', '["Number of hunters", "Population of a zoo", "The smallest population likely to survive long term", "The largest population"]', 2, 'Wildlife & Forestry', 'Medium', 'It guides conservation targets.', NOW(), NOW()),
(@wl1, 'Wildlife rehabilitation centres treat:', '["Humans", "Injured, sick or orphaned wild animals for release", "Livestock only", "Domestic pets only"]', 1, 'Wildlife & Forestry', 'Medium', 'Sindh Wildlife runs rescue activities.', NOW(), NOW()),
(@wl1, 'Post-mortem examination of wildlife helps to:', '["Tag animals", "Count populations", "Determine cause of death and detect disease", "Feed animals"]', 2, 'Wildlife & Forestry', 'Medium', 'It is important in disease surveillance.', NOW(), NOW()),
(@wl1, 'Faecal sample analysis in wildlife can reveal:', '["Only weight", "Only age", "Only colour", "Diet, parasites, hormones and DNA"]', 3, 'Wildlife & Forestry', 'Medium', 'It is non-invasive.', NOW(), NOW()),
(@wl1, 'Veterinary ethics in wildlife work emphasise:', '["Animal welfare and minimising suffering", "Speed only", "Profit", "Ignoring pain"]', 0, 'Wildlife & Forestry', 'Medium', 'Humane handling is essential.', NOW(), NOW()),
(@wl1, 'Taxidermy is the art of:', '["Breeding animals", "Treating live animals", "Classifying fossils", "Preparing, stuffing and mounting animal skins for display"]', 3, 'Wildlife & Forestry', 'Medium', 'It is used in museums and education.', NOW(), NOW()),
(@wl1, 'The first step in traditional taxidermy is usually:', '["Skinning the specimen carefully", "Labelling", "Mounting", "Painting"]', 0, 'Wildlife & Forestry', 'Medium', 'Measurements are recorded before skinning.', NOW(), NOW()),
(@wl1, 'Tanning of skins is done to:', '["Dry fat", "Remove hair always", "Colour skins", "Preserve skins and prevent decay"]', 3, 'Wildlife & Forestry', 'Medium', 'Chemical tanning stabilises proteins.', NOW(), NOW()),
(@wl1, 'Borax is used in taxidermy as a:', '["Paint", "Food", "Glue", "Drying agent and preservative"]', 3, 'Wildlife & Forestry', 'Medium', 'It helps prevent insect damage.', NOW(), NOW()),
(@wl1, 'Arsenical soap was historically used in taxidermy as a:', '["Food", "Paint", "Preservative and insecticide, now avoided due to toxicity", "Perfume"]', 2, 'Wildlife & Forestry', 'Medium', 'Old specimens may still contain arsenic.', NOW(), NOW()),
(@wl1, 'Modern taxidermy mounts are commonly built on:', '["Wood only", "Polyurethane foam forms (mannequins)", "Clay only", "Straw only"]', 1, 'Wildlife & Forestry', 'Medium', 'Forms recreate natural anatomy.', NOW(), NOW()),
(@wl1, 'Glass eyes are used in taxidermy to:', '["Support the body", "Preserve skin", "Repel insects", "Give mounted specimens a lifelike appearance"]', 3, 'Wildlife & Forestry', 'Medium', 'They are matched to species.', NOW(), NOW()),
(@wl1, 'Freeze-drying is a taxidermy technique suited to:', '["Small animals and birds", "Large mammals only", "Fish only", "Plants"]', 0, 'Wildlife & Forestry', 'Medium', 'Moisture is removed under vacuum.', NOW(), NOW()),
(@wl1, 'Fish taxidermy often uses:', '["Replicas or skin mounts painted to restore colour", "Clay", "Hair", "Feathers"]', 0, 'Wildlife & Forestry', 'Medium', 'Fish colours fade after death.', NOW(), NOW()),
(@wl1, 'Wildlife specimens for museums must be obtained:', '["By poaching", "Without records", "Legally, with appropriate permits", "From illegal markets"]', 2, 'Wildlife & Forestry', 'Medium', 'Legal provenance is essential.', NOW(), NOW()),
(@wl1, 'A natural history museum curator is responsible for:', '["Surgery", "Hunting", "Care, documentation and display of collections", "Banking"]', 2, 'Wildlife & Forestry', 'Medium', 'Curators also conduct research.', NOW(), NOW()),
(@wl1, 'Accessioning in a museum means:', '["Selling objects", "Lending objects", "Formally recording an object into the permanent collection", "Cleaning objects"]', 2, 'Wildlife & Forestry', 'Medium', 'Each object gets a unique number.', NOW(), NOW()),
(@wl1, 'Wet specimens in natural history museums are commonly preserved in:', '["Vinegar", "Oil", "Ethanol (about 70%) after formalin fixation", "Water"]', 2, 'Wildlife & Forestry', 'Medium', 'Formalin is about 10% formaldehyde solution.', NOW(), NOW()),
(@wl1, '10% formalin is used to:', '["Freeze specimens", "Colour specimens", "Dry specimens", "Fix tissues of specimens"]', 3, 'Wildlife & Forestry', 'Medium', 'Specimens are later transferred to alcohol.', NOW(), NOW()),
(@wl1, 'Dioramas in museums are:', '["Paintings only", "Maps", "Videos only", "Three-dimensional displays showing animals in natural habitats"]', 3, 'Wildlife & Forestry', 'Medium', 'They are effective for education.', NOW(), NOW()),
(@wl1, 'Museum pests that damage specimens include:', '["Dermestid beetles, moths and silverfish", "Bees", "Earthworms", "Butterflies"]', 0, 'Wildlife & Forestry', 'Medium', 'Integrated pest management protects collections.', NOW(), NOW()),
(@wl1, 'Dermestid beetles are sometimes intentionally used to:', '["Make dyes", "Pollinate", "Damage specimens", "Clean skeletons of flesh"]', 3, 'Wildlife & Forestry', 'Medium', 'Colonies must be kept isolated.', NOW(), NOW()),
(@wl1, 'Ideal storage conditions for museum collections include:', '["Frequent temperature changes", "Direct sunlight", "High humidity", "Stable temperature and relative humidity with low light"]', 3, 'Wildlife & Forestry', 'Medium', 'Fluctuations cause damage.', NOW(), NOW()),
(@wl1, 'A type specimen is:', '["A painting", "Any common specimen", "The specimen on which the description of a species is based", "A model"]', 2, 'Wildlife & Forestry', 'Medium', 'Holotypes are especially valuable.', NOW(), NOW()),
(@wl1, 'Herbarium specimens are:', '["Pressed and dried plant specimens", "Stuffed animals", "Fossils", "Live plants"]', 0, 'Wildlife & Forestry', 'Medium', 'They support plant taxonomy.', NOW(), NOW()),
(@wl1, 'Wildlife photography ethics require that photographers:', '["Do not disturb or harm animals or habitats", "Destroy nests for better shots", "Use flash on nocturnal animals constantly", "Bait and chase animals"]', 0, 'Wildlife & Forestry', 'Medium', 'Animal welfare comes first.', NOW(), NOW()),
(@wl1, 'A telephoto lens is useful in wildlife photography because it:', '["Needs no light", "Is cheaper", "Allows photographing animals from a distance", "Shows wide landscapes only"]', 2, 'Wildlife & Forestry', 'Medium', 'Long focal lengths reduce disturbance.', NOW(), NOW()),
(@wl1, 'A fast shutter speed in wildlife photography helps to:', '["Reduce sharpness", "Freeze motion of moving animals", "Increase exposure", "Blur motion"]', 1, 'Wildlife & Forestry', 'Medium', 'Birds in flight need fast speeds.', NOW(), NOW()),
(@wl1, 'Aperture in photography controls:', '["Amount of light and depth of field", "ISO", "White balance", "Shutter speed only"]', 0, 'Wildlife & Forestry', 'Medium', 'A wide aperture gives shallow depth of field.', NOW(), NOW()),
(@wl1, 'ISO in digital photography controls:', '["Sensor sensitivity to light", "Frame size", "Lens length", "Colour only"]', 0, 'Wildlife & Forestry', 'Medium', 'Higher ISO increases noise.', NOW(), NOW()),
(@wl1, 'A hide (blind) is used by wildlife photographers to:', '["Feed animals", "Conceal themselves from animals", "Store equipment", "Trap animals"]', 1, 'Wildlife & Forestry', 'Medium', 'It reduces disturbance.', NOW(), NOW()),
(@wl1, 'Camera traps are especially useful for photographing:', '["Landscapes", "Elusive and nocturnal animals", "People", "Plants"]', 1, 'Wildlife & Forestry', 'Medium', 'They are triggered by motion or heat.', NOW(), NOW()),
(@wl1, 'The "rule of thirds" in photography is a:', '["Exposure setting", "Camera model", "Lens type", "Composition guideline"]', 3, 'Wildlife & Forestry', 'Medium', 'Subjects are placed along grid lines.', NOW(), NOW()),
(@wl1, 'Documenting wildlife with GPS-tagged photographs helps in:', '["Recording species distribution for research", "Hiding locations", "Selling animals", "Hunting"]', 0, 'Wildlife & Forestry', 'Medium', 'Sensitive locations should not be publicised.', NOW(), NOW()),
(@wl1, 'Wildlife education and awareness programmes aim to:', '["Build public support for conservation", "Increase poaching", "Reduce parks", "Promote hunting"]', 0, 'Wildlife & Forestry', 'Medium', 'Photography is a powerful tool for awareness.', NOW(), NOW()),
(@wl1, 'Ecotourism in protected areas should:', '["Allow off-road driving everywhere", "Ignore carrying capacity", "Feed wild animals", "Generate benefits while minimising impacts"]', 3, 'Wildlife & Forestry', 'Medium', 'Rules protect wildlife.', NOW(), NOW()),
(@wl1, 'Human–wildlife conflict occurs when:', '["Wildlife damages crops, livestock or property, or threatens people", "People plant trees", "Tourism grows", "Animals stay in forests"]', 0, 'Wildlife & Forestry', 'Medium', 'Leopards, wolves and wild boar are common sources.', NOW(), NOW()),
(@wl1, 'Measures to reduce human–wildlife conflict include:', '["Poisoning predators", "Ignoring complaints", "Predator-proof livestock enclosures, compensation and insurance schemes", "Burning habitat"]', 2, 'Wildlife & Forestry', 'Medium', 'Community programmes reduce retaliation.', NOW(), NOW()),
(@wl1, 'Wild boar in Sindh and Punjab are often considered:', '["Crop pests", "Protected predators", "Endangered", "Marine animals"]', 0, 'Wildlife & Forestry', 'Medium', 'Control programmes are sometimes conducted.', NOW(), NOW()),
(@wl1, 'Feral dogs pose risks to wildlife by:', '["Cleaning carcasses", "Predation and disease transmission", "Pollination", "Seed dispersal"]', 1, 'Wildlife & Forestry', 'Medium', 'They can spread rabies.', NOW(), NOW()),
(@wl1, 'Illegal wildlife trade in Pakistan commonly involves:', '["Only plants", "Only insects", "Only fish", "Birds, turtles, pangolins and reptiles"]', 3, 'Wildlife & Forestry', 'Medium', 'Freshwater turtles are trafficked for meat and medicine.', NOW(), NOW()),
(@wl1, 'Freshwater turtles in Pakistan are mainly threatened by:', '["Overfeeding", "Tourism only", "Cold weather", "Illegal trade and habitat loss"]', 3, 'Wildlife & Forestry', 'Medium', 'Large consignments have been seized at Karachi.', NOW(), NOW()),
(@wl1, 'Marine Protected Areas aim to:', '["Increase fishing without limits", "Build ports", "Drill for oil", "Conserve marine biodiversity and habitats"]', 3, 'Wildlife & Forestry', 'Medium', 'Astola is Pakistan''s first MPA.', NOW(), NOW()),
(@wl1, 'Coral communities in Pakistan occur mainly around:', '["Karachi harbour only", "Astola and Churna islands", "Indus delta mud", "Hub Dam"]', 1, 'Wildlife & Forestry', 'Medium', 'They are small but important.', NOW(), NOW()),
(@wl1, 'Seagrass beds are important as:', '["Deserts", "Mountain habitats", "Feeding grounds for turtles and nurseries for fish", "Glaciers"]', 2, 'Wildlife & Forestry', 'Medium', 'They also store carbon.', NOW(), NOW()),
(@wl1, 'Cetaceans include:', '["Turtles", "Whales, dolphins and porpoises", "Sharks", "Seals"]', 1, 'Wildlife & Forestry', 'Medium', 'They are marine mammals.', NOW(), NOW()),
(@wl1, 'Dolphins frequently seen off Karachi include:', '["Amazon river dolphins", "Orcas only", "Indus river dolphins", "Indo-Pacific humpback and bottlenose dolphins"]', 3, 'Wildlife & Forestry', 'Medium', 'Boat tours sometimes see them.', NOW(), NOW()),
(@wl1, 'Sharks are threatened globally mainly by:', '["Tourism", "Cold water", "Overfishing and finning", "Pollution only"]', 2, 'Wildlife & Forestry', 'Medium', 'Many are caught as bycatch.', NOW(), NOW()),
(@wl1, 'Sea snakes in Pakistan''s waters are:', '["Highly venomous but rarely aggressive", "Extinct", "Harmless", "Freshwater species"]', 0, 'Wildlife & Forestry', 'Medium', 'They are often caught in nets.', NOW(), NOW()),
(@wl1, 'Mudskippers in the Indus delta are:', '["Crabs", "Mammals", "Birds", "Fish that can move on mud flats"]', 3, 'Wildlife & Forestry', 'Medium', 'They are adapted to intertidal life.', NOW(), NOW()),
(@wl1, 'The Indus delta supports livelihoods mainly through:', '["Fishing, shrimp and crab collection", "Mining", "Tourism only", "Industry"]', 0, 'Wildlife & Forestry', 'Medium', 'Mangroves are nursery grounds.', NOW(), NOW()),
(@wl1, 'Shrimp farming can threaten mangroves when:', '["Mangrove forests are cleared for ponds", "Mangroves are planted", "Ponds are inland", "Shrimp are wild-caught"]', 0, 'Wildlife & Forestry', 'Medium', 'Sustainable practices are needed.', NOW(), NOW()),
(@wl1, 'An Assistant Conservator (Marine) would focus on:', '["Coastal and marine wildlife including turtles, dolphins and mangrove fauna", "Zoo animals only", "Desert reptiles only", "Mountain ungulates only"]', 0, 'Wildlife & Forestry', 'Medium', 'Marine conservation needs special skills.', NOW(), NOW()),
(@wl1, 'Ramsar sites in Sindh include:', '["Lake Saif-ul-Malook", "Haleji Lake, Keenjhar Lake, Drigh Lake and Indus Delta", "Satpara Lake", "Tarbela only"]', 1, 'Wildlife & Forestry', 'Medium', 'Sindh has several Ramsar wetlands.', NOW(), NOW()),
(@wl1, 'Drigh Lake, a Ramsar site, is located in district:', '["Larkana (Qambar Shahdadkot area)", "Thatta", "Karachi", "Tharparkar"]', 0, 'Wildlife & Forestry', 'Medium', 'It is important for waterfowl.', NOW(), NOW()),
(@wl1, 'Waterfowl census in Pakistan is usually conducted in:', '["Spring only", "Monsoon", "Winter (January)", "Summer"]', 2, 'Wildlife & Forestry', 'Medium', 'The Asian Waterbird Census occurs in January.', NOW(), NOW()),
(@wl1, 'The Asian Waterbird Census is coordinated by:', '["Wetlands International", "UNESCO", "FAO", "WWF only"]', 0, 'Wildlife & Forestry', 'Medium', 'Volunteers count birds at wetlands.', NOW(), NOW()),
(@wl1, 'WWF-Pakistan''s headquarters is in:', '["Peshawar", "Islamabad", "Lahore", "Karachi"]', 2, 'Wildlife & Forestry', 'Medium', 'It works on dolphins, mangroves and more.', NOW(), NOW()),
(@wl1, 'IUCN Pakistan''s head office is in:', '["Gilgit", "Lahore", "Quetta", "Karachi"]', 3, 'Wildlife & Forestry', 'Medium', 'IUCN works with government on conservation.', NOW(), NOW()),
(@wl1, 'Zoological Survey of Pakistan carries out:', '["Geological mapping", "Forest auctions", "Weather forecasting", "Surveys and research on Pakistan''s fauna"]', 3, 'Wildlife & Forestry', 'Medium', 'It is a federal department.', NOW(), NOW()),
(@wl1, 'Pakistan Wetlands Programme aimed to:', '["Conserve freshwater and marine wetlands", "Drain wetlands", "Build dams", "Promote hunting"]', 0, 'Wildlife & Forestry', 'Medium', 'It ran with UNDP support.', NOW(), NOW()),
(@wl1, 'Biodiversity Action Plan of Pakistan was first prepared in:', '["1990", "2015", "1970", "2000"]', 3, 'Wildlife & Forestry', 'Medium', 'It guides national biodiversity conservation.', NOW(), NOW()),
(@wl1, 'The biggest threat to biodiversity worldwide is:', '["Tourism", "Habitat loss and degradation", "Photography", "Zoos"]', 1, 'Wildlife & Forestry', 'Medium', 'Overexploitation and climate change are also major threats.', NOW(), NOW()),
(@wl1, 'Invasive alien species can harm native wildlife by:', '["Increasing natives", "Having no effect", "Helping natives always", "Competition, predation and disease"]', 3, 'Wildlife & Forestry', 'Medium', 'Prosopis juliflora is invasive in Sindh.', NOW(), NOW()),
(@wl1, 'Water hyacinth is an invasive:', '["Tree", "Bird", "Fish", "Aquatic plant clogging lakes and canals"]', 3, 'Wildlife & Forestry', 'Medium', 'It reduces oxygen for fish.', NOW(), NOW()),
(@wl1, 'Tilapia, an introduced fish, can affect native fish by:', '["No effect", "Competition for food and habitat", "Being preyed upon only", "Cleaning water"]', 1, 'Wildlife & Forestry', 'Medium', 'Introductions must be assessed.', NOW(), NOW()),
(@wl1, 'Fisheries management tools include:', '["Closed seasons, mesh size limits and catch quotas", "Poisoning", "Unlimited netting", "Dynamite fishing"]', 0, 'Wildlife & Forestry', 'Medium', 'They help sustain fish stocks.', NOW(), NOW()),
(@wl1, 'Closed season for fishing protects fish during:', '["Breeding", "Winter only", "Migration only", "Feeding"]', 0, 'Wildlife & Forestry', 'Medium', 'Sindh enforces closed seasons for some species.', NOW(), NOW()),
(@wl1, 'Wildlife habitat restoration includes:', '["Paving areas", "Replanting native vegetation and restoring water flows", "Introducing pests", "Removing all trees"]', 1, 'Wildlife & Forestry', 'Medium', 'Restoration supports recovery.', NOW(), NOW()),
(@wl1, 'Water points in arid protected areas help wildlife but can also:', '["Reduce wildlife always", "Prevent drinking", "Concentrate animals and cause overgrazing", "Have no effect"]', 2, 'Wildlife & Forestry', 'Medium', 'Placement must be planned.', NOW(), NOW()),
(@wl1, 'Overgrazing by livestock in Kirthar and Thar leads to:', '["More grass", "Better habitat", "Competition with wild herbivores and habitat degradation", "More wildlife always"]', 2, 'Wildlife & Forestry', 'Medium', 'Grazing management is needed.', NOW(), NOW()),
(@wl1, 'Fire can be used as a habitat management tool to:', '["Rejuvenate grasslands under controlled conditions", "Kill wildlife", "Increase erosion only", "Destroy all habitat"]', 0, 'Wildlife & Forestry', 'Medium', 'Uncontrolled fires are destructive.', NOW(), NOW()),
(@wl1, 'Supplementary feeding of wildlife is:', '["Required by law", "Generally discouraged except in emergencies", "Best for all species", "Always recommended"]', 1, 'Wildlife & Forestry', 'Medium', 'It can cause dependency and disease.', NOW(), NOW()),
(@wl1, 'The "one health" approach recognises:', '["Only plant health", "Only livestock health", "Only human health", "Links between human, animal and environmental health"]', 3, 'Wildlife & Forestry', 'Medium', 'It is key for zoonotic disease control.', NOW(), NOW()),
(@wl1, 'The wildlife veterinarian''s role includes:', '["Only accounting", "Only treating pets", "Only teaching", "Disease surveillance, rescue, immobilisation and treatment of wildlife"]', 3, 'Wildlife & Forestry', 'Medium', 'It supports conservation programmes.', NOW(), NOW()),
(@wl1, 'Body condition scoring in animals assesses:', '["Age", "Colour", "Nutritional status based on fat and muscle", "Sex"]', 2, 'Wildlife & Forestry', 'Medium', 'It is used in health assessments.', NOW(), NOW()),
(@wl1, 'Ageing of ungulates can be done by:', '["Tooth wear and horn growth rings", "Weight only", "Fur colour", "Footprints"]', 0, 'Wildlife & Forestry', 'Medium', 'Markhor and ibex horns show annual rings.', NOW(), NOW()),
(@wl1, 'Sexual dimorphism means:', '["All individuals look alike", "Animals have two heads", "Males and females differ in appearance", "Animals change sex"]', 2, 'Wildlife & Forestry', 'Medium', 'Male markhor have long spiral horns.', NOW(), NOW()),
(@wl1, 'Ungulates are:', '["Reptiles", "Hoofed mammals", "Birds", "Fish"]', 1, 'Wildlife & Forestry', 'Medium', 'Deer, goats, sheep and antelopes are ungulates.', NOW(), NOW()),
(@wl1, 'Raptors are:', '["Seabirds", "Waterfowl", "Birds of prey such as eagles, hawks and falcons", "Songbirds"]', 2, 'Wildlife & Forestry', 'Medium', 'They have hooked beaks and talons.', NOW(), NOW()),
(@wl1, 'Waterfowl include:', '["Ducks, geese and swans", "Eagles", "Pigeons", "Owls"]', 0, 'Wildlife & Forestry', 'Medium', 'Many winter in Sindh''s wetlands.', NOW(), NOW()),
(@wl1, 'Waders (shorebirds) feed mainly in:', '["Shallow water and mudflats", "High mountains", "Deserts only", "Dense forests"]', 0, 'Wildlife & Forestry', 'Medium', 'The Indus delta hosts large numbers.', NOW(), NOW()),
(@wl1, 'Passerines are:', '["Waterfowl", "Flightless birds", "Birds of prey", "Perching birds, including most songbirds"]', 3, 'Wildlife & Forestry', 'Medium', 'They make up more than half of bird species.', NOW(), NOW()),
(@wl1, 'Desert adaptations in animals include:', '["Webbed feet only", "Nocturnal activity, burrowing and efficient water conservation", "Thick fur for cold", "Gills"]', 1, 'Wildlife & Forestry', 'Medium', 'The desert hare and jerboa show such adaptations.', NOW(), NOW()),
(@wl1, 'The spiny-tailed lizard (sanda) in Pakistan''s deserts is threatened by:', '["Cold weather", "Illegal capture for oil and trade", "Mangrove loss", "Overfeeding"]', 1, 'Wildlife & Forestry', 'Medium', 'It is a herbivorous lizard.', NOW(), NOW()),
(@wl1, 'Snakes found in Sindh include the:', '["Python only", "Anaconda", "King cobra only", "Saw-scaled viper, Russell''s viper and cobra"]', 3, 'Wildlife & Forestry', 'Medium', 'Saw-scaled viper bites are common in rural areas.', NOW(), NOW()),
(@wl1, 'The "big four" venomous snakes of South Asia are:', '["Rattlesnake, cobra, mamba and adder", "Python, anaconda, mamba and cobra", "Cobra, common krait, Russell''s viper and saw-scaled viper", "Viper, boa, krait and python"]', 2, 'Wildlife & Forestry', 'Medium', 'Antivenom covers these species.', NOW(), NOW()),
(@wl1, 'Antivenom is produced by:', '["Fermenting snakes", "Boiling venom", "Synthetic chemistry only", "Immunising animals such as horses with venom"]', 3, 'Wildlife & Forestry', 'Medium', 'NIH Islamabad produces antivenom.', NOW(), NOW()),
(@wl1, 'Ecological pyramids in wildlife management help to understand:', '["Hunting seasons", "Energy flow and numbers at different trophic levels", "Tourism", "Animal colours"]', 1, 'Wildlife & Forestry', 'Medium', 'Top predators are always fewer.', NOW(), NOW()),
(@wl1, 'Biodiversity hotspots in Pakistan include:', '["Western Himalayas and parts of the Indus delta region", "Thar only", "Karachi city", "No areas"]', 0, 'Wildlife & Forestry', 'Medium', 'Mountain ecosystems are rich in endemics.', NOW(), NOW()),
(@wl1, 'An endemic species of Pakistan is the:', '["Indus river dolphin", "Tiger", "Lion", "Giraffe"]', 0, 'Wildlife & Forestry', 'Medium', 'It occurs nowhere else.', NOW(), NOW()),
(@wl1, 'The Ten Billion Tree Tsunami programme included:', '["Only mining", "Protected area expansion and wildlife conservation components", "Only dams", "Only roads"]', 1, 'Wildlife & Forestry', 'Medium', 'It also created green jobs.', NOW(), NOW()),
(@wl1, 'The "Protected Areas Initiative" launched in 2019 aimed to:', '["Close national parks", "Create and expand national parks across Pakistan", "Promote hunting everywhere", "Allow mining in parks"]', 1, 'Wildlife & Forestry', 'Medium', 'Several new national parks were declared.', NOW(), NOW()),
(@wl1, 'Wildlife-related offences in Sindh are tried by:', '["Only the army", "No court", "Courts under the Sindh wildlife law", "Only NAB"]', 2, 'Wildlife & Forestry', 'Medium', 'Fines and imprisonment are prescribed.', NOW(), NOW()),
(@wl1, 'A permit to keep a protected wild animal in captivity in Sindh is issued by the:', '["Customs only", "Sindh Wildlife Department", "Police", "Municipal corporation"]', 1, 'Wildlife & Forestry', 'Medium', 'Unlicensed possession is an offence.', NOW(), NOW()),
(@wl1, 'The Sindh Wildlife Department headquarters is in:', '["Karachi", "Sukkur", "Hyderabad", "Larkana"]', 0, 'Wildlife & Forestry', 'Medium', 'It manages protected areas across Sindh.', NOW(), NOW()),
(@wl1, 'Sindh''s protected area that includes desert, wetlands and the Rann is the:', '["Rann of Kutch Wildlife Sanctuary", "Kirthar National Park", "Hub Dam Sanctuary", "Margalla Park"]', 0, 'Wildlife & Forestry', 'Medium', 'It lies along the India border.', NOW(), NOW()),
(@wl1, 'Hub Dam has been declared a:', '["Game reserve only", "Wildlife Sanctuary and Ramsar site", "Marine park", "National park"]', 1, 'Wildlife & Forestry', 'Medium', 'It supports waterbirds and crocodiles.', NOW(), NOW()),
(@wl1, 'Indus delta mangrove restoration in Sindh mainly uses:', '["Avicennia marina and Rhizophora mucronata", "Neem and banyan", "Pine and deodar", "Eucalyptus only"]', 0, 'Wildlife & Forestry', 'Medium', 'Sindh has expanded mangrove cover significantly.', NOW(), NOW()),
(@wl1, 'The Sindh Coastal Community Development programmes have linked:', '["Oil with fishing", "Mining with tourism", "Mangrove conservation with local livelihoods", "Factories with mangroves"]', 2, 'Wildlife & Forestry', 'Medium', 'Communities help protect plantations.', NOW(), NOW()),
(@wl1, 'Ecological monitoring of protected areas helps to:', '["Reduce staff", "Detect changes in populations and habitats over time", "Avoid planning", "Increase poaching"]', 1, 'Wildlife & Forestry', 'Medium', 'It informs adaptive management.', NOW(), NOW()),
(@wl1, 'Adaptive management means:', '["Adjusting management based on monitoring results", "Ignoring data", "Never changing plans", "Only using past methods"]', 0, 'Wildlife & Forestry', 'Medium', 'It is learning by doing.', NOW(), NOW()),
(@wl1, 'Animals with hair and mammary glands, such as ibex and dolphins, belong to class:', '["Aves", "Amphibia", "Reptilia", "Mammalia"]', 3, 'Wildlife & Forestry', 'Medium', 'Dolphins are marine mammals.', NOW(), NOW()),
(@wl1, 'Feathered, egg-laying vertebrates such as the houbara belong to class:', '["Aves", "Reptilia", "Mammalia", "Pisces"]', 0, 'Wildlife & Forestry', 'Medium', 'Birds are warm-blooded.', NOW(), NOW()),
(@wl1, 'Pakistan''s national bird, the chukar, is a type of:', '["Pheasant", "Pigeon", "Partridge", "Falcon"]', 2, 'Wildlife & Forestry', 'Medium', 'It lives on rocky hillsides.', NOW(), NOW()),
(@wl1, 'Pheasants found in Pakistan''s northern forests include the:', '["Houbara", "Peafowl only", "Flamingo", "Western tragopan and monal"]', 3, 'Wildlife & Forestry', 'Medium', 'The western tragopan is vulnerable.', NOW(), NOW()),
(@wl1, 'The western tragopan is found in Pakistan mainly in:', '["Indus delta", "Thar desert", "Moist temperate forests of KP and AJK (e.g. Palas valley)", "Karachi"]', 2, 'Wildlife & Forestry', 'Medium', 'It is one of the rarest pheasants.', NOW(), NOW()),
(@wl1, 'The snow leopard''s main prey includes:', '["Fish", "Rodents only", "Insects", "Ibex and markhor"]', 3, 'Wildlife & Forestry', 'Medium', 'It lives above the tree line.', NOW(), NOW()),
(@wl1, 'The Himalayan brown bear in Pakistan is protected in:', '["Hub Dam", "Kirthar National Park", "Deosai National Park", "Hingol National Park"]', 2, 'Wildlife & Forestry', 'Medium', 'Deosai is a high plateau in GB.', NOW(), NOW()),
(@wl1, 'The Marco Polo sheep in Pakistan is found in:', '["Kirthar", "Khunjerab National Park area", "Thar", "Indus delta"]', 1, 'Wildlife & Forestry', 'Medium', 'It has the longest horns of any sheep.', NOW(), NOW()),
(@wl1, 'The Asiatic black bear in Pakistan occurs in:', '["Northern forests of KP and AJK", "Mangroves", "Sindh deserts", "Cholistan"]', 0, 'Wildlife & Forestry', 'Medium', 'It is threatened by bear-baiting and habitat loss.', NOW(), NOW()),
(@wl1, 'Bear baiting, a cruel practice, has been targeted by conservationists in:', '["Islamabad", "Gilgit", "Swat only", "Punjab and Sindh"]', 3, 'Wildlife & Forestry', 'Medium', 'It is illegal under wildlife laws.', NOW(), NOW()),
(@wl1, 'The Balochistan forest dormouse is notable as a:', '["Large carnivore", "Bird", "Fish", "Rare endemic rodent"]', 3, 'Wildlife & Forestry', 'Medium', 'It was described from Balochistan.', NOW(), NOW()),
(@wl1, 'The Sindh ibex differs from the Siberian ibex in having:', '["Spiral horns like markhor", "Antlers", "No horns", "Scimitar-shaped horns typical of the wild goat (Capra aegagrus)"]', 3, 'Wildlife & Forestry', 'Medium', 'It is a subspecies of the wild goat.', NOW(), NOW()),
(@wl1, 'Antlers differ from horns in that antlers are:', '["Made of keratin", "Shed and regrown annually (deer)", "Found only in females", "Permanent"]', 1, 'Wildlife & Forestry', 'Medium', 'Horns are permanent with a keratin sheath.', NOW(), NOW()),
(@wl1, 'The hog deer is so named because it:', '["Has a pig''s tail", "Eats hogs", "Lives with pigs", "Runs with its head low like a hog"]', 3, 'Wildlife & Forestry', 'Medium', 'It is a small deer of grasslands.', NOW(), NOW()),
(@wl1, 'The Indian crested porcupine defends itself with:', '["Venom", "Quills", "Ink", "Electric shocks"]', 1, 'Wildlife & Forestry', 'Medium', 'It is common in Pakistan.', NOW(), NOW()),
(@wl1, 'Hedgehogs in Pakistan''s deserts are:', '["Reptiles", "Rodents", "Birds", "Insectivorous mammals"]', 3, 'Wildlife & Forestry', 'Medium', 'The long-eared hedgehog is found in Sindh.', NOW(), NOW()),
(@wl1, 'Monitor lizards in Pakistan are threatened by:', '["Tourism", "Hunting for skin and oil", "Overfeeding", "Cold climate"]', 1, 'Wildlife & Forestry', 'Medium', 'They are protected species.', NOW(), NOW()),
(@wl1, 'The Indian flapshell turtle and black pond turtle are:', '["Marine turtles", "Tortoises of mountains", "Extinct species", "Freshwater turtles found in Sindh"]', 3, 'Wildlife & Forestry', 'Medium', 'Both are traded illegally.', NOW(), NOW()),
(@wl1, 'Olive ridley turtles are named after:', '["The olive colour of their shells", "Their discoverer", "Their diet of olives", "Their nesting trees"]', 0, 'Wildlife & Forestry', 'Medium', 'They are small marine turtles.', NOW(), NOW()),
(@wl1, 'Turtle hatcheries help conservation by:', '["Protecting eggs from predators and human disturbance", "Selling turtles", "Keeping adults captive forever", "Feeding sharks"]', 0, 'Wildlife & Forestry', 'Medium', 'Hatchlings are released to the sea.', NOW(), NOW()),
(@wl1, 'Mangroves benefit wildlife by providing:', '["Snow cover", "Nursery habitat for fish and shrimp and roosting for birds", "Coral only", "Desert conditions"]', 1, 'Wildlife & Forestry', 'Medium', 'They also protect the coast.', NOW(), NOW()),
(@wl1, 'Coastal birds such as herons and egrets depend on:', '["Glaciers", "Mangroves and mudflats", "Mountain peaks", "Deserts"]', 1, 'Wildlife & Forestry', 'Medium', 'They feed in shallow waters.', NOW(), NOW()),
(@wl1, 'Bird ringing (banding) helps scientists to:', '["Sell birds", "Kill birds", "Study migration routes and longevity", "Feed birds"]', 2, 'Wildlife & Forestry', 'Medium', 'Rings carry unique numbers.', NOW(), NOW()),
(@wl1, 'Satellite tracking of houbara has revealed:', '["They do not migrate", "Long migration routes between Central Asia and Pakistan", "They live only in Sindh", "They are nocturnal"]', 1, 'Wildlife & Forestry', 'Medium', 'Tracking informs protection.', NOW(), NOW()),
(@wl1, 'An environmental impact assessment for projects near protected areas should evaluate:', '["Only traffic", "Only engineering", "Effects on wildlife habitats and species", "Only costs"]', 2, 'Wildlife & Forestry', 'Medium', 'Mitigation measures are required.', NOW(), NOW()),
(@wl1, 'Roads through wildlife areas can cause:', '["No effect", "Roadkill and habitat fragmentation", "Less disturbance", "More habitat"]', 1, 'Wildlife & Forestry', 'Medium', 'Underpasses and speed limits help.', NOW(), NOW()),
(@wl1, 'Light pollution affects wildlife by:', '["No effect", "Disorienting nocturnal animals and turtle hatchlings", "Reducing predators", "Helping all animals"]', 1, 'Wildlife & Forestry', 'Medium', 'Coastal lighting should be controlled.', NOW(), NOW()),
(@wl1, 'Noise pollution can disturb wildlife by:', '["No effect", "Improving breeding", "Masking communication and causing stress", "Attracting prey"]', 2, 'Wildlife & Forestry', 'Medium', 'Quiet zones help sensitive species.', NOW(), NOW()),
(@wl1, 'Plastic pollution harms marine wildlife through:', '["Cleaning water", "Ingestion and entanglement", "Shelter only", "Providing food"]', 1, 'Wildlife & Forestry', 'Medium', 'Turtles often mistake bags for jellyfish.', NOW(), NOW()),
(@wl1, 'Pesticide runoff into wetlands can cause:', '["Better health", "Cleaner water", "Poisoning and reproductive failure in birds and fish", "More fish"]', 2, 'Wildlife & Forestry', 'Medium', 'Organochlorines biomagnify.', NOW(), NOW()),
(@wl1, 'Oil spills harm seabirds by:', '["Feeding them", "Helping flight", "No effect", "Coating feathers and destroying insulation"]', 3, 'Wildlife & Forestry', 'Medium', 'Oiled birds can die of hypothermia.', NOW(), NOW()),
(@wl1, 'Climate change affects wildlife through:', '["More food always", "Only benefits", "Shifts in ranges, timing of breeding and habitat loss", "No effects"]', 2, 'Wildlife & Forestry', 'Medium', 'Mountain species move upslope.', NOW(), NOW()),
(@wl1, 'Glacier retreat in the north can affect wildlife by:', '["Creating deserts in Sindh directly", "Changing water availability and habitats", "No effect", "Increasing snow leopards"]', 1, 'Wildlife & Forestry', 'Medium', 'Downstream wetlands also change.', NOW(), NOW()),
(@wl1, 'Sea level rise threatens:', '["Glaciers", "Coastal wetlands, mangroves and turtle nesting beaches", "Mountain forests", "Thar dunes only"]', 1, 'Wildlife & Forestry', 'Medium', 'The Indus delta is especially vulnerable.', NOW(), NOW()),
(@wl1, '500 chinkara are counted in a 250 km² area. Their density is:', '["2 per km²", "250 per km²", "0.5 per km²", "125,000 per km²"]', 0, 'Wildlife & Forestry', 'Easy', 'Density = number ÷ area.', NOW(), NOW()),
(@wl1, 'A protected area of 6,150 km² equals:', '["6,150,000 hectares", "61,500 hectares", "615,000 hectares", "6,150 hectares"]', 2, 'Wildlife & Forestry', 'Easy', '1 km² = 100 hectares.', NOW(), NOW()),
(@wl1, 'A dose of 150 mg is needed from a solution of 50 mg/ml. The volume to inject is:', '["6 ml", "75 ml", "3 ml", "0.33 ml"]', 2, 'Wildlife & Forestry', 'Medium', 'Volume = dose ÷ concentration.', NOW(), NOW()),
(@wl1, 'Of 80 turtle hatchlings released, 20 are estimated to survive. The survival rate is:', '["4%", "75%", "25%", "20%"]', 2, 'Wildlife & Forestry', 'Medium', 'Survivors ÷ total x 100.', NOW(), NOW()),
(@wl1, '40 animals are seen along a 20 km transect with an effective strip width of 0.1 km on each side. Density is about:', '["10 per km²", "20 per km²", "2 per km²", "160 per km²"]', 0, 'Wildlife & Forestry', 'Hard', 'Area = 20 x 2 x 0.1 = 4 km².', NOW(), NOW()),
(@wl1, 'A dose of 300 mg is needed from a solution of 100 mg/ml. The volume to inject is:', '["3 ml", "0.33 ml", "6 ml", "300 ml"]', 0, 'Wildlife & Forestry', 'Medium', 'Volume = dose ÷ concentration.', NOW(), NOW()),
(@wl1, 'Of 200 turtle hatchlings released, 50 are estimated to survive. The survival rate is:', '["75%", "4%", "25%", "50%"]', 2, 'Wildlife & Forestry', 'Medium', 'Survivors ÷ total x 100.', NOW(), NOW()),
(@wl1, 'Of 500 turtle hatchlings released, 25 are estimated to survive. The survival rate is:', '["95%", "5%", "20%", "25%"]', 1, 'Wildlife & Forestry', 'Medium', 'Survivors ÷ total x 100.', NOW(), NOW()),
(@wl1, 'A dose of 500 mg is needed from a solution of 100 mg/ml. The volume to inject is:', '["5 ml", "0.2 ml", "10 ml", "500 ml"]', 0, 'Wildlife & Forestry', 'Medium', 'Volume = dose ÷ concentration.', NOW(), NOW()),
(@wl1, 'A 80 kg animal requires a drug at 2 mg/kg. The dose is:', '["16 mg", "82 mg", "320 mg", "160 mg"]', 3, 'Wildlife & Forestry', 'Medium', '80 x 2.', NOW(), NOW()),
(@wl1, 'A herd has 25 males and 100 females. The male-to-female ratio is:', '["4:1", "100:125", "1:4", "25:125"]', 2, 'Wildlife & Forestry', 'Easy', 'Simplify males : females.', NOW(), NOW()),
(@wl1, 'A population of 200 grows by 5% in a year. The next year''s population is:', '["1,000 animals", "210 animals", "190 animals", "205 animals"]', 1, 'Wildlife & Forestry', 'Medium', '200 x (1 + 5%).', NOW(), NOW()),
(@wl1, 'In a capture-recapture study, 50 animals are marked. Later 40 are caught, of which 10 are marked. The estimated population is:', '["400 animals", "12 animals", "200 animals", "90 animals"]', 2, 'Wildlife & Forestry', 'Hard', 'N = (M x C) ÷ R.', NOW(), NOW()),
(@wl1, 'A 25 kg animal requires a drug at 8 mg/kg. The dose is:', '["33 mg", "400 mg", "20 mg", "200 mg"]', 3, 'Wildlife & Forestry', 'Medium', '25 x 8.', NOW(), NOW()),
(@wl1, 'A herd has 20 males and 60 females. The male-to-female ratio is:', '["1:3", "60:80", "3:1", "20:80"]', 0, 'Wildlife & Forestry', 'Easy', 'Simplify males : females.', NOW(), NOW()),
(@wl1, '24 animals are seen along a 10 km transect with an effective strip width of 0.2 km on each side. Density is about:', '["96 per km²", "12 per km²", "2.4 per km²", "6 per km²"]', 3, 'Wildlife & Forestry', 'Hard', 'Area = 10 x 2 x 0.2 = 4 km².', NOW(), NOW()),
(@wl1, 'A population of 500 grows by 20% in a year. The next year''s population is:', '["400 animals", "600 animals", "10,000 animals", "520 animals"]', 1, 'Wildlife & Forestry', 'Medium', '500 x (1 + 20%).', NOW(), NOW()),
(@wl1, 'A protected area of 1,650 km² equals:', '["165,000 hectares", "16,500 hectares", "1,650,000 hectares", "1,650 hectares"]', 0, 'Wildlife & Forestry', 'Easy', '1 km² = 100 hectares.', NOW(), NOW()),
(@wl1, 'A population of 1000 grows by 2% in a year. The next year''s population is:', '["980 animals", "1,002 animals", "1,020 animals", "2,000 animals"]', 2, 'Wildlife & Forestry', 'Medium', '1000 x (1 + 2%).', NOW(), NOW()),
(@wl1, 'A 40 kg animal requires a drug at 5 mg/kg. The dose is:', '["45 mg", "200 mg", "400 mg", "20 mg"]', 1, 'Wildlife & Forestry', 'Medium', '40 x 5.', NOW(), NOW()),
(@wl1, 'In a capture-recapture study, 60 animals are marked. Later 45 are caught, of which 9 are marked. The estimated population is:', '["105 animals", "300 animals", "12 animals", "600 animals"]', 1, 'Wildlife & Forestry', 'Hard', 'N = (M x C) ÷ R.', NOW(), NOW()),
(@wl1, 'A population of 50 grows by 50% in a year. The next year''s population is:', '["25 animals", "100 animals", "75 animals", "2,500 animals"]', 2, 'Wildlife & Forestry', 'Medium', '50 x (1 + 50%).', NOW(), NOW()),
(@wl1, 'In a capture-recapture study, 40 animals are marked. Later 50 are caught, of which 8 are marked. The estimated population is:', '["500 animals", "6 animals", "250 animals", "90 animals"]', 2, 'Wildlife & Forestry', 'Hard', 'N = (M x C) ÷ R.', NOW(), NOW()),
(@wl1, '30 animals are seen along a 5 km transect with an effective strip width of 0.3 km on each side. Density is about:', '["10 per km²", "20 per km²", "6 per km²", "90 per km²"]', 0, 'Wildlife & Forestry', 'Hard', 'Area = 5 x 2 x 0.3 = 3 km².', NOW(), NOW()),
(@wl1, '18 animals are seen along a 6 km transect with an effective strip width of 0.15 km on each side. Density is about:', '["20 per km²", "3 per km²", "10 per km²", "32.4 per km²"]', 2, 'Wildlife & Forestry', 'Hard', 'Area = 6 x 2 x 0.15 = 1.8 km².', NOW(), NOW()),
(@wl1, 'A 60 kg animal requires a drug at 10 mg/kg. The dose is:', '["1,200 mg", "600 mg", "60 mg", "70 mg"]', 1, 'Wildlife & Forestry', 'Medium', '60 x 10.', NOW(), NOW()),
(@wl1, '45 chinkara are counted in a 15 km² area. Their density is:', '["0.33 per km²", "675 per km²", "30 per km²", "3 per km²"]', 3, 'Wildlife & Forestry', 'Easy', 'Density = number ÷ area.', NOW(), NOW()),
(@wl1, '120 chinkara are counted in a 40 km² area. Their density is:', '["80 per km²", "0.33 per km²", "3 per km²", "4,800 per km²"]', 2, 'Wildlife & Forestry', 'Easy', 'Density = number ÷ area.', NOW(), NOW()),
(@wl1, '80 chinkara are counted in a 20 km² area. Their density is:', '["1,600 per km²", "4 per km²", "60 per km²", "0.25 per km²"]', 1, 'Wildlife & Forestry', 'Easy', 'Density = number ÷ area.', NOW(), NOW()),
(@wl1, '300 chinkara are counted in a 150 km² area. Their density is:', '["2 per km²", "150 per km²", "0.5 per km²", "45,000 per km²"]', 0, 'Wildlife & Forestry', 'Easy', 'Density = number ÷ area.', NOW(), NOW());
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT t.`job_posting_id`, t.`question`, t.`options`, t.`correct`, t.`subject`, t.`difficulty`, t.`explanation`, t.`created_at`, t.`updated_at` FROM `tmp_new_mcqs` t
WHERE t.`job_posting_id` IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = t.`job_posting_id` AND x.`question` = t.`question`);
DROP TEMPORARY TABLE `tmp_new_mcqs`;

-- Director (Oil & Gas)
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @sg1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @senr AND s.`subject` IN ('Energy & Fuels') AND @sg1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @sg1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @sg1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @sg1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @sg1 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Energy & Fuels", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @sg1), `prep_ready` = 1 WHERE `id` = @sg1;

-- Junior Inspector of Coal Mines
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @mn1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @mn1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @mn1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @mn1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @mn1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @mn1 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Mining Engineering & Geology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @mn1), `prep_ready` = 1 WHERE `id` = @mn1;

-- Assistant Conservator
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @wl1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Biology') AND @wl1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @wl1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @wl1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @wl1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @wl1 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @wl1, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @wl1 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @wl1 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Wildlife & Forestry", "Biology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @wl1), `prep_ready` = 1 WHERE `id` = @wl1;

-- Incharge MIS (Energy Dept)
SET @a01 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-incharge-mis-energy-dept-bps-18-jobs-2026' LIMIT 1);
SELECT IF(@a01 IS NULL, 'NOT FOUND: Incharge MIS (Energy Dept)', CONCAT('Incharge MIS (Energy Dept): job id ', @a01)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a01, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @mis AND s.`subject` IN ('Computer Science') AND @a01 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a01 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a01, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a01 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a01 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a01, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a01 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a01 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Computer Science", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a01), `prep_ready` = 1 WHERE `id` = @a01;

-- Programmer (Energy Dept)
SET @a02 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-programmer-energy-dept-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@a02 IS NULL, 'NOT FOUND: Programmer (Energy Dept)', CONCAT('Programmer (Energy Dept): job id ', @a02)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a02, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @mis AND s.`subject` IN ('Computer Science') AND @a02 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a02 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a02, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a02 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a02 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a02, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a02 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a02 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Computer Science", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a02), `prep_ready` = 1 WHERE `id` = @a02;

-- Medical Inspector (Coal Mines)
SET @a03 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-medical-inspector-coal-mines-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@a03 IS NULL, 'NOT FOUND: Medical Inspector (Coal Mines)', CONCAT('Medical Inspector (Coal Mines): job id ', @a03)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a03, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @smed AND s.`subject` IN ('Medical Sciences') AND @a03 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a03 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a03, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a03 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a03 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a03, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a03 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a03 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Medical Sciences", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a03), `prep_ready` = 1 WHERE `id` = @a03;

-- Prosecuting Inspector (Coal Mines Karachi)
SET @a04 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-prosecuting-inspector-coal-mines-karachi-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a04 IS NULL, 'NOT FOUND: Prosecuting Inspector (Coal Mines Karachi)', CONCAT('Prosecuting Inspector (Coal Mines Karachi): job id ', @a04)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a04, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @slaw AND s.`subject` IN ('Law') AND @a04 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a04 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a04, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a04 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a04 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a04, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a04 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a04 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Law", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a04), `prep_ready` = 1 WHERE `id` = @a04;

-- Prosecuting Inspector (Coal Mines Hyderabad)
SET @a05 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-prosecuting-inspector-coal-mines-hyderabad-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a05 IS NULL, 'NOT FOUND: Prosecuting Inspector (Coal Mines Hyderabad)', CONCAT('Prosecuting Inspector (Coal Mines Hyderabad): job id ', @a05)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a05, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @slaw AND s.`subject` IN ('Law') AND @a05 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a05 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a05, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a05 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a05 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a05, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a05 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a05 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Law", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a05), `prep_ready` = 1 WHERE `id` = @a05;

-- Survey & Drawing Officer (Coal Mines Karachi)
SET @a06 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-survey-and-drawing-officer-coal-mines-karachi-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a06 IS NULL, 'NOT FOUND: Survey & Drawing Officer (Coal Mines Karachi)', CONCAT('Survey & Drawing Officer (Coal Mines Karachi): job id ', @a06)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a06, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @mn1 AND s.`subject` IN ('Mining Engineering & Geology') AND @a06 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a06 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a06, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a06 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a06 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a06, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a06 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a06 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Mining Engineering & Geology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a06), `prep_ready` = 1 WHERE `id` = @a06;

-- Survey & Drawing Officer (Coal Mines Hyderabad)
SET @a07 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-survey-and-drawing-officer-coal-mines-hyderabad-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a07 IS NULL, 'NOT FOUND: Survey & Drawing Officer (Coal Mines Hyderabad)', CONCAT('Survey & Drawing Officer (Coal Mines Hyderabad): job id ', @a07)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a07, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @mn1 AND s.`subject` IN ('Mining Engineering & Geology') AND @a07 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a07 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a07, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a07 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a07 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a07, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a07 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a07 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Mining Engineering & Geology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a07), `prep_ready` = 1 WHERE `id` = @a07;

-- AD (Technical) Coal Mines Development Karachi
SET @a08 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-director-technical-coal-mines-development-karachi-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@a08 IS NULL, 'NOT FOUND: AD (Technical) Coal Mines Development Karachi', CONCAT('AD (Technical) Coal Mines Development Karachi: job id ', @a08)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a08, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @mn1 AND s.`subject` IN ('Mining Engineering & Geology') AND @a08 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a08 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a08, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a08 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a08 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a08, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a08 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a08 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Mining Engineering & Geology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a08), `prep_ready` = 1 WHERE `id` = @a08;

-- AD (Technical) Coal Mines Development Jamshoro
SET @a09 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-director-technical-coal-mines-development-jamshoro-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@a09 IS NULL, 'NOT FOUND: AD (Technical) Coal Mines Development Jamshoro', CONCAT('AD (Technical) Coal Mines Development Jamshoro: job id ', @a09)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a09, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @mn1 AND s.`subject` IN ('Mining Engineering & Geology') AND @a09 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a09 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a09, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a09 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a09 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a09, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a09 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a09 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Mining Engineering & Geology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a09), `prep_ready` = 1 WHERE `id` = @a09;

-- Technical Officer (Energy Dept)
SET @a10 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-technical-officer-energy-dept-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@a10 IS NULL, 'NOT FOUND: Technical Officer (Energy Dept)', CONCAT('Technical Officer (Energy Dept): job id ', @a10)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a10, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @mn1 AND s.`subject` IN ('Mining Engineering & Geology') AND @a10 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a10 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a10, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @senr AND s.`subject` IN ('Energy & Fuels') AND @a10 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a10 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a10, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a10 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a10 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a10, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a10 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a10 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Mining Engineering & Geology", "Energy & Fuels", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a10), `prep_ready` = 1 WHERE `id` = @a10;

-- Stenographer (Coal Mines Karachi)
SET @a11 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-stenographer-coal-mines-karachi-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a11 IS NULL, 'NOT FOUND: Stenographer (Coal Mines Karachi)', CONCAT('Stenographer (Coal Mines Karachi): job id ', @a11)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a11, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a11 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a11 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a11, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a11 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a11 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a11, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a11 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a11 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a11), `prep_ready` = 1 WHERE `id` = @a11;

-- Stenographer (Power Development Sindh)
SET @a12 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-stenographer-power-development-sindh-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a12 IS NULL, 'NOT FOUND: Stenographer (Power Development Sindh)', CONCAT('Stenographer (Power Development Sindh): job id ', @a12)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a12, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a12 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a12 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a12, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a12 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a12 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a12, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a12 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a12 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a12), `prep_ready` = 1 WHERE `id` = @a12;

-- Assistant (Coal Mines Karachi)
SET @a13 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-coal-mines-karachi-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a13 IS NULL, 'NOT FOUND: Assistant (Coal Mines Karachi)', CONCAT('Assistant (Coal Mines Karachi): job id ', @a13)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a13, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a13 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a13 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a13, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a13 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a13 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a13, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a13 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a13 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a13), `prep_ready` = 1 WHERE `id` = @a13;

-- Assistant (Coal Mines Development Karachi)
SET @a14 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-coal-mines-development-karachi-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a14 IS NULL, 'NOT FOUND: Assistant (Coal Mines Development Karachi)', CONCAT('Assistant (Coal Mines Development Karachi): job id ', @a14)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a14, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a14 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a14 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a14, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a14 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a14 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a14, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a14 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a14 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a14), `prep_ready` = 1 WHERE `id` = @a14;

-- Assistant (Power Development Sindh)
SET @a15 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-power-development-sindh-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a15 IS NULL, 'NOT FOUND: Assistant (Power Development Sindh)', CONCAT('Assistant (Power Development Sindh): job id ', @a15)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a15, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a15 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a15 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a15, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a15 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a15 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a15, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a15 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a15 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a15), `prep_ready` = 1 WHERE `id` = @a15;

-- Assistant (Electric Inspectorate Karachi Region-I)
SET @a16 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-electric-inspectorate-karachi-region-i-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a16 IS NULL, 'NOT FOUND: Assistant (Electric Inspectorate Karachi Region-I)', CONCAT('Assistant (Electric Inspectorate Karachi Region-I): job id ', @a16)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a16, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a16 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a16 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a16, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a16 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a16 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a16, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a16 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a16 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a16), `prep_ready` = 1 WHERE `id` = @a16;

-- Assistant (Electric Inspectorate Karachi Region-II)
SET @a17 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-electric-inspectorate-karachi-region-ii-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a17 IS NULL, 'NOT FOUND: Assistant (Electric Inspectorate Karachi Region-II)', CONCAT('Assistant (Electric Inspectorate Karachi Region-II): job id ', @a17)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a17, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a17 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a17 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a17, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a17 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a17 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a17, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a17 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a17 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a17), `prep_ready` = 1 WHERE `id` = @a17;

-- Assistant (Electric Inspectorate Hyderabad)
SET @a18 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-electric-inspectorate-hyderabad-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a18 IS NULL, 'NOT FOUND: Assistant (Electric Inspectorate Hyderabad)', CONCAT('Assistant (Electric Inspectorate Hyderabad): job id ', @a18)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a18, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a18 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a18 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a18, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a18 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a18 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a18, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a18 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a18 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a18), `prep_ready` = 1 WHERE `id` = @a18;

-- Assistant (Electric Inspectorate Sukkur)
SET @a19 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-electric-inspectorate-sukkur-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a19 IS NULL, 'NOT FOUND: Assistant (Electric Inspectorate Sukkur)', CONCAT('Assistant (Electric Inspectorate Sukkur): job id ', @a19)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a19, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a19 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a19 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a19, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a19 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a19 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a19, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a19 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a19 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a19), `prep_ready` = 1 WHERE `id` = @a19;

-- Assistant (Electric Inspectorate Mirpurkhas)
SET @a20 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-electric-inspectorate-mirpurkhas-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a20 IS NULL, 'NOT FOUND: Assistant (Electric Inspectorate Mirpurkhas)', CONCAT('Assistant (Electric Inspectorate Mirpurkhas): job id ', @a20)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a20, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a20 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a20 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a20, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a20 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a20 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a20, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a20 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a20 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a20), `prep_ready` = 1 WHERE `id` = @a20;

-- Assistant (Village Electrification Hyderabad)
SET @a21 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-village-electrification-hyderabad-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a21 IS NULL, 'NOT FOUND: Assistant (Village Electrification Hyderabad)', CONCAT('Assistant (Village Electrification Hyderabad): job id ', @a21)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a21, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a21 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a21 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a21, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a21 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a21 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a21, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a21 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a21 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a21), `prep_ready` = 1 WHERE `id` = @a21;

-- Assistant (Alternative Energy Karachi)
SET @a22 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-alternative-energy-karachi-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a22 IS NULL, 'NOT FOUND: Assistant (Alternative Energy Karachi)', CONCAT('Assistant (Alternative Energy Karachi): job id ', @a22)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a22, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a22 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a22 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a22, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a22 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a22 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a22, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a22 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a22 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a22), `prep_ready` = 1 WHERE `id` = @a22;

-- Assistant (Forest & Wildlife)
SET @a23 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-forest-and-wildlife-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a23 IS NULL, 'NOT FOUND: Assistant (Forest & Wildlife)', CONCAT('Assistant (Forest & Wildlife): job id ', @a23)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a23, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @aps AND s.`subject` IN ('Office Practice & Secretarial') AND @a23 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a23 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a23, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a23 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a23 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a23, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge', 'Basic Mathematics') AND @a23 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a23 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Office Practice & Secretarial", "Sindh General Knowledge", "English", "General Knowledge", "Basic Mathematics"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a23), `prep_ready` = 1 WHERE `id` = @a23;

-- Assistant Conservator (Marine)
SET @a24 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-conservator-marine-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@a24 IS NULL, 'NOT FOUND: Assistant Conservator (Marine)', CONCAT('Assistant Conservator (Marine): job id ', @a24)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a24, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @wl1 AND s.`subject` IN ('Wildlife & Forestry') AND @a24 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a24 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a24, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @senv AND s.`subject` IN ('Environmental Science') AND @a24 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a24 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a24, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a24 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a24 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a24, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a24 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a24 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Wildlife & Forestry", "Environmental Science", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a24), `prep_ready` = 1 WHERE `id` = @a24;

-- Assistant Director (Forest & Wildlife)
SET @a25 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-assistant-director-forest-and-wildlife-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@a25 IS NULL, 'NOT FOUND: Assistant Director (Forest & Wildlife)', CONCAT('Assistant Director (Forest & Wildlife): job id ', @a25)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a25, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @wl1 AND s.`subject` IN ('Wildlife & Forestry') AND @a25 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a25 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a25, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Biology') AND @a25 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a25 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a25, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a25 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a25 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a25, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a25 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a25 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Wildlife & Forestry", "Biology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a25), `prep_ready` = 1 WHERE `id` = @a25;

-- Wildlife Veterinarian Officer
SET @a26 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-wildlife-veterinarian-officer-bps-17-jobs-2026' LIMIT 1);
SELECT IF(@a26 IS NULL, 'NOT FOUND: Wildlife Veterinarian Officer', CONCAT('Wildlife Veterinarian Officer: job id ', @a26)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a26, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @wl1 AND s.`subject` IN ('Wildlife & Forestry') AND @a26 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a26 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a26, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Biology') AND @a26 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a26 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a26, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a26 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a26 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a26, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a26 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a26 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Wildlife & Forestry", "Biology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a26), `prep_ready` = 1 WHERE `id` = @a26;

-- Wildlife Ranger
SET @a27 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-wildlife-ranger-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a27 IS NULL, 'NOT FOUND: Wildlife Ranger', CONCAT('Wildlife Ranger: job id ', @a27)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a27, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @wl1 AND s.`subject` IN ('Wildlife & Forestry') AND @a27 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a27 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a27, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Biology') AND @a27 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a27 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a27, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a27 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a27 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a27, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a27 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a27 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Wildlife & Forestry", "Biology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a27), `prep_ready` = 1 WHERE `id` = @a27;

-- Curator for Museum
SET @a28 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-curator-for-museum-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a28 IS NULL, 'NOT FOUND: Curator for Museum', CONCAT('Curator for Museum: job id ', @a28)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a28, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @wl1 AND s.`subject` IN ('Wildlife & Forestry') AND @a28 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a28 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a28, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Biology') AND @a28 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a28 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a28, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a28 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a28 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a28, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a28 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a28 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Wildlife & Forestry", "Biology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a28), `prep_ready` = 1 WHERE `id` = @a28;

-- Taxidermist
SET @a29 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-taxidermist-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a29 IS NULL, 'NOT FOUND: Taxidermist', CONCAT('Taxidermist: job id ', @a29)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a29, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @wl1 AND s.`subject` IN ('Wildlife & Forestry') AND @a29 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a29 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a29, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @setm AND s.`subject` IN ('Biology') AND @a29 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a29 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a29, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a29 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a29 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a29, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a29 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a29 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Wildlife & Forestry", "Biology", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a29), `prep_ready` = 1 WHERE `id` = @a29;

-- Wildlife Digital Photographer
SET @a30 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-wildlife-digital-photographer-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a30 IS NULL, 'NOT FOUND: Wildlife Digital Photographer', CONCAT('Wildlife Digital Photographer: job id ', @a30)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a30, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @wl1 AND s.`subject` IN ('Wildlife & Forestry') AND @a30 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a30 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a30, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a30 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a30 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a30, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a30 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a30 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Wildlife & Forestry", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a30), `prep_ready` = 1 WHERE `id` = @a30;

-- Library Officer (Forest & Wildlife)
SET @a31 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-library-officer-forest-and-wildlife-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a31 IS NULL, 'NOT FOUND: Library Officer (Forest & Wildlife)', CONCAT('Library Officer (Forest & Wildlife): job id ', @a31)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a31, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @slib AND s.`subject` IN ('Library Science') AND @a31 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a31 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a31, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a31 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a31 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a31, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a31 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a31 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Library Science", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a31), `prep_ready` = 1 WHERE `id` = @a31;

-- Accountant (Forest & Wildlife)
SET @a32 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-accountant-forest-and-wildlife-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a32 IS NULL, 'NOT FOUND: Accountant (Forest & Wildlife)', CONCAT('Accountant (Forest & Wildlife): job id ', @a32)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a32, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('Accounting & Auditing', 'English', 'General Knowledge') AND @a32 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a32 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a32, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a32 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a32 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Accounting & Auditing", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a32), `prep_ready` = 1 WHERE `id` = @a32;

-- Boiler Inspector
SET @a33 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'spsc-boiler-inspector-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@a33 IS NULL, 'NOT FOUND: Boiler Inspector', CONCAT('Boiler Inspector: job id ', @a33)) AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a33, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sme AND s.`subject` IN ('Mechanical Engineering') AND @a33 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a33 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a33, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @sg1 AND s.`subject` IN ('Sindh General Knowledge') AND @a33 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a33 AND x.`question` = s.`question`);
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`)
SELECT @a33, s.`question`, s.`options`, s.`correct`, s.`subject`, s.`difficulty`, s.`explanation`, NOW(), NOW()
FROM `mcqs` s WHERE s.`job_posting_id` = @cga AND s.`subject` IN ('English', 'General Knowledge') AND @a33 IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `mcqs` x WHERE x.`job_posting_id` = @a33 AND x.`question` = s.`question`);
UPDATE `job_postings` SET `subjects` = '["Mechanical Engineering", "Sindh General Knowledge", "English", "General Knowledge"]', `mcq_count` = (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @a33), `prep_ready` = 1 WHERE `id` = @a33;


-- Step 3: recalculate MCQ counts for every job
UPDATE `job_postings` j SET j.`mcq_count` = (SELECT COUNT(*) FROM `mcqs` m WHERE m.`job_posting_id` = j.`id`);
UPDATE `job_postings` SET `prep_ready` = 1 WHERE `mcq_count` > 0;

-- Jobs that still have no MCQs (should be empty, except jobs without a prepared set)
SELECT `id`, `title`, `commission`, `mcq_count` FROM `job_postings` WHERE `mcq_count` = 0 ORDER BY `id`;
