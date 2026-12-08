using System.Diagnostics.CodeAnalysis;
using System.Diagnostics.Contracts;

namespace QuizAppLogic
{
    public class Quiz
    {
        public Thema? thema {get; private set;}
        public Nutzer? nutzer {get; private set;} 
        public Ergebnis? ergebnis {get; private set;} 
        public DateTime Datum {get; private set;}
        private int fragenindex = 1;

        public Quiz(Thema topic, Nutzer user, Ergebnis result, DateTime date)
        {
            thema = topic;
            nutzer = user;
            ergebnis = result;
            Datum = date;
            ergebnis.thema = topic; //-> save ergebnis
        }

        public int AnzahlFragen => thema.Fragenliste.Count; //return die insg fragen
        public int AktuelleFrageNummer => fragenindex - 1; // frage als int von der letzen aus nächsteFrage
        public bool IstFertig => fragenindex > AnzahlFragen; //wenn keine fragen vorhanden = true

        public Frage? naechsteFrage()
        {
            if (IstFertig)
            {
                return null;
            }

            Frage aktuellefrage = thema.Fragenliste[fragenindex - 1];
            fragenindex++;
            return aktuellefrage;
        }

        public bool beantworten(Antwort gewaehlteAntwort)
        {
            if (gewaehlteAntwort.rightindicator)
            {
                ergebnis.AnzahlDerRichtigenAntworten++;
            }
            else
            {
                ergebnis.AnzahlDerFalschenAntworten++;
            }
            return gewaehlteAntwort.rightindicator;
        }

    
        public static Antwort? RichtigeAntwort(Frage frage) 
        {
            //richtige antwrot anzeigen
            return frage.Antwortliste.FirstOrDefault(a => a.rightindicator);
        }
    }
}