using QuizAppLogic;
using Microsoft.Data.Sqlite;
using SQLitePCL;
using System.Runtime.InteropServices;
using System.Reflection.Metadata.Ecma335;

namespace QuizAppDB;

public class QuizAppDB
{

    private SqliteConnection connection = null;
    private readonly string dbFilePath;
    
    public QuizAppDB(string dbFilePath = null)
    {
        if (dbFilePath == null)
        {
            string ordnerMitDB = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "QuizApp");
            Directory.CreateDirectory(ordnerMitDB);
            dbFilePath = Path.Combine(ordnerMitDB, "quiz-app.db");
        }
        this.dbFilePath = dbFilePath;
    }

    public SqliteConnection CreateConnection()
    {
        if(connection == null)
        {
            connection = new SqliteConnection("Data Source=" + dbFilePath); 
            connection.Open();
            OpenConnectionToQuizDB(connection); //Tabelle wird modeliert
        }
        return connection;
    }

    public void OpenConnectionToQuizDB(SqliteConnection con)
    {
        string sqlFilePath = Path.Combine(AppContext.BaseDirectory, "sql", "Quizappsql.sql"); // verbindet C:\Users\phili\source\repos\quiz-app\QuizAppDB+\sql+\Quizappsql.sql 
        string sql = File.ReadAllText(sqlFilePath); //file quizappsql wird gelesen in einem string

        using SqliteCommand command = new SqliteCommand(sql, con); //inhalt und connection werden ausgeführt 
        command.ExecuteNonQuery();
    }

    public List<Thema>GetThemen()
    {
        List<Thema> Themen = new List<Thema>();

        SqliteConnection con = CreateConnection();

        string selectIDAndThemaname= "Select ID, Themaname from Thema";

        using (SqliteCommand sqlcmd= new SqliteCommand (selectIDAndThemaname, con))
        {
            using var reader = sqlcmd.ExecuteReader();
            while (reader.Read())
            {
                Int64 id = reader.GetInt64(0);
                string themaName = reader.GetString(1); 

                Thema t = new Thema(themaName, new List<Frage>());
                t.ID = id;
                Themen.Add(t);

            }
        }

        string selectThemenFragenUndAntworten = """
            SELECT 
                f.ID,
                f.Content,
                a.ID,
                a.Content,
                a.Richtig 
            FROM Frage f
            JOIN Antwort a on f.ID = a.FrageID

            where  f.ThemaID = @themaID
            
            order by f.ID, a.ID
        """;

        foreach (var thema in Themen)
        {
            List<Frage> fragen = new List<Frage>();
            
            using (SqliteCommand themadurchgehen = new SqliteCommand(selectThemenFragenUndAntworten, connection))
            {
                themadurchgehen.Parameters.AddWithValue("@themaID", thema.ID);

                using var reader = themadurchgehen.ExecuteReader();

                    Int64 lastQuestionID = 0;

                    Frage currentQuestion = null;

                    while (reader.Read())
                    {   
                        Int64 currentQuestionID = reader.GetInt64(0);
                        
                        if (lastQuestionID == currentQuestionID)
                        {
                                
                            Antwort a = new Antwort();

                            a.ID = reader.GetInt64(2);

                            a.contentanswer = reader.GetString(3);

                            a.rightindicator = reader.GetBoolean(4);

                            currentQuestion.Antwortliste.Add(a);

                        }

                        else
                        {
                            
                            currentQuestion = new Frage();

                            Antwort a = new Antwort();

                            a.ID = reader.GetInt64(2);

                            a.contentanswer = reader.GetString(3);

                            a.rightindicator = reader.GetBoolean(4);

                            currentQuestion.Antwortliste.Add(a);

                            currentQuestion.ID = reader.GetInt64(0);
                            
                            currentQuestion.content = reader.GetString(1);
                            
                            lastQuestionID = currentQuestion.ID;

                            fragen.Add(currentQuestion);
                        }
                    }
                thema.Fragenliste = fragen;
            }
        }
        return Themen;
    }

    public Nutzer getNutzer(string nutzername)
    {
        using SqliteCommand selectNutzer = new SqliteCommand("select ID, Name from Nutzer where Name = @name limit 1", CreateConnection());
        
        selectNutzer.Parameters.AddWithValue("name", nutzername);

        using var reader = selectNutzer.ExecuteReader();

        if (!reader.Read()) //! wenn es jeine row gibt
        {
            return null;
        }
        return new Nutzer((int)reader.GetInt64(0), reader.GetString(1)); //neuer nutzer wenn es rows gibt mit der id und dem namen die gelesen werdn
    }

    public Nutzer saveNutzer(string nutzername)
    {
        Nutzer nutzerVorhanden = getNutzer(nutzername); 

        if(nutzerVorhanden != null)
        {
            return nutzerVorhanden; 
        }

        //schaut ob nutzer existiert wenn nicht wird die variable nutzervorhanden returnt welche getnutzer zugewiesen wurde

        using SqliteCommand nutzerSpeichern = new SqliteCommand("insert into Nutzer (Name) values (@name); select last_insert_rowid();", CreateConnection());
        nutzerSpeichern.Parameters.AddWithValue("@name", nutzername);
        Int64 newID = (Int64)nutzerSpeichern.ExecuteScalar()!; //liefert wegene dem ! niemals eine 0
        
        //führt insert und select aus und holt neue id. executescalar -> nur eine wert der returnt wird
        
        return new Nutzer((int)newID, nutzername);
    }

    public void SaveErgebnis(Ergebnis ergebnis, Nutzer nutzer)
    {
        //speicher ergebnis welche in beziehung durch eine fk zu dem jewweiligen nutzer steht

        if (ergebnis.thema == null)
        {
            throw new ArgumentException("es kann nix gespeichert werden weil das ergebnis kein thema hat");
        }

        string themaInErgebnisEinfügen = """ insert into Ergebnis (RichtigeFragen, FalscheFragen, NutzerID, ThemaID, Datum) values (@richtig, @falsch, @nutzerID, @themaID, @datum) """;

        using SqliteCommand zuweisungDerWerte = new SqliteCommand(themaInErgebnisEinfügen, CreateConnection());
        
        zuweisungDerWerte.Parameters.AddWithValue("@richtig", ergebnis.AnzahlDerRichtigenAntworten);
        zuweisungDerWerte.Parameters.AddWithValue("@falsch", ergebnis.AnzahlDerFalschenAntworten);
        zuweisungDerWerte.Parameters.AddWithValue("@nutzerID", nutzer.NutzerID);
        zuweisungDerWerte.Parameters.AddWithValue("@themaID", ergebnis.thema.ID);
        zuweisungDerWerte.Parameters.AddWithValue("@datum", DateTime.Now.ToString("o"));

        zuweisungDerWerte.ExecuteNonQuery();

    }
}