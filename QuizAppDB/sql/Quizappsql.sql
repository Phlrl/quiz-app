CREATE TABLE IF NOT EXISTS Thema (
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Themaname TEXT
);

CREATE TABLE IF NOT EXISTS Frage (
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Content TEXT,
    ThemaID INTEGER NOT NULL,
    FOREIGN KEY (ThemaID) REFERENCES Thema(ID)
);

CREATE TABLE IF NOT EXISTS Nutzer (
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT
);

CREATE TABLE IF NOT EXISTS Antwort (
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Content TEXT,
    Richtig INTEGER,
    FrageID INTEGER NOT NULL,
    FOREIGN KEY (FrageID) REFERENCES Frage(ID)
);

CREATE TABLE IF NOT EXISTS Ergebnis (
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    RichtigeFragen INTEGER,
    FalscheFragen INTEGER,
    NutzerID INTEGER NOT NULL,
    ThemaID INTEGER NOT NULL,
    Datum TEXT,
    FOREIGN KEY (NutzerID) REFERENCES Nutzer(ID),
    FOREIGN KEY (ThemaID) REFERENCES Thema(ID)
);

-- Test insert for test case

INSERT INTO Thema (Themaname)
SELECT 'General Knowledge'
WHERE NOT EXISTS (
    SELECT 1 FROM Thema WHERE Themaname = 'General Knowledge'
);

WITH questions(Content) AS (
    VALUES
        ('What is the capital of Japan?'),
        ('Which planet is known as the Red Planet?'),
        ('What is the largest ocean on Earth?'),
        ('What is the chemical formula for water?'),
        ('Who wrote Romeo and Juliet?'),
        ('How many continents are commonly recognized?'),
        ('What is the currency of Japan?'),
        ('What is the closest star to Earth?'),
        ('Which gas do plants absorb from the atmosphere?'),
        ('How many meters are in one kilometer?'),
        ('Where are the Pyramids of Giza?'),
        ('What is the largest mammal in the world?'),
        ('How many sides does a triangle have?'),
        ('What is the natural satellite of Earth called?'),
        ('What is the official language of Brazil?'),
        ('At what temperature does water boil at sea level in Celsius?'),
        ('Which organ pumps blood through the human body?'),
        ('Who was the first person to walk on the Moon?'),
        ('On which continent is the Sahara Desert?'),
        ('What do bees produce from nectar?'),
        ('What is 12 multiplied by 8?'),
        ('Which musical instrument typically has four strings and is played with a bow?'),
        ('Which planet is the largest in our solar system?'),
        ('Which metal is liquid at typical room temperature?'),
        ('What is the change from water vapor to liquid water called?')
)
INSERT INTO Frage (Content, ThemaID)
SELECT questions.Content, Thema.ID
FROM questions
JOIN Thema ON Thema.Themaname = 'General Knowledge'
WHERE NOT EXISTS (
    SELECT 1
    FROM Frage
    WHERE Frage.Content = questions.Content
      AND Frage.ThemaID = Thema.ID
);

