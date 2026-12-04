using System.Diagnostics.Contracts;

namespace QuizAppLogic
{
    public class Thema
    {
        public Int64 ID {get; set;}
        public string? Themaname {get; set;}
        public List<Frage> Fragenliste {get; set;}


        public Thema(string namethema, List<Frage> fragen)
        {
            Themaname = namethema;
            Fragenliste = fragen;
        }
    }
}