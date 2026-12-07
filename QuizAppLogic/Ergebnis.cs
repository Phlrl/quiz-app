namespace QuizAppLogic
{
    public class Ergebnis
    {
        public int AnzahlDerRichtigenAntworten {get; set;} = 0;
        public int AnzahlDerFalschenAntworten {get; set;} = 0;
        public Thema? thema{get ; set;}


        public Ergebnis(int richtiganzahl, int falschanzahl)
        {
            AnzahlDerRichtigenAntworten = richtiganzahl;
            AnzahlDerFalschenAntworten = falschanzahl;
        }
    }
}