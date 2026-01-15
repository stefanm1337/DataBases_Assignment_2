CREATE DATABASE IF NOT EXISTS historical_stem;
USE historical_stem;

-- Drop in dependency order
DROP TRIGGER IF EXISTS trg_event_requirements_before_update;
DROP TABLE IF EXISTS booking;
DROP TABLE IF EXISTS attendee;
DROP TABLE IF EXISTS ticket_type;
DROP TABLE IF EXISTS event_topic;
DROP TABLE IF EXISTS event_speaker;
DROP TABLE IF EXISTS event_room;
DROP TABLE IF EXISTS event;
DROP TABLE IF EXISTS speaker;
DROP TABLE IF EXISTS room;
DROP TABLE IF EXISTS room_type;
DROP TABLE IF EXISTS person_event;
DROP TABLE IF EXISTS person_field;
DROP TABLE IF EXISTS person;
DROP TABLE IF EXISTS field;
DROP TABLE IF EXISTS country;

-- Core normalized tables

CREATE TABLE country (
  country_id INT AUTO_INCREMENT PRIMARY KEY,
  country_name VARCHAR(191) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE field (
  field_id INT AUTO_INCREMENT PRIMARY KEY,
  field_name VARCHAR(191) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE person (
  person_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  birth_year INT NULL,
  death_year INT NULL,
  country_id INT NULL,
  bio TEXT NULL,
  CONSTRAINT fk_person_country FOREIGN KEY (country_id) REFERENCES country(country_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE person_field (
  person_id INT NOT NULL,
  field_id INT NOT NULL,
  PRIMARY KEY (person_id, field_id),
  CONSTRAINT fk_pf_person FOREIGN KEY (person_id) REFERENCES person(person_id),
  CONSTRAINT fk_pf_field FOREIGN KEY (field_id) REFERENCES field(field_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- Seed countries
INSERT INTO country (country_name) VALUES ('Britain');
INSERT INTO country (country_name) VALUES ('Egypt');
INSERT INTO country (country_name) VALUES ('France');
INSERT INTO country (country_name) VALUES ('Germany');
INSERT INTO country (country_name) VALUES ('Iran');
INSERT INTO country (country_name) VALUES ('Italy');
INSERT INTO country (country_name) VALUES ('Japan');
INSERT INTO country (country_name) VALUES ('Poland');
INSERT INTO country (country_name) VALUES ('Russia');
INSERT INTO country (country_name) VALUES ('Serbia');
INSERT INTO country (country_name) VALUES ('Sweden');
INSERT INTO country (country_name) VALUES ('USA');

-- Seed fields
INSERT INTO field (field_name) VALUES ('and medicine');
INSERT INTO field (field_name) VALUES ('astronomy');
INSERT INTO field (field_name) VALUES ('biology');
INSERT INTO field (field_name) VALUES ('chemistry');
INSERT INTO field (field_name) VALUES ('computing');
INSERT INTO field (field_name) VALUES ('engineer');
INSERT INTO field (field_name) VALUES ('mathematician');
INSERT INTO field (field_name) VALUES ('mathematics');
INSERT INTO field (field_name) VALUES ('mathmatics');
INSERT INTO field (field_name) VALUES ('physicist');
INSERT INTO field (field_name) VALUES ('physics');

-- Seed persons
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Augusta Ada King (Lovelace)', 1815, 1852, (SELECT country_id FROM country WHERE country_name = 'Britain'), 'Augusta Ada King, Countess of Lovelace, was a British mathematician and computer scientist accredited with the first published computer algorithm. She also suggested that it would be possible for Computers to do more than simple calculations,perhaps even write music.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Mary Cartwright', 1900, 1998, (SELECT country_id FROM country WHERE country_name = 'Britain'), 'In 1936 Mary Cartwrigt became direct of studies in Mathematics at GgirtonCollege, Cambridge. Working with Littlewood, and found solutions to problems differential equations that emerged when modelling radio and RADAR signals.These observations would later contribute to Chaos Theory.She was the first woman: to receive the Sylvester Medal, to serve on the Council of the Royal Society, to be President of the Mathematical Association, and to be President of the London Mathematical Society.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Rosalind Franklin', 1920, 1958, (SELECT country_id FROM country WHERE country_name = 'Britain'), 'Rosalind Franklin graduated from the University of Cambridge in 1492, with a degree in Natural Sciences. In 1942 she worked for The British Coal Utilisation Research Association (BCURA) where she discovered the link between the molecular structure of various types of coal and their physical properties, thus improving selection process for types of coal (i.e. for fuel and gas masks).She was later awarded a PhD from Cambridge for this work. Her work on coal included the refining of X-ray crystallography techniques that she later applied to DNA, identifying 2 types of DNA and noting the helix like structure of one of them in 1951, 2 years before Watson and Crick started work on their Double Helix Model.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Hertha Ayrton', 1854, 1923, (SELECT country_id FROM country WHERE country_name = 'Britain'), 'In 1899 Hertha Ayrton became the first woman to present her own paper in front of the Institution of Electrical Engineers (IEE) onthe interaction of oxygen and carbon rods in arc lighting, shortly after becoming the first female member of the IEE.In 1901 the Royal Society refused to let her read her follow up paper ''''The Mechanism of the Electric Arc'''', instead being presented by John Perry. Similarly, in Cambridge she passed the Mathematical Tripos exambut was not allowed to be awarded a degree, as shewas a woman.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Dorothy Hodgkin', 1910, 1994, (SELECT country_id FROM country WHERE country_name = 'Britain'), 'Dorothy Hodgkin was the third woman to win a Noble prize in Chemistry (previous two being Maria Skłodowska-Curie in 1911 and Irène Joliot-Curie in 1935) for her determinations by X-ray techniques of the structures of important biochemical substances. She confirmed the structure of penicillin and discovered the structures of Vitamin B12 and Insulin. She was aFellow of the Royal Society and President of the International Union of Crystallography.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Hypatia Alexandria', 360, 415, (SELECT country_id FROM country WHERE country_name = 'Egypt'), 'Hypatia is the earliest female mathematician whose life is reasonably well documented. She was born between 350 and 370 AD and lived her life in Hellenised Egypt. She was regarded as the leading mathematician and astronomer in the known world during her lifetime, and taught many of the leading philosophers and mathematicians in the Greek Empire. She continued her father''''s work in preserving older Greek science texts and updating many of them by correcting mathematical models. She is also the last attested member of the Alexandrian Museum. Her commentaries on Greek scientific works would be used by Scientists, including Ibn Sina, Al-Kindi, Al-Farabi, and Abu al-Wafa'' Buzjani during the Abbasid Empire.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Émilie du Châtelet', 1706, 1749, (SELECT country_id FROM country WHERE country_name = 'France'), 'Known as much for her Philosophy as for her science, Émilie du Châtelet was one of the key figures in theFrench Enlightenment. Widely known for her translation into French of Isaac Newton''''s Principia (still used as the standard French translation and seen by many as the completion of the scientific revolution), her commentary on the work included notion of conservation of energy derived from the principles of mechanics Newton set forth. She advocated that energy was distinct from momentum and established the basis for Kinetic Energy, which was later formalised by Leonhard Euler and Joseph-Louis Lagrange. In other work she predicted infrared rational and the nature of light.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Marie-Sophie Germain', 1776, 1831, (SELECT country_id FROM country WHERE country_name = 'France'), 'Marie-Sophie was a French Mathematician. She began a correspondence with Adrien-Marie Legendre under the pseudonym male M Le Blanc, fearful of the attitude to society to female scientists. Legendre was impressed with Marie-Sophie''s work and requested a meeting, in which she relieved herself as a woman. Legendre became her mentor, later citing her work on Number Theoryas "very ingenious".She later corresponded with Carl Friedrich Gauss, again under a male pseudonym. After finding out her true identity, Gauss wrote about Marie-Sophie that she was of noble courage, extraordinary talent and superior genius, recommending her for an honorary degree for her work. Marie-Sophie made significant contributions to number theory, Fermat''s last theorem and elasticity theory.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Irène Joliot-Curie', 1897, 1956, (SELECT country_id FROM country WHERE country_name = 'France'), 'Irène Joliot-Curie, daughter of Marie Curie, won the Noble Prize in Chemistry for the discovery of artificial radioactivity.Alongside her husband, she identified the positron and neutron, discovered an the accurate weight of the neutron, and pioneered the work into nuclear fission. She worked on France''s first nuclear reactor.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Yvonne Choquet-Bruhat', 1923, NULL, (SELECT country_id FROM country WHERE country_name = 'France'), 'Yvonne Choquet-Bruhat was a French mathematician and physicist. She worked with Albert Einstein and proved the local existence and uniqueness of the vacuum Einstein equations, which began the field of study in dynamics in General Relativity. She showed that there were solutions to the Yang-Mills, Higgs, and Spinor Field Equations in 3+1 Dimensions, and pioneered the work on supergravity which is integral to 11 Dimensional models of the universe.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Emmy Noether', 1882, 1935, (SELECT country_id FROM country WHERE country_name = 'Germany'), 'Described as ''''the most significant creative mathematical genius thus far produced'''' by Albert Einstein. Emmy Noether was a mathematician whose work showing how the laws of conservation were derived from the laws of symmetry solved a problem withEinstein’s maths in the theory of relativity. She created the theoretical groundwork for the Standard Model of Particle Physics. Born 1882 in Germany, Noether died in 1935 aged 53.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Ida Noddack', 1896, 1978, (SELECT country_id FROM country WHERE country_name = 'Germany'), 'Nominated 3 times for a Nobel prize in Chemistry (1933, 1935, and 1937) for the discovery of rhenium and masurium, Ida Noddack was a German physicist and Chemist. Her work investigating and refutingEnrico Fermi''s chemical proofs in 1934, instead stating that the breakdown of elements into non-neighbouring elements. While her work was dismissed at the time, work by Irène Joliot-Curie, Frédéric Joliot-Curie and Pavle Savić, and later byOtto Hahn and Fritz Strassmann, showed her hypothesis to be correct, leading to the discovery of nuclear fission.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Maria Goeppert Mayer', 1906, 1972, (SELECT country_id FROM country WHERE country_name = 'Germany'), 'Maria Goeppert Mayer was a German theoretical physicist that worked on the Manhattan Project with Edward Teller. Her doctoral work looked at the possibility of two-photon absorption by atoms, the standard unit of which is now named after her. She was awarded a Noble Prize in Physics for her model on the structure of nuclear shells, a prize she shared with Johannes Hans Daniel Jensen and Eugene Wigner.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Maria Gaetana Agnesi', 1718, 1799, (SELECT country_id FROM country WHERE country_name = 'Italy'), 'Maria Agnesi was the first woman to publish an original mathematics book in her own name, others having previously done commentaries correcting previous work, and the first woman appoints as a mathematics professor at a university in 1750, a role she was given by Pope Benedict XIV.Her book Analytical Institutions for the Use of Italian Youth was regarded as the best introduction to Euler, covering both differential and integral calculus.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Fumiko Yonezawa', 1938, 2019, (SELECT country_id FROM country WHERE country_name = 'Japan'), 'Fumiko Yonezawa was a Japanese theoretical physicist. She created computer visualisation of the amorphous structures of semiconductors and liquid metals. In 1996 she became the first female President of the Physics Society of Japan, and was awarded the Saruhasi Prize and a L''Oréal-UNESCO Award for Women in Science.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Marie Skłodowska Curie', 1867, 1934, (SELECT country_id FROM country WHERE country_name = 'Poland'), 'Marie Curie was the first woman to win a Noble Prize (1903), and one of only 4 people to win two Noble prizes. Born In Poland, Marie moved to Paris for an undergraduate degree inphysics, chemistry, and mathematics, later doing a PhD. Marie established the foundation for our current Theory of Radioactivity. She discovered two new elements (Radium and Polonium) and pioneered work into radiotheopy for cancer. She was overlooked by the Royal Swedish Academy of Sciences for the Nobel Prize in Physics, initially naming only her husband Pierre Curie and fellow physicist Henri Becquerel. Magnus Goesta Mittag-Leffler, a committee member, notified Pierre of Maire not being on the nomination paper. Pierre complained to the commiette and had Marie added to the nomination papers.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Julia Lermontova', 1846, 1919, (SELECT country_id FROM country WHERE country_name = 'Russia'), 'Julia Lermontova was a Russian chemist. She is known as the first Russian female doctor in chemistry, and the third woman to have been given a doctorate in Europe. She studied at the Universities of Heidelberg and Berlin before she received her doctorate by the University of Göttingen in 1874. She was inducted to the Russian Chemical Society in 1875. Her research included work on2-methyl-2-butenoic acid, she was the first woman to work in the field of oil research where she developed a device for the continuous distillation of petroleum, she worked on a new method of synthesizing hydrocarbons later used in the production of motor fuels.This process is now known as theButlerov–Eltekov–Lermontova''''s reaction. When Eltekov presented the work at the 1878 coference of te Russiann Cheical Society, Butlerov made the attendees aware of Julia''s work on the project.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Mileva Marić', 1875, 1948, (SELECT country_id FROM country WHERE country_name = 'Serbia'), 'Mileva Marić Einstein was a Serbian Physicist, mathematician, and first wife of Albert Einstein.She attended Zurich Polytechnic alongside her future husband, but was denied her diploma. She is currently the subject on on-going debate on how much she worked with Einstein during 1905, a year sometimes refered to as Einstein''s Miracle year, and how much she supported his work during their marriage. In letters between them, Albert refered to ''''our'''' theory of relative motion on several occasions and there are several reports of her correcting his papers before being submitted for publication.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Sophia Brahe', 1559, 1643, (SELECT country_id FROM country WHERE country_name = 'Sweden'), 'Sophia Brahe, 1559 - 1643, was a Danish noble woman and horticulturalist with knowledge of astronomy, chemistry, and medicine. She assisted her brother Tycho Brahe with his astronomical observations. The work that Sophia aided her brother in is now seen as the basis of modern orbit predictions of the planets and solar system.Tycho and Sophia collected the most accurate measurements to date (prior to the telescope invention) of the positions of the planets with respect to time. The siblings observedSN 1572, Tycho''s Supernova, leading many to realise that the earth was not the centre of the universe. Her work was funded by Frederick The Great of Prussia, and data passed onto Johannes Kepler and lay the groundwork of Isaac Newton.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Maria Christina Bruhn', 1732, 1808, (SELECT country_id FROM country WHERE country_name = 'Sweden'), 'In 1773 Maria Christina Bruhn entered a competition, commissioned by the Swedish Army and King Gustav III, into the creation of moister- and fire-proof storage canisters for artillery shells. During the 1774 testing, all prototypes were rejected as non-suitable. Maria reported her work to the Royal Swedish Academy of Sciences(KVA) and applied to various types of cardboard. She continued testing canisters with the Swedish Cadet Force until 1780. In 1783 she was informed that her work had been claimed by a Major Wagenfelt, who had attended the 1774 test. Supported by Captain Adolf Fredrik Lindfeldt, the KVA, and the Swedish King''s Council, Bruhn petitioned the Swedish College of War and in 1786 they awarded her the prize and recognition for inventing safe canisters.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Grace Hopper', 1906, 1992, (SELECT country_id FROM country WHERE country_name = 'USA'), 'Grace Hopper was an American computer scientist and United States Navy rear admiral. One of the first programmers of the Harvard Mark I computer, she was a pioneer of computer programming who invented one of the first linkers. She popularized the idea of machine-independent programming languages, which led to the development of COBOL, an early high-level programming language based on her idea that code could be written in English words. Prior to joining the Navy, Hopper earned a Ph.D. in mathematics from Yale University and was a professor of mathematics at Vassar College.Hopper was awarded 40 honorary degrees. She is often accredited with the popularising of the term "debugging" in regards to computers, and has a Arleigh Burke-class guided-missile destroyer named after her.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Stephanie Kwolek', 1923, 2014, (SELECT country_id FROM country WHERE country_name = 'USA'), 'Stephanie Kwolek worked for the DuPont company between 1946 and 1986, where she discovered the first synthetic fibre of exceptional strength and stiffness named poly-paraphenylene terephthalamide, more commonly known as Kevlar. She became the first woman to win the Lavoisier Medal,she was also awarded the Chemical Pioneer Award from the American Institute of Chemists, and an Award for Creative Invention from the American Chemical Society.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Katherine Johnson', 1918, 2020, (SELECT country_id FROM country WHERE country_name = 'USA'), 'Katherine Johnson is an American mathematician whose calculations of orbital mechanics as a NASA employee were critical to the success of the first and subsequent U.S. crewed spaceflights. She was involved in the Mercury project,America''''s manned space flight program, and the rendezvous paths for the Apollo Lunar Module and command module for the moon landings.She was one of only three black students to integrate West Virginia’s graduate schools.She worked for NASA from 1953 – 1986. Katerine was later awarded 6 honorary doctorates for her work on the mathematics of space flight.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Mary Jackson', 1921, 1944, (SELECT country_id FROM country WHERE country_name = 'USA'), 'Mary Jackson was an American mathematician and aerospace engineer at the National Advisory Committee for Aeronautics, which in 1958 was succeeded by the National Aeronautics and Space Administration (NASA).Jackson worked as an engineer in several NASA divisions: the Compressibility Research Division, Full-Scale Research Division, High-Speed Aerodynamics Division, and the Subsonic-Transonic Aerodynamics Division. She is a named author on 12 technical papers for NACA and NASA. Her work on theaerodynamics of aircraft atsupersonic speeds improved the performance of US planes and assisted in the design of the US spacecraft.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Sofya Kovalevskaya', 1850, 1891, (SELECT country_id FROM country WHERE country_name = 'Russia'), 'Sofya was the first woman to gain a modern Doctorate, with her dissertation covering partial differential equations, the dynamics of Saturn''''s rings, and on elliptic integrals.She provided the full results forlocal existence and uniqueness for analytic partial differential equations associated with Cauchy initial value problems, now known as the Cauchy–Kovalevskaya theorem, after a special case was shown by Augustin Cauchy 30 years before. In 1889 Sofya was appointed as a full Possessor, the first woman to be appointed to such a position.');
INSERT INTO person (name, birth_year, death_year, country_id, bio) VALUES ('Maryam Mirzakhani', 1977, 2017, (SELECT country_id FROM country WHERE country_name = 'Iran'), 'In 2014, Maryam Mirzakhani became the first woman and first Iranian to win the Fields Medal, an award given to the top 2 - 4 mathematicians under 40 worldwide. The committee cited her work on the dynamics and geometry of Riemann surfaces and their moduli spaces. She was also the first Iranian woman to receive a gold medal in the International Mathematical Olympiad, getting a second gold medal in the following year. Her PhD work on Geodesics solved an open problem in The Theory of Relativity.');

-- Seed person-field links
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Augusta Ada King (Lovelace)'),(SELECT field_id FROM field WHERE field_name = 'mathematics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Augusta Ada King (Lovelace)'),(SELECT field_id FROM field WHERE field_name = 'computing'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Mary Cartwright'),(SELECT field_id FROM field WHERE field_name = 'mathematics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Rosalind Franklin'),(SELECT field_id FROM field WHERE field_name = 'biology'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Rosalind Franklin'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Hertha Ayrton'),(SELECT field_id FROM field WHERE field_name = 'engineer'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Hertha Ayrton'),(SELECT field_id FROM field WHERE field_name = 'mathematician'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Hertha Ayrton'),(SELECT field_id FROM field WHERE field_name = 'physicist'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Dorothy Hodgkin'),(SELECT field_id FROM field WHERE field_name = 'biology'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Dorothy Hodgkin'),(SELECT field_id FROM field WHERE field_name = 'chemistry'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Hypatia Alexandria'),(SELECT field_id FROM field WHERE field_name = 'mathematics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Hypatia Alexandria'),(SELECT field_id FROM field WHERE field_name = 'astronomy'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Émilie du Châtelet'),(SELECT field_id FROM field WHERE field_name = 'mathematics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Émilie du Châtelet'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Marie-Sophie Germain'),(SELECT field_id FROM field WHERE field_name = 'mathematics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Marie-Sophie Germain'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Irène Joliot-Curie'),(SELECT field_id FROM field WHERE field_name = 'chemistry'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Irène Joliot-Curie'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Yvonne Choquet-Bruhat'),(SELECT field_id FROM field WHERE field_name = 'mathematics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Yvonne Choquet-Bruhat'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Emmy Noether'),(SELECT field_id FROM field WHERE field_name = 'mathematics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Emmy Noether'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Ida Noddack'),(SELECT field_id FROM field WHERE field_name = 'chemistry'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Ida Noddack'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Goeppert Mayer'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Gaetana Agnesi'),(SELECT field_id FROM field WHERE field_name = 'mathematics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Fumiko Yonezawa'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Fumiko Yonezawa'),(SELECT field_id FROM field WHERE field_name = 'computing'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Marie Skłodowska Curie'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Marie Skłodowska Curie'),(SELECT field_id FROM field WHERE field_name = 'chemistry'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Julia Lermontova'),(SELECT field_id FROM field WHERE field_name = 'chemistry'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Mileva Marić'),(SELECT field_id FROM field WHERE field_name = 'mathematics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Mileva Marić'),(SELECT field_id FROM field WHERE field_name = 'physics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Sophia Brahe'),(SELECT field_id FROM field WHERE field_name = 'astronomy'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Sophia Brahe'),(SELECT field_id FROM field WHERE field_name = 'chemistry'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Sophia Brahe'),(SELECT field_id FROM field WHERE field_name = 'and medicine'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Christina Bruhn'),(SELECT field_id FROM field WHERE field_name = 'chemistry'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Grace Hopper'),(SELECT field_id FROM field WHERE field_name = 'computing'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Stephanie Kwolek'),(SELECT field_id FROM field WHERE field_name = 'chemistry'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Katherine Johnson'),(SELECT field_id FROM field WHERE field_name = 'mathmatics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Mary Jackson'),(SELECT field_id FROM field WHERE field_name = 'mathmatics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Sofya Kovalevskaya'),(SELECT field_id FROM field WHERE field_name = 'mathmatics'));
INSERT INTO person_field (person_id, field_id) VALUES ((SELECT person_id FROM person WHERE name = 'Maryam Mirzakhani'),(SELECT field_id FROM field WHERE field_name = 'mathmatics'));

-- Person involvement events extracted from bios

CREATE TABLE person_event (
  event_id INT AUTO_INCREMENT PRIMARY KEY,
  person_id INT NOT NULL,
  event_year INT NULL,
  event_text VARCHAR(500) NOT NULL,
  source_sentence TEXT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_pe_person FOREIGN KEY (person_id) REFERENCES person(person_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Augusta Ada King (Lovelace)'), NULL, 'Augusta Ada King, Countess of Lovelace, was a British mathematician and computer scientist accredited with the first published computer algorithm.', 'Augusta Ada King, Countess of Lovelace, was a British mathematician and computer scientist accredited with the first published computer algorithm.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Mary Cartwright'), 1936, 'In 1936 Mary Cartwrigt became direct of studies in Mathematics at GgirtonCollege, Cambridge.', 'In 1936 Mary Cartwrigt became direct of studies in Mathematics at GgirtonCollege, Cambridge.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Mary Cartwright'), NULL, 'Working with Littlewood, and found solutions to problems differential equations that emerged when modelling radio and RADAR signals.These observations would later contribute to Chaos Theory.She was the first woman: to receive the Sylvester Medal, to serve on the Council of the Royal Society, to be President of the Mathematical Association, and to be President of the London Mathematical Society.', 'Working with Littlewood, and found solutions to problems differential equations that emerged when modelling radio and RADAR signals.These observations would later contribute to Chaos Theory.She was the first woman: to receive the Sylvester Medal, to serve on the Council of the Royal Society, to be President of the Mathematical Association, and to be President of the London Mathematical Society.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Rosalind Franklin'), 1492, 'Rosalind Franklin graduated from the University of Cambridge in 1492, with a degree in Natural Sciences.', 'Rosalind Franklin graduated from the University of Cambridge in 1492, with a degree in Natural Sciences.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Rosalind Franklin'), 1942, 'In 1942 she worked for The British Coal Utilisation Research Association (BCURA) where she discovered the link between the molecular structure of various types of coal and their physical properties, thus improving selection process for types of coal (i.e.', 'In 1942 she worked for The British Coal Utilisation Research Association (BCURA) where she discovered the link between the molecular structure of various types of coal and their physical properties, thus improving selection process for types of coal (i.e.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Rosalind Franklin'), NULL, 'for fuel and gas masks).She was later awarded a PhD from Cambridge for this work.', 'for fuel and gas masks).She was later awarded a PhD from Cambridge for this work.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Rosalind Franklin'), 1951, 'Her work on coal included the refining of X-ray crystallography techniques that she later applied to DNA, identifying 2 types of DNA and noting the helix like structure of one of them in 1951, 2 years before Watson and Crick started work on their Double Helix Model.', 'Her work on coal included the refining of X-ray crystallography techniques that she later applied to DNA, identifying 2 types of DNA and noting the helix like structure of one of them in 1951, 2 years before Watson and Crick started work on their Double Helix Model.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Hertha Ayrton'), 1899, 'In 1899 Hertha Ayrton became the first woman to present her own paper in front of the Institution of Electrical Engineers (IEE) onthe interaction of oxygen and carbon rods in arc lighting, shortly after becoming the first female member of the IEE.In 1901 the Royal Society refused to let her read her follow up paper ''''The Mechanism of the Electric Arc'''', instead being presented by John Perry.', 'In 1899 Hertha Ayrton became the first woman to present her own paper in front of the Institution of Electrical Engineers (IEE) onthe interaction of oxygen and carbon rods in arc lighting, shortly after becoming the first female member of the IEE.In 1901 the Royal Society refused to let her read her follow up paper ''''The Mechanism of the Electric Arc'''', instead being presented by John Perry.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Hertha Ayrton'), NULL, 'Similarly, in Cambridge she passed the Mathematical Tripos exambut was not allowed to be awarded a degree, as shewas a woman.', 'Similarly, in Cambridge she passed the Mathematical Tripos exambut was not allowed to be awarded a degree, as shewas a woman.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Dorothy Hodgkin'), 1911, 'Dorothy Hodgkin was the third woman to win a Noble prize in Chemistry (previous two being Maria Skłodowska-Curie in 1911 and Irène Joliot-Curie in 1935) for her determinations by X-ray techniques of the structures of important biochemical substances.', 'Dorothy Hodgkin was the third woman to win a Noble prize in Chemistry (previous two being Maria Skłodowska-Curie in 1911 and Irène Joliot-Curie in 1935) for her determinations by X-ray techniques of the structures of important biochemical substances.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Dorothy Hodgkin'), NULL, 'She confirmed the structure of penicillin and discovered the structures of Vitamin B12 and Insulin.', 'She confirmed the structure of penicillin and discovered the structures of Vitamin B12 and Insulin.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Dorothy Hodgkin'), NULL, 'She was aFellow of the Royal Society and President of the International Union of Crystallography.', 'She was aFellow of the Royal Society and President of the International Union of Crystallography.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Hypatia Alexandria'), NULL, 'She continued her father''''s work in preserving older Greek science texts and updating many of them by correcting mathematical models.', 'She continued her father''''s work in preserving older Greek science texts and updating many of them by correcting mathematical models.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Marie-Sophie Germain'), NULL, 'Legendre became her mentor, later citing her work on Number Theoryas "very ingenious".She later corresponded with Carl Friedrich Gauss, again under a male pseudonym.', 'Legendre became her mentor, later citing her work on Number Theoryas "very ingenious".She later corresponded with Carl Friedrich Gauss, again under a male pseudonym.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Marie-Sophie Germain'), NULL, 'After finding out her true identity, Gauss wrote about Marie-Sophie that she was of noble courage, extraordinary talent and superior genius, recommending her for an honorary degree for her work.', 'After finding out her true identity, Gauss wrote about Marie-Sophie that she was of noble courage, extraordinary talent and superior genius, recommending her for an honorary degree for her work.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Irène Joliot-Curie'), NULL, 'Irène Joliot-Curie, daughter of Marie Curie, won the Noble Prize in Chemistry for the discovery of artificial radioactivity.Alongside her husband, she identified the positron and neutron, discovered an the accurate weight of the neutron, and pioneered the work into nuclear fission.', 'Irène Joliot-Curie, daughter of Marie Curie, won the Noble Prize in Chemistry for the discovery of artificial radioactivity.Alongside her husband, she identified the positron and neutron, discovered an the accurate weight of the neutron, and pioneered the work into nuclear fission.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Irène Joliot-Curie'), NULL, 'She worked on France''s first nuclear reactor.', 'She worked on France''s first nuclear reactor.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Yvonne Choquet-Bruhat'), NULL, 'She worked with Albert Einstein and proved the local existence and uniqueness of the vacuum Einstein equations, which began the field of study in dynamics in General Relativity.', 'She worked with Albert Einstein and proved the local existence and uniqueness of the vacuum Einstein equations, which began the field of study in dynamics in General Relativity.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Yvonne Choquet-Bruhat'), NULL, 'She showed that there were solutions to the Yang-Mills, Higgs, and Spinor Field Equations in 3+1 Dimensions, and pioneered the work on supergravity which is integral to 11 Dimensional models of the universe.', 'She showed that there were solutions to the Yang-Mills, Higgs, and Spinor Field Equations in 3+1 Dimensions, and pioneered the work on supergravity which is integral to 11 Dimensional models of the universe.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Emmy Noether'), NULL, 'She created the theoretical groundwork for the Standard Model of Particle Physics.', 'She created the theoretical groundwork for the Standard Model of Particle Physics.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Emmy Noether'), 1882, 'Born 1882 in Germany, Noether died in 1935 aged 53.', 'Born 1882 in Germany, Noether died in 1935 aged 53.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Ida Noddack'), 1933, 'Nominated 3 times for a Nobel prize in Chemistry (1933, 1935, and 1937) for the discovery of rhenium and masurium, Ida Noddack was a German physicist and Chemist.', 'Nominated 3 times for a Nobel prize in Chemistry (1933, 1935, and 1937) for the discovery of rhenium and masurium, Ida Noddack was a German physicist and Chemist.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Ida Noddack'), 1934, 'Her work investigating and refutingEnrico Fermi''s chemical proofs in 1934, instead stating that the breakdown of elements into non-neighbouring elements.', 'Her work investigating and refutingEnrico Fermi''s chemical proofs in 1934, instead stating that the breakdown of elements into non-neighbouring elements.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Goeppert Mayer'), NULL, 'Maria Goeppert Mayer was a German theoretical physicist that worked on the Manhattan Project with Edward Teller.', 'Maria Goeppert Mayer was a German theoretical physicist that worked on the Manhattan Project with Edward Teller.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Goeppert Mayer'), NULL, 'She was awarded a Noble Prize in Physics for her model on the structure of nuclear shells, a prize she shared with Johannes Hans Daniel Jensen and Eugene Wigner.', 'She was awarded a Noble Prize in Physics for her model on the structure of nuclear shells, a prize she shared with Johannes Hans Daniel Jensen and Eugene Wigner.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Gaetana Agnesi'), 1750, 'Maria Agnesi was the first woman to publish an original mathematics book in her own name, others having previously done commentaries correcting previous work, and the first woman appoints as a mathematics professor at a university in 1750, a role she was given by Pope Benedict XIV.Her book Analytical Institutions for the Use of Italian Youth was regarded as the best introduction to Euler, covering both differential and integral calculus.', 'Maria Agnesi was the first woman to publish an original mathematics book in her own name, others having previously done commentaries correcting previous work, and the first woman appoints as a mathematics professor at a university in 1750, a role she was given by Pope Benedict XIV.Her book Analytical Institutions for the Use of Italian Youth was regarded as the best introduction to Euler, covering both differential and integral calculus.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Fumiko Yonezawa'), NULL, 'She created computer visualisation of the amorphous structures of semiconductors and liquid metals.', 'She created computer visualisation of the amorphous structures of semiconductors and liquid metals.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Fumiko Yonezawa'), 1996, 'In 1996 she became the first female President of the Physics Society of Japan, and was awarded the Saruhasi Prize and a L''Oréal-UNESCO Award for Women in Science.', 'In 1996 she became the first female President of the Physics Society of Japan, and was awarded the Saruhasi Prize and a L''Oréal-UNESCO Award for Women in Science.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Marie Skłodowska Curie'), 1903, 'Marie Curie was the first woman to win a Noble Prize (1903), and one of only 4 people to win two Noble prizes.', 'Marie Curie was the first woman to win a Noble Prize (1903), and one of only 4 people to win two Noble prizes.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Marie Skłodowska Curie'), NULL, 'Born In Poland, Marie moved to Paris for an undergraduate degree inphysics, chemistry, and mathematics, later doing a PhD.', 'Born In Poland, Marie moved to Paris for an undergraduate degree inphysics, chemistry, and mathematics, later doing a PhD.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Marie Skłodowska Curie'), NULL, 'She discovered two new elements (Radium and Polonium) and pioneered work into radiotheopy for cancer.', 'She discovered two new elements (Radium and Polonium) and pioneered work into radiotheopy for cancer.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Marie Skłodowska Curie'), NULL, 'She was overlooked by the Royal Swedish Academy of Sciences for the Nobel Prize in Physics, initially naming only her husband Pierre Curie and fellow physicist Henri Becquerel.', 'She was overlooked by the Royal Swedish Academy of Sciences for the Nobel Prize in Physics, initially naming only her husband Pierre Curie and fellow physicist Henri Becquerel.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Marie Skłodowska Curie'), NULL, 'Magnus Goesta Mittag-Leffler, a committee member, notified Pierre of Maire not being on the nomination paper.', 'Magnus Goesta Mittag-Leffler, a committee member, notified Pierre of Maire not being on the nomination paper.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Marie Skłodowska Curie'), NULL, 'Pierre complained to the commiette and had Marie added to the nomination papers.', 'Pierre complained to the commiette and had Marie added to the nomination papers.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Julia Lermontova'), NULL, 'She is known as the first Russian female doctor in chemistry, and the third woman to have been given a doctorate in Europe.', 'She is known as the first Russian female doctor in chemistry, and the third woman to have been given a doctorate in Europe.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Julia Lermontova'), 1874, 'She studied at the Universities of Heidelberg and Berlin before she received her doctorate by the University of Göttingen in 1874.', 'She studied at the Universities of Heidelberg and Berlin before she received her doctorate by the University of Göttingen in 1874.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Julia Lermontova'), 1875, 'She was inducted to the Russian Chemical Society in 1875.', 'She was inducted to the Russian Chemical Society in 1875.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Julia Lermontova'), NULL, 'Her research included work on2-methyl-2-butenoic acid, she was the first woman to work in the field of oil research where she developed a device for the continuous distillation of petroleum, she worked on a new method of synthesizing hydrocarbons later used in the production of motor fuels.This process is now known as theButlerov–Eltekov–Lermontova''''s reaction.', 'Her research included work on2-methyl-2-butenoic acid, she was the first woman to work in the field of oil research where she developed a device for the continuous distillation of petroleum, she worked on a new method of synthesizing hydrocarbons later used in the production of motor fuels.This process is now known as theButlerov–Eltekov–Lermontova''''s reaction.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Julia Lermontova'), 1878, 'When Eltekov presented the work at the 1878 coference of te Russiann Cheical Society, Butlerov made the attendees aware of Julia''s work on the project.', 'When Eltekov presented the work at the 1878 coference of te Russiann Cheical Society, Butlerov made the attendees aware of Julia''s work on the project.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Mileva Marić'), NULL, 'Mileva Marić Einstein was a Serbian Physicist, mathematician, and first wife of Albert Einstein.She attended Zurich Polytechnic alongside her future husband, but was denied her diploma.', 'Mileva Marić Einstein was a Serbian Physicist, mathematician, and first wife of Albert Einstein.She attended Zurich Polytechnic alongside her future husband, but was denied her diploma.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Mileva Marić'), 1905, 'She is currently the subject on on-going debate on how much she worked with Einstein during 1905, a year sometimes refered to as Einstein''s Miracle year, and how much she supported his work during their marriage.', 'She is currently the subject on on-going debate on how much she worked with Einstein during 1905, a year sometimes refered to as Einstein''s Miracle year, and how much she supported his work during their marriage.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Sophia Brahe'), 1559, 'Sophia Brahe, 1559 - 1643, was a Danish noble woman and horticulturalist with knowledge of astronomy, chemistry, and medicine.', 'Sophia Brahe, 1559 - 1643, was a Danish noble woman and horticulturalist with knowledge of astronomy, chemistry, and medicine.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Sophia Brahe'), NULL, 'The work that Sophia aided her brother in is now seen as the basis of modern orbit predictions of the planets and solar system.Tycho and Sophia collected the most accurate measurements to date (prior to the telescope invention) of the positions of the planets with respect to time.', 'The work that Sophia aided her brother in is now seen as the basis of modern orbit predictions of the planets and solar system.Tycho and Sophia collected the most accurate measurements to date (prior to the telescope invention) of the positions of the planets with respect to time.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Sophia Brahe'), 1572, 'The siblings observedSN 1572, Tycho''s Supernova, leading many to realise that the earth was not the centre of the universe.', 'The siblings observedSN 1572, Tycho''s Supernova, leading many to realise that the earth was not the centre of the universe.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Christina Bruhn'), 1773, 'In 1773 Maria Christina Bruhn entered a competition, commissioned by the Swedish Army and King Gustav III, into the creation of moister- and fire-proof storage canisters for artillery shells.', 'In 1773 Maria Christina Bruhn entered a competition, commissioned by the Swedish Army and King Gustav III, into the creation of moister- and fire-proof storage canisters for artillery shells.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Christina Bruhn'), 1774, 'During the 1774 testing, all prototypes were rejected as non-suitable.', 'During the 1774 testing, all prototypes were rejected as non-suitable.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Christina Bruhn'), 1780, 'She continued testing canisters with the Swedish Cadet Force until 1780.', 'She continued testing canisters with the Swedish Cadet Force until 1780.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Christina Bruhn'), 1774, 'In 1783 she was informed that her work had been claimed by a Major Wagenfelt, who had attended the 1774 test.', 'In 1783 she was informed that her work had been claimed by a Major Wagenfelt, who had attended the 1774 test.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maria Christina Bruhn'), 1786, 'Supported by Captain Adolf Fredrik Lindfeldt, the KVA, and the Swedish King''s Council, Bruhn petitioned the Swedish College of War and in 1786 they awarded her the prize and recognition for inventing safe canisters.', 'Supported by Captain Adolf Fredrik Lindfeldt, the KVA, and the Swedish King''s Council, Bruhn petitioned the Swedish College of War and in 1786 they awarded her the prize and recognition for inventing safe canisters.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Grace Hopper'), NULL, 'One of the first programmers of the Harvard Mark I computer, she was a pioneer of computer programming who invented one of the first linkers.', 'One of the first programmers of the Harvard Mark I computer, she was a pioneer of computer programming who invented one of the first linkers.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Grace Hopper'), NULL, 'in mathematics from Yale University and was a professor of mathematics at Vassar College.Hopper was awarded 40 honorary degrees.', 'in mathematics from Yale University and was a professor of mathematics at Vassar College.Hopper was awarded 40 honorary degrees.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Stephanie Kwolek'), 1946, 'Stephanie Kwolek worked for the DuPont company between 1946 and 1986, where she discovered the first synthetic fibre of exceptional strength and stiffness named poly-paraphenylene terephthalamide, more commonly known as Kevlar.', 'Stephanie Kwolek worked for the DuPont company between 1946 and 1986, where she discovered the first synthetic fibre of exceptional strength and stiffness named poly-paraphenylene terephthalamide, more commonly known as Kevlar.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Stephanie Kwolek'), NULL, 'She became the first woman to win the Lavoisier Medal,she was also awarded the Chemical Pioneer Award from the American Institute of Chemists, and an Award for Creative Invention from the American Chemical Society.', 'She became the first woman to win the Lavoisier Medal,she was also awarded the Chemical Pioneer Award from the American Institute of Chemists, and an Award for Creative Invention from the American Chemical Society.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Katherine Johnson'), NULL, 'Katherine Johnson is an American mathematician whose calculations of orbital mechanics as a NASA employee were critical to the success of the first and subsequent U.S.', 'Katherine Johnson is an American mathematician whose calculations of orbital mechanics as a NASA employee were critical to the success of the first and subsequent U.S.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Katherine Johnson'), 1953, 'She was involved in the Mercury project,America''''s manned space flight program, and the rendezvous paths for the Apollo Lunar Module and command module for the moon landings.She was one of only three black students to integrate West Virginia’s graduate schools.She worked for NASA from 1953 – 1986.', 'She was involved in the Mercury project,America''''s manned space flight program, and the rendezvous paths for the Apollo Lunar Module and command module for the moon landings.She was one of only three black students to integrate West Virginia’s graduate schools.She worked for NASA from 1953 – 1986.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Katherine Johnson'), NULL, 'Katerine was later awarded 6 honorary doctorates for her work on the mathematics of space flight.', 'Katerine was later awarded 6 honorary doctorates for her work on the mathematics of space flight.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Mary Jackson'), 1958, 'Mary Jackson was an American mathematician and aerospace engineer at the National Advisory Committee for Aeronautics, which in 1958 was succeeded by the National Aeronautics and Space Administration (NASA).Jackson worked as an engineer in several NASA divisions: the Compressibility Research Division, Full-Scale Research Division, High-Speed Aerodynamics Division, and the Subsonic-Transonic Aerodynamics Division.', 'Mary Jackson was an American mathematician and aerospace engineer at the National Advisory Committee for Aeronautics, which in 1958 was succeeded by the National Aeronautics and Space Administration (NASA).Jackson worked as an engineer in several NASA divisions: the Compressibility Research Division, Full-Scale Research Division, High-Speed Aerodynamics Division, and the Subsonic-Transonic Aerodynamics Division.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Mary Jackson'), NULL, 'Her work on theaerodynamics of aircraft atsupersonic speeds improved the performance of US planes and assisted in the design of the US spacecraft.', 'Her work on theaerodynamics of aircraft atsupersonic speeds improved the performance of US planes and assisted in the design of the US spacecraft.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Sofya Kovalevskaya'), NULL, 'Sofya was the first woman to gain a modern Doctorate, with her dissertation covering partial differential equations, the dynamics of Saturn''''s rings, and on elliptic integrals.She provided the full results forlocal existence and uniqueness for analytic partial differential equations associated with Cauchy initial value problems, now known as the Cauchy–Kovalevskaya theorem, after a special case was shown by Augustin Cauchy 30 years before.', 'Sofya was the first woman to gain a modern Doctorate, with her dissertation covering partial differential equations, the dynamics of Saturn''''s rings, and on elliptic integrals.She provided the full results forlocal existence and uniqueness for analytic partial differential equations associated with Cauchy initial value problems, now known as the Cauchy–Kovalevskaya theorem, after a special case was shown by Augustin Cauchy 30 years before.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Sofya Kovalevskaya'), 1889, 'In 1889 Sofya was appointed as a full Possessor, the first woman to be appointed to such a position.', 'In 1889 Sofya was appointed as a full Possessor, the first woman to be appointed to such a position.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maryam Mirzakhani'), 2014, 'In 2014, Maryam Mirzakhani became the first woman and first Iranian to win the Fields Medal, an award given to the top 2 - 4 mathematicians under 40 worldwide.', 'In 2014, Maryam Mirzakhani became the first woman and first Iranian to win the Fields Medal, an award given to the top 2 - 4 mathematicians under 40 worldwide.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maryam Mirzakhani'), NULL, 'She was also the first Iranian woman to receive a gold medal in the International Mathematical Olympiad, getting a second gold medal in the following year.', 'She was also the first Iranian woman to receive a gold medal in the International Mathematical Olympiad, getting a second gold medal in the following year.');
INSERT INTO person_event (person_id, event_year, event_text, source_sentence) VALUES ((SELECT person_id FROM person WHERE name = 'Maryam Mirzakhani'), NULL, 'Her PhD work on Geodesics solved an open problem in The Theory of Relativity.', 'Her PhD work on Geodesics solved an open problem in The Theory of Relativity.');

-- Operational event system (lectures/events)

CREATE TABLE room_type (
  room_type_id INT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO room_type (code, name) VALUES ('LECTURE','Lecture room'),('EVENT','Event room');

CREATE TABLE room (
  room_id INT AUTO_INCREMENT PRIMARY KEY,
  room_type_id INT NOT NULL,
  name VARCHAR(191) NOT NULL,
  building VARCHAR(191) NULL,
  capacity INT NULL,
  UNIQUE KEY uq_room_name (name),
  CONSTRAINT fk_room_type FOREIGN KEY (room_type_id) REFERENCES room_type(room_type_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE speaker (
  speaker_id INT AUTO_INCREMENT PRIMARY KEY,
  person_id INT NULL,
  first_name VARCHAR(100) NULL,
  last_name VARCHAR(100) NULL,
  email VARCHAR(191) NULL,
  affiliation VARCHAR(191) NULL,
  bio TEXT NULL,
  CONSTRAINT fk_speaker_person FOREIGN KEY (person_id) REFERENCES person(person_id),
  UNIQUE KEY uq_speaker_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE event (
  event_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(191) NOT NULL,
  description TEXT NULL,
  starts_at DATETIME NOT NULL,
  ends_at DATETIME NOT NULL,
  status ENUM('DRAFT','PUBLISHED','CANCELLED') NOT NULL DEFAULT 'DRAFT',
  is_ticketed TINYINT(1) NOT NULL DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  CHECK (ends_at > starts_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE event_room (
  event_id INT NOT NULL,
  room_id INT NOT NULL,
  PRIMARY KEY (event_id, room_id),
  CONSTRAINT fk_event_room_event FOREIGN KEY (event_id) REFERENCES event(event_id),
  CONSTRAINT fk_event_room_room  FOREIGN KEY (room_id)  REFERENCES room(room_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE event_speaker (
  event_id INT NOT NULL,
  speaker_id INT NOT NULL,
  role VARCHAR(100) NULL,
  PRIMARY KEY (event_id, speaker_id),
  CONSTRAINT fk_event_speaker_event   FOREIGN KEY (event_id)   REFERENCES event(event_id),
  CONSTRAINT fk_event_speaker_speaker FOREIGN KEY (speaker_id) REFERENCES speaker(speaker_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE event_topic (
  event_id INT NOT NULL,
  person_id INT NOT NULL,
  PRIMARY KEY (event_id, person_id),
  CONSTRAINT fk_event_topic_event  FOREIGN KEY (event_id)  REFERENCES event(event_id),
  CONSTRAINT fk_event_topic_person FOREIGN KEY (person_id) REFERENCES person(person_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE ticket_type (
  ticket_type_id INT AUTO_INCREMENT PRIMARY KEY,
  event_id INT NOT NULL,
  name VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  capacity INT NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  UNIQUE KEY uq_ticket_event_name (event_id, name),
  CONSTRAINT fk_ticket_event FOREIGN KEY (event_id) REFERENCES event(event_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE attendee (
  attendee_id INT AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(191) NOT NULL,
  first_name VARCHAR(100) NULL,
  last_name VARCHAR(100) NULL,
  UNIQUE KEY uq_attendee_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE booking (
  booking_id INT AUTO_INCREMENT PRIMARY KEY,
  event_id INT NOT NULL,
  ticket_type_id INT NOT NULL,
  attendee_id INT NOT NULL,
  status ENUM('BOOKED','CANCELLED','NO_SHOW') NOT NULL DEFAULT 'BOOKED',
  seats INT NOT NULL DEFAULT 1,
  booked_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  cancelled_at TIMESTAMP NULL,
  CONSTRAINT fk_booking_event  FOREIGN KEY (event_id) REFERENCES event(event_id),
  CONSTRAINT fk_booking_ticket FOREIGN KEY (ticket_type_id) REFERENCES ticket_type(ticket_type_id),
  CONSTRAINT fk_booking_att    FOREIGN KEY (attendee_id) REFERENCES attendee(attendee_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


DELIMITER $$

CREATE TRIGGER trg_event_requirements_before_update
BEFORE UPDATE ON event
FOR EACH ROW
BEGIN
  IF NEW.status = 'PUBLISHED' AND OLD.status <> 'PUBLISHED' THEN
    IF (SELECT COUNT(*) FROM event_room WHERE event_id = OLD.event_id) < 1 THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot publish: event must have at least one room.';
    END IF;
    IF (SELECT COUNT(*) FROM event_speaker WHERE event_id = OLD.event_id) < 1 THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot publish: event must have at least one speaker.';
    END IF;
    IF (SELECT COUNT(*) FROM event_topic WHERE event_id = OLD.event_id) < 1 THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot publish: event must have at least one topic (historical figure).';
    END IF;
    IF NEW.is_ticketed = 1 AND (SELECT COUNT(*) FROM ticket_type WHERE event_id = OLD.event_id AND is_active = 1) < 1 THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot publish: ticketed events require at least one active ticket type.';
    END IF;
  END IF;
END$$

DELIMITER ;