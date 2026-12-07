using System.Data.Common;
using Microsoft.Data.Sqlite;
using QuizAppLogic;
using Xunit.Abstractions;

namespace QuizAppDB.Tests;

public class DBTests
{
    private readonly ITestOutputHelper _output;

    public DBTests(ITestOutputHelper output)
    {
        _output = output;
    }


    [Fact]
    public void TestConnetion()
    {
        QuizAppDB quizAppDB = new QuizAppDB();

        SqliteConnection con = quizAppDB.CreateConnection();
        quizAppDB.OpenConnectionToQuizDB(con);
        
        using var insert = con.CreateCommand();
        insert.CommandText = "INSERT INTO Nutzer (Name) VALUES ($name)";
        insert.Parameters.AddWithValue("$name", "Test User");
        insert.ExecuteNonQuery();

        string testifdatabaseexists = """ select * from nutzer""";
        using (SqliteCommand cmd = new SqliteCommand (testifdatabaseexists, con))
        {
            using var reader = cmd.ExecuteReader();
            while (reader.Read())
            {
                Int64 id = reader.GetInt64(0);
                string nutzer = reader.GetString(1);
                _output.WriteLine($"{nutzer}");
            }
        }
    }


    [Fact]
    public void TestThemen()
    {
        QuizAppDB quizAppDB = new QuizAppDB();

        List<Thema> themen = quizAppDB.GetThemen();

        Assert.Equal(2, themen.Count);

        foreach (var thema in themen)
        {
            Assert.Equal(25, thema.Fragenliste.Count);
        }
    }
}
