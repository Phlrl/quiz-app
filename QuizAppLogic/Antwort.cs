namespace QuizAppLogic
{
    public class Antwort
    {
        public Int64 ID {get; set;}
        public bool rightindicator {get ; set;}
        public bool wrongindicator {get ; set;}
        public string? contentanswer {get; set;}
 
        public Antwort()
        {
            
        }

        public Antwort(bool richtig, bool falsch, string inhaltantwort)
        {
            rightindicator = richtig;
            wrongindicator = falsch;
            contentanswer = inhaltantwort;
        }
    }
}