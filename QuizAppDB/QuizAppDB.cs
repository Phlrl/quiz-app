using QuizAppLogic;
using Microsoft.Data.Sqlite;
using SQLitePCL;
using System.Runtime.InteropServices;
using System.Reflection.Metadata.Ecma335;

namespace QuizAppDB;

public class QuizAppDB
{

    private SqliteConnection connection = null;
    
    public SqliteConnection CreateConnection()
    {
        if(connection == null)
        {
            string dbFilePath = "C:\\Users\\phili\\source\\repos\\quiz-app\\QuizAppDB\\sql\\quiz-app.db"; //vorablösung für Database erzeugung und connetion 
            SqliteConnection ConnectionToQuizDB = new SqliteConnection("Data Source="+ dbFilePath);
            connection = ConnectionToQuizDB;
            ConnectionToQuizDB.Open();
            OpenConnectionToQuizDB(connection);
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

    public void SaveErgebnis(Ergebnis ergebnis, Nutzer nutzer)
    {
        //speicher ergebnis welche in beziehung durch eine fk zu dem jewweiligen nutzer steht
    }
}