WITH answers(QuestionContent, Content, Richtig) AS (
    VALUES
        ('What is the capital of Japan?', 'Tokyo', 1),
        ('What is the capital of Japan?', 'Kyoto', 0),
        ('What is the capital of Japan?', 'Osaka', 0),
        ('What is the capital of Japan?', 'Nagoya', 0),
        ('Which planet is known as the Red Planet?', 'Mars', 1),
        ('Which planet is known as the Red Planet?', 'Venus', 0),
        ('Which planet is known as the Red Planet?', 'Jupiter', 0),
        ('Which planet is known as the Red Planet?', 'Mercury', 0),
        ('What is the largest ocean on Earth?', 'Pacific Ocean', 1),
        ('What is the largest ocean on Earth?', 'Atlantic Ocean', 0),
        ('What is the largest ocean on Earth?', 'Indian Ocean', 0),
        ('What is the largest ocean on Earth?', 'Arctic Ocean', 0),
        ('What is the chemical formula for water?', 'H2O', 1),
        ('What is the chemical formula for water?', 'CO2', 0),
        ('What is the chemical formula for water?', 'O2', 0),
        ('What is the chemical formula for water?', 'NaCl', 0),
        ('Who wrote Romeo and Juliet?', 'William Shakespeare', 1),
        ('Who wrote Romeo and Juliet?', 'Charles Dickens', 0),
        ('Who wrote Romeo and Juliet?', 'Jane Austen', 0),
        ('Who wrote Romeo and Juliet?', 'Mark Twain', 0),
        ('How many continents are commonly recognized?', 'Seven', 1),
        ('How many continents are commonly recognized?', 'Five', 0),
        ('How many continents are commonly recognized?', 'Six', 0),
        ('How many continents are commonly recognized?', 'Eight', 0),
        ('What is the currency of Japan?', 'Yen', 1),
        ('What is the currency of Japan?', 'Won', 0),
        ('What is the currency of Japan?', 'Yuan', 0),
        ('What is the currency of Japan?', 'Baht', 0),
        ('What is the closest star to Earth?', 'The Sun', 1),
        ('What is the closest star to Earth?', 'Sirius', 0),
        ('What is the closest star to Earth?', 'Proxima Centauri', 0),
        ('What is the closest star to Earth?', 'Polaris', 0),
        ('Which gas do plants absorb from the atmosphere?', 'Carbon dioxide', 1),
        ('Which gas do plants absorb from the atmosphere?', 'Oxygen', 0),
        ('Which gas do plants absorb from the atmosphere?', 'Nitrogen', 0),
        ('Which gas do plants absorb from the atmosphere?', 'Hydrogen', 0),
        ('How many meters are in one kilometer?', '1,000', 1),
        ('How many meters are in one kilometer?', '100', 0),
        ('How many meters are in one kilometer?', '10,000', 0),
        ('How many meters are in one kilometer?', '10', 0),
        ('Where are the Pyramids of Giza?', 'Egypt', 1),
        ('Where are the Pyramids of Giza?', 'Mexico', 0),
        ('Where are the Pyramids of Giza?', 'Greece', 0),
        ('Where are the Pyramids of Giza?', 'India', 0),
        ('What is the largest mammal in the world?', 'Blue whale', 1),
        ('What is the largest mammal in the world?', 'African elephant', 0),
        ('What is the largest mammal in the world?', 'Giraffe', 0),
        ('What is the largest mammal in the world?', 'Hippopotamus', 0),
        ('How many sides does a triangle have?', 'Three', 1),
        ('How many sides does a triangle have?', 'Four', 0),
        ('How many sides does a triangle have?', 'Five', 0),
        ('How many sides does a triangle have?', 'Six', 0),
        ('What is the natural satellite of Earth called?', 'The Moon', 1),
        ('What is the natural satellite of Earth called?', 'The Sun', 0),
        ('What is the natural satellite of Earth called?', 'Mars', 0),
        ('What is the natural satellite of Earth called?', 'Europa', 0),
        ('What is the official language of Brazil?', 'Portuguese', 1),
        ('What is the official language of Brazil?', 'Spanish', 0),
        ('What is the official language of Brazil?', 'French', 0),
        ('What is the official language of Brazil?', 'English', 0),
        ('At what temperature does water boil at sea level in Celsius?', '100 degrees', 1),
        ('At what temperature does water boil at sea level in Celsius?', '0 degrees', 0),
        ('At what temperature does water boil at sea level in Celsius?', '50 degrees', 0),
        ('At what temperature does water boil at sea level in Celsius?', '200 degrees', 0),
        ('Which organ pumps blood through the human body?', 'The heart', 1),
        ('Which organ pumps blood through the human body?', 'The lungs', 0),
        ('Which organ pumps blood through the human body?', 'The liver', 0),
        ('Which organ pumps blood through the human body?', 'The stomach', 0),
        ('Who was the first person to walk on the Moon?', 'Neil Armstrong', 1),
        ('Who was the first person to walk on the Moon?', 'Buzz Aldrin', 0),
        ('Who was the first person to walk on the Moon?', 'Yuri Gagarin', 0),
        ('Who was the first person to walk on the Moon?', 'John Glenn', 0),
        ('On which continent is the Sahara Desert?', 'Africa', 1),
        ('On which continent is the Sahara Desert?', 'Asia', 0),
        ('On which continent is the Sahara Desert?', 'South America', 0),
        ('On which continent is the Sahara Desert?', 'Australia', 0),
        ('What do bees produce from nectar?', 'Honey', 1),
        ('What do bees produce from nectar?', 'Maple syrup', 0),
        ('What do bees produce from nectar?', 'Olive oil', 0),
        ('What do bees produce from nectar?', 'Molasses', 0),
        ('What is 12 multiplied by 8?', '96', 1),
        ('What is 12 multiplied by 8?', '86', 0),
        ('What is 12 multiplied by 8?', '108', 0),
        ('What is 12 multiplied by 8?', '84', 0),
        ('Which musical instrument typically has four strings and is played with a bow?', 'Violin', 1),
        ('Which musical instrument typically has four strings and is played with a bow?', 'Flute', 0),
        ('Which musical instrument typically has four strings and is played with a bow?', 'Trumpet', 0),
        ('Which musical instrument typically has four strings and is played with a bow?', 'Drum', 0),
        ('Which planet is the largest in our solar system?', 'Jupiter', 1),
        ('Which planet is the largest in our solar system?', 'Saturn', 0),
        ('Which planet is the largest in our solar system?', 'Earth', 0),
        ('Which planet is the largest in our solar system?', 'Neptune', 0),
        ('Which metal is liquid at typical room temperature?', 'Mercury', 1),
        ('Which metal is liquid at typical room temperature?', 'Iron', 0),
        ('Which metal is liquid at typical room temperature?', 'Aluminum', 0),
        ('Which metal is liquid at typical room temperature?', 'Copper', 0),
        ('What is the change from water vapor to liquid water called?', 'Condensation', 1),
        ('What is the change from water vapor to liquid water called?', 'Evaporation', 0),
        ('What is the change from water vapor to liquid water called?', 'Freezing', 0),
        ('What is the change from water vapor to liquid water called?', 'Melting', 0)
)
INSERT INTO Antwort (Content, Richtig, FrageID)
SELECT answers.Content, answers.Richtig, Frage.ID
FROM answers
JOIN Frage ON Frage.Content = answers.QuestionContent
JOIN Thema ON Thema.ID = Frage.ThemaID
WHERE Thema.Themaname = 'General Knowledge'
  AND NOT EXISTS (
      SELECT 1
      FROM Antwort
      WHERE Antwort.FrageID = Frage.ID
        AND Antwort.Content = answers.Content
  );

