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

