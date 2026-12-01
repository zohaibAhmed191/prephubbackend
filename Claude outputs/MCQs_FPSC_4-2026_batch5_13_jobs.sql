-- MCQs for FPSC Consolidated Advertisement 4/2026, batch 5: 13 jobs, 1,200 MCQs each.
-- New in this file: Agriculture (300), Library Science (300).
-- Run the whole file ONCE. Requires MCQs already imported for: Senior Auditor CGA, Inspector Inland Revenue, MIS Officer FBR, APS AGP, SET Male, Demonstrator, Asst Executive Engineer, Asst Mechanical Engineer, Asst Signal/Telecom Engineer, AD Legal, Statistical Officer.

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
SELECT IF(@has_new > 0, 'WARNING: Agriculture already added - this file was run before', 'Adding 300 Agriculture MCQs') AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`) VALUES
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

-- Assistant Librarian (Federal Medical College): new MCQ set(s)
SET @lib1 := (SELECT `id` FROM `job_postings` WHERE `slug` = 'fpsc-assistant-librarian-bps-16-jobs-2026' LIMIT 1);
SELECT IF(@lib1 IS NULL, 'NOT FOUND: Assistant Librarian (Federal Medical College)', CONCAT('Assistant Librarian (Federal Medical College): job id ', @lib1)) AS status;
SET @has_new := (SELECT COUNT(*) FROM `mcqs` WHERE `job_posting_id` = @lib1 AND `subject` = 'Library Science');
SELECT IF(@has_new > 0, 'WARNING: Library Science already added - this file was run before', 'Adding 300 Library Science MCQs') AS status;
INSERT INTO `mcqs` (`job_posting_id`, `question`, `options`, `correct`, `subject`, `difficulty`, `explanation`, `created_at`, `updated_at`) VALUES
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
