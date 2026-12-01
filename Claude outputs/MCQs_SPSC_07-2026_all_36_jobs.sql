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
