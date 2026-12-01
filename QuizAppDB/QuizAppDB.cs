using QuizAppLogic;
using Microsoft.Data.Sqlite;
using SQLitePCL;

namespace QuizAppDB;

public class QuizAppDB
{
    public SqliteConnection CreateConnection()
    {
        string dbFilePath = Path.Combine(AppContext.BaseDirectory, "sql", "quiz.db");
        SqliteConnection ConnectionToQuizDB = new SqliteConnection("Data Source="+ dbFilePath);
        ConnectionToQuizDB.Open();
        return ConnectionToQuizDB;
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

        using (SqliteConnection con = CreateConnection())
        {
            string getAllThemenAndProperties = "Select * from Thema";

            SqliteCommand StatementUndCon = new SqliteCommand(getAllThemenAndProperties, con);

            SqliteDataReader reader = StatementUndCon.ExecuteReader();

            while (reader.Read())
            {
                
            }
        }

        return Themen;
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
