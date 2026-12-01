namespace QuizAppLogic
{
    public class Thema
    {
        public Int64 ID {get; set;}
        public string? Themaname {get; set;}
        public List<Frage> Fragenliste {get; set;}

        public Thema(Int64 ID, string namethema, List<Frage> fragen)
        {
            this.ID = ID;
            Themaname = namethema;
            Fragenliste = fragen;
        }
    }
}