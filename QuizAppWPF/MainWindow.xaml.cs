using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using QuizAppLogic;

namespace QuizAppWPF;

public partial class MainWindow : Window
{
    private readonly QuizAppDB.QuizAppDB db = new QuizAppDB.QuizAppDB();
    private readonly Button[] antwortButtons;

    private Nutzer? nutzer;
    private Quiz? quiz;
    private Frage? aktuelleFrage;

    public MainWindow()
    {
        InitializeComponent();
        antwortButtons = new[] { Antwort1, Antwort2, Antwort3, Antwort4 };

        ThemaBox.ItemsSource = db.GetThemen();
        ThemaBox.SelectedIndex = 0;
    }


    private void Zeige(StackPanel panel)
    {
        StartPanel.Visibility = Visibility.Collapsed;
        QuizPanel.Visibility = Visibility.Collapsed;
        ErgebnisPanel.Visibility = Visibility.Collapsed;
        panel.Visibility = Visibility.Visible;
    }


    private void Start_Click(object sender, RoutedEventArgs e)
    {
        string name = NameBox.Text.Trim();
        if (name == "")
        {
            StartFehler.Text = "Bitte gib einen Nutzernamen ein.";
            return;
        }
        if (ThemaBox.SelectedItem is not Thema thema)
        {
            StartFehler.Text = "Bitte wähle ein Thema.";
            return;
        }
        StartFehler.Text = "";

        nutzer = db.saveNutzer(name);
        quiz = new Quiz(thema, nutzer, new Ergebnis(0, 0), DateTime.Now);

        Zeige(QuizPanel);
        NaechsteFrageAnzeigen();
    }


    private void NaechsteFrageAnzeigen()
    {
        aktuelleFrage = quiz!.naechsteFrage();

        if (aktuelleFrage == null)
        {
            QuizBeenden();
            return;
        }

        FortschrittText.Text = $"Frage {quiz.AktuelleFrageNummer} von {quiz.AnzahlFragen}";
        Fortschritt.Maximum = quiz.AnzahlFragen;
        Fortschritt.Value = quiz.AktuelleFrageNummer;
        FrageText.Text = aktuelleFrage.content;

        for (int i = 0; i < antwortButtons.Length; i++)
        {
            antwortButtons[i].Content = aktuelleFrage.Antwortliste[i].contentanswer;
            antwortButtons[i].Background = Brushes.White;
            antwortButtons[i].IsEnabled = true;
        }

        FeedbackText.Text = "";
        WeiterButton.Visibility = Visibility.Collapsed;
    }

    private void Antwort_Click(object sender, RoutedEventArgs e)
    {
        Button geklickt = (Button)sender;
        int index = int.Parse((string)geklickt.Tag);
        Antwort gewaehlt = aktuelleFrage!.Antwortliste[index];

        bool richtig = quiz!.beantworten(gewaehlt);


        for (int i = 0; i < antwortButtons.Length; i++)
        {
            antwortButtons[i].IsEnabled = false;
            if (aktuelleFrage.Antwortliste[i].rightindicator)
            {
                antwortButtons[i].Background = new SolidColorBrush(Color.FromRgb(0xB2, 0xF2, 0xBB));
            }
        }
        if (!richtig)
        {
            geklickt.Background = new SolidColorBrush(Color.FromRgb(0xFF, 0xC9, 0xC9));
        }

        FeedbackText.Text = richtig ? "Richtig!" : "Leider falsch.";
        FeedbackText.Foreground = richtig ? Brushes.ForestGreen : Brushes.Firebrick;
        WeiterButton.Visibility = Visibility.Visible;
    }

    private void Weiter_Click(object sender, RoutedEventArgs e)
    {
        NaechsteFrageAnzeigen();
    }


    private void QuizBeenden()
    {
        db.SaveErgebnis(quiz!.ergebnis!, nutzer!);

        ErgebnisText.Text = $"{nutzer!.NutzerName}, du hast {quiz.ergebnis!.AnzahlDerRichtigenAntworten} " +
                            $"von {quiz.AnzahlFragen} Fragen richtig beantwortet.";
        Zeige(ErgebnisPanel);
    }

    private void Nochmal_Click(object sender, RoutedEventArgs e)
    {
        Zeige(StartPanel);
    }
}