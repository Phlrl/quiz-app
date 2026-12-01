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

                Thema t = new Thema(id ,themaName, new List<Frage>());
                Themen.Add(t);

            }
        }

        foreach (var thema in Themen)
        {
            //select * from fragen f join antwort a on fragen
        }
        return Themen;
        //select alle frage die dem thema zugeordnet sind 
        //Thema wird geholt sammt fragen und antworten
    }

    public void SaveErgebnis(Ergebnis ergebnis, Nutzer nutzer)
    {
        //speicher ergebnis welche in beziehung durch eine fk zu dem jewweiligen nutzer steht
    }

    public Nutzer GetNutzer(string nutzername)
    {
        return null;
    }

    public void SaveNutzer(string nutzername)
    {
        //speicher ntuzername in tabelle nutzer
    }
}