WITH questions(Content) AS (
    VALUES
        ('What is the chemical symbol for gold?'),
        ('How many bones are in the adult human body?'),
        ('What force keeps planets in orbit around the Sun?'),
        ('What is the largest organ of the human body?'),
        ('Which part of a plant absorbs most of its water?'),
        ('What is the boiling point of water at sea level in Fahrenheit?'),
        ('Which blood cells help the body fight infections?'),
        ('What is the nearest galaxy to the Milky Way?'),
        ('Which vitamin can the body produce when skin is exposed to sunlight?'),
        ('What is the unit of electrical resistance?'),
        ('Which layer of Earth lies between the crust and the core?'),
        ('What is the most abundant element in the universe?'),
        ('What is the pH of pure water at room temperature?'),
        ('Which scientist proposed the theory of general relativity?'),
        ('What is the process by which a solid changes directly into a gas?'),
        ('Which planet is famous for its prominent rings?'),
        ('What is the basic unit of life?'),
        ('Which particle has a negative electric charge?'),
        ('What is the name of the human body''s largest artery?'),
        ('Which gas is released by plants during photosynthesis?')
)
INSERT INTO Frage (Content, ThemaID)
SELECT questions.Content, Thema.ID
FROM questions
JOIN Thema ON Thema.Themaname = 'Science'
WHERE NOT EXISTS (
    SELECT 1
    FROM Frage
    WHERE Frage.Content = questions.Content
      AND Frage.ThemaID = Thema.ID
);

WITH answers(QuestionContent, Content, Richtig) AS (
    VALUES
        ('What is the chemical symbol for gold?', 'Au', 1),
        ('What is the chemical symbol for gold?', 'Ag', 0),
        ('What is the chemical symbol for gold?', 'Fe', 0),
        ('What is the chemical symbol for gold?', 'Go', 0),
        ('How many bones are in the adult human body?', '206', 1),
        ('How many bones are in the adult human body?', '186', 0),
        ('How many bones are in the adult human body?', '226', 0),
        ('How many bones are in the adult human body?', '306', 0),
        ('What force keeps planets in orbit around the Sun?', 'Gravity', 1),
        ('What force keeps planets in orbit around the Sun?', 'Magnetism', 0),
        ('What force keeps planets in orbit around the Sun?', 'Friction', 0),
        ('What force keeps planets in orbit around the Sun?', 'Electricity', 0),
        ('What is the largest organ of the human body?', 'Skin', 1),
        ('What is the largest organ of the human body?', 'Liver', 0),
        ('What is the largest organ of the human body?', 'Lungs', 0),
        ('What is the largest organ of the human body?', 'Brain', 0),
        ('Which part of a plant absorbs most of its water?', 'Roots', 1),
        ('Which part of a plant absorbs most of its water?', 'Leaves', 0),
        ('Which part of a plant absorbs most of its water?', 'Flowers', 0),
        ('Which part of a plant absorbs most of its water?', 'Stem', 0),
        ('What is the boiling point of water at sea level in Fahrenheit?', '212 degrees', 1),
        ('What is the boiling point of water at sea level in Fahrenheit?', '180 degrees', 0),
        ('What is the boiling point of water at sea level in Fahrenheit?', '100 degrees', 0),
        ('What is the boiling point of water at sea level in Fahrenheit?', '32 degrees', 0),
        ('Which blood cells help the body fight infections?', 'White blood cells', 1),
        ('Which blood cells help the body fight infections?', 'Red blood cells', 0),
        ('Which blood cells help the body fight infections?', 'Platelets', 0),
        ('Which blood cells help the body fight infections?', 'None of these', 0),
        ('What is the nearest galaxy to the Milky Way?', 'Andromeda Galaxy', 1),
        ('What is the nearest galaxy to the Milky Way?', 'Whirlpool Galaxy', 0),
        ('What is the nearest galaxy to the Milky Way?', 'Sombrero Galaxy', 0),
        ('What is the nearest galaxy to the Milky Way?', 'Pinwheel Galaxy', 0),
        ('Which vitamin can the body produce when skin is exposed to sunlight?', 'Vitamin D', 1),
        ('Which vitamin can the body produce when skin is exposed to sunlight?', 'Vitamin A', 0),
        ('Which vitamin can the body produce when skin is exposed to sunlight?', 'Vitamin C', 0),
        ('Which vitamin can the body produce when skin is exposed to sunlight?', 'Vitamin K', 0),
        ('What is the unit of electrical resistance?', 'Ohm', 1),
        ('What is the unit of electrical resistance?', 'Watt', 0),
        ('What is the unit of electrical resistance?', 'Volt', 0),
        ('What is the unit of electrical resistance?', 'Ampere', 0),
        ('Which layer of Earth lies between the crust and the core?', 'Mantle', 1),
        ('Which layer of Earth lies between the crust and the core?', 'Atmosphere', 0),
        ('Which layer of Earth lies between the crust and the core?', 'Lithosphere', 0),
        ('Which layer of Earth lies between the crust and the core?', 'Hydrosphere', 0),
        ('What is the most abundant element in the universe?', 'Hydrogen', 1),
        ('What is the most abundant element in the universe?', 'Oxygen', 0),
        ('What is the most abundant element in the universe?', 'Carbon', 0),
        ('What is the most abundant element in the universe?', 'Helium', 0),
        ('What is the pH of pure water at room temperature?', '7', 1),
        ('What is the pH of pure water at room temperature?', '0', 0),
        ('What is the pH of pure water at room temperature?', '5', 0),
        ('What is the pH of pure water at room temperature?', '14', 0),
        ('Which scientist proposed the theory of general relativity?', 'Albert Einstein', 1),
        ('Which scientist proposed the theory of general relativity?', 'Isaac Newton', 0),
        ('Which scientist proposed the theory of general relativity?', 'Marie Curie', 0),
        ('Which scientist proposed the theory of general relativity?', 'Galileo Galilei', 0),
        ('What is the process by which a solid changes directly into a gas?', 'Sublimation', 1),
        ('What is the process by which a solid changes directly into a gas?', 'Condensation', 0),
        ('What is the process by which a solid changes directly into a gas?', 'Melting', 0),
        ('What is the process by which a solid changes directly into a gas?', 'Freezing', 0),
        ('Which planet is famous for its prominent rings?', 'Saturn', 1),
        ('Which planet is famous for its prominent rings?', 'Mars', 0),
        ('Which planet is famous for its prominent rings?', 'Earth', 0),
        ('Which planet is famous for its prominent rings?', 'Mercury', 0),
        ('What is the basic unit of life?', 'Cell', 1),
        ('What is the basic unit of life?', 'Atom', 0),
        ('What is the basic unit of life?', 'Organ', 0),
        ('What is the basic unit of life?', 'Tissue', 0),
        ('Which particle has a negative electric charge?', 'Electron', 1),
        ('Which particle has a negative electric charge?', 'Proton', 0),
        ('Which particle has a negative electric charge?', 'Neutron', 0),
        ('Which particle has a negative electric charge?', 'Photon', 0),
        ('What is the name of the human body''s largest artery?', 'Aorta', 1),
        ('What is the name of the human body''s largest artery?', 'Vena cava', 0),
        ('What is the name of the human body''s largest artery?', 'Carotid artery', 0),
        ('What is the name of the human body''s largest artery?', 'Pulmonary vein', 0),
        ('Which gas is released by plants during photosynthesis?', 'Oxygen', 1),
        ('Which gas is released by plants during photosynthesis?', 'Carbon dioxide', 0),
        ('Which gas is released by plants during photosynthesis?', 'Nitrogen', 0),
        ('Which gas is released by plants during photosynthesis?', 'Hydrogen', 0)
)
INSERT INTO Antwort (Content, Richtig, FrageID)
SELECT answers.Content, answers.Richtig, Frage.ID
FROM answers
JOIN Frage ON Frage.Content = answers.QuestionContent
JOIN Thema ON Thema.ID = Frage.ThemaID
WHERE Thema.Themaname = 'Science'
  AND NOT EXISTS (
      SELECT 1
      FROM Antwort
      WHERE Antwort.FrageID = Frage.ID
        AND Antwort.Content = answers.Content
  );

INSERT INTO Thema (Themaname)
SELECT 'Science'
WHERE NOT EXISTS (
    SELECT 1 FROM Thema WHERE Themaname = 'Science'
);

WITH questions(Content) AS (
    VALUES
        ('What is the center of an atom called?'),
        ('Which planet is closest to the Sun?'),
        ('What process do plants use to make food from sunlight?'),
        ('What is the hardest naturally occurring substance?'),
        ('Which gas makes up most of Earth''s atmosphere?')
)
INSERT INTO Frage (Content, ThemaID)
SELECT questions.Content, Thema.ID
FROM questions
JOIN Thema ON Thema.Themaname = 'Science'
WHERE NOT EXISTS (
    SELECT 1
    FROM Frage
    WHERE Frage.Content = questions.Content
      AND Frage.ThemaID = Thema.ID
);

WITH answers(QuestionContent, Content, Richtig) AS (
    VALUES
        ('What is the center of an atom called?', 'Nucleus', 1),
        ('What is the center of an atom called?', 'Electron', 0),
        ('What is the center of an atom called?', 'Proton', 0),
        ('What is the center of an atom called?', 'Neutron', 0),
        ('Which planet is closest to the Sun?', 'Mercury', 1),
        ('Which planet is closest to the Sun?', 'Venus', 0),
        ('Which planet is closest to the Sun?', 'Earth', 0),
        ('Which planet is closest to the Sun?', 'Mars', 0),
        ('What process do plants use to make food from sunlight?', 'Photosynthesis', 1),
        ('What process do plants use to make food from sunlight?', 'Respiration', 0),
        ('What process do plants use to make food from sunlight?', 'Fermentation', 0),
        ('What process do plants use to make food from sunlight?', 'Digestion', 0),
        ('What is the hardest naturally occurring substance?', 'Diamond', 1),
        ('What is the hardest naturally occurring substance?', 'Quartz', 0),
        ('What is the hardest naturally occurring substance?', 'Granite', 0),
        ('What is the hardest naturally occurring substance?', 'Iron', 0),
        ('Which gas makes up most of Earth''s atmosphere?', 'Nitrogen', 1),
        ('Which gas makes up most of Earth''s atmosphere?', 'Oxygen', 0),
        ('Which gas makes up most of Earth''s atmosphere?', 'Carbon dioxide', 0),
        ('Which gas makes up most of Earth''s atmosphere?', 'Hydrogen', 0)
)
INSERT INTO Antwort (Content, Richtig, FrageID)
SELECT answers.Content, answers.Richtig, Frage.ID
FROM answers
JOIN Frage ON Frage.Content = answers.QuestionContent
JOIN Thema ON Thema.ID = Frage.ThemaID
WHERE Thema.Themaname = 'Science'
  AND NOT EXISTS (
      SELECT 1
      FROM Antwort
      WHERE Antwort.FrageID = Frage.ID
        AND Antwort.Content = answers.Content
  );