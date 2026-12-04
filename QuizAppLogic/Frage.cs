using System.Net.Mime;

namespace QuizAppLogic
{
    public class Frage
    {
        public List<Antwort> Antwortliste {get;  set;} = new List<Antwort>();
        public string? content {get;  set;}
        public Int64 ID {get; set;}

        public Frage()
        {
            
        }
        public Frage(List<Antwort> answerlist, string inhalt)
        {
            Antwortliste = answerlist;
            content = inhalt;
        }

        public void FrageErstellen()
        {
            
        }
    }
}