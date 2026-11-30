# Chat

Ein Chat mit einem Sprachmodell für TamXOs ab 1.1.0, Version 1.0.0: ein
Fenster mit dem Gespräch und einem Eingabefeld, und daneben `llm.tmxl`,
das einmal fragt und die Antwort in sein Log schreibt. Das Modell läuft
im Gastset [GPU](gpu.md) auf der Grafikkarte. Englisch:
[../chat.md](../chat.md).

## Installieren

Chat braucht TamXOs ab 1.1.0 (`version` in einer Shell nennt das
laufende) und benutzt das Gastset [GPU](gpu.md), installiert in
`/vm/gpu/`, wie seine Seite es sagt.

1. Den Ordner `programs/chat` dieses Repositorys nach `/programs/` auf
   dem TamXOs kopieren, als Admin, da nur Admins dort Einträge anlegen
   dürfen:

   ```
   scp -O -r programs/chat <Admin>@<Adresse>:/programs/
   ```

2. Es startet mit `start /programs/chat`. Um es auf den Desktop zu
   legen, auf freier Fläche die rechte Maustaste drücken und `new
   shortcut...` wählen oder in einer Shell eingeben:

   ```
   shortcut add Chat start /programs/chat
   ```

Eine neuere Version wird genauso über die alte installiert.

## Benutzen

Zuerst den Gast starten, mit der Grafikkarte und 2 GiB oder mehr (`vm
start gpu` mit den Startwörtern, die seine Seite festhält); die
Programme finden ihn über seinen Namen, als den neuesten laufenden Gast
aus `/vm/<Name>/`, den der Nutzer erreichen darf.

```
start /programs/chat
start /programs/chat gpu qwen2.5:0.5b
start /programs/chat/llm.tmxl gpu qwen2.5:0.5b Warum ist der Himmel blau?
```

Die Argumente des Fensters sind der Name des Gasts (Vorgabe `gpu`) und
das Modell (Vorgabe `qwen2.5:0.5b`, das, welches das Set mitbringt;
`/model` ändert es, solange das Fenster offen ist). Enter oder `send`
schickt die Eingabe ab, die als `> …` erscheint, und die Antwort folgt
Wort für Wort, wie das Modell sie schreibt; das Fenster zeichnet weiter,
und das Feld nimmt weiter Tasten an, aber die nächste Eingabe wartet,
bis die Antwort fertig ist. Beide Programme fragen das Modell ohne seine
eigene Denkphase und mit allen Schichten auf der Karte (`num_gpu` 99).
Die Zeile oben nennt Gast und Modell, `thinking...`, während eine
Antwort kommt, dann ihre Größe und Zeit, oder warum es scheiterte (`no
guest gpu`, `error: cannot connect`, wenn der Gast keinen
Modell-Server betreibt, der eigene Fehler des Modell-Servers). Ohne den
Gast bleibt das Feld benutzbar, und das nächste `send` sucht den Gast
erneut.

| Taste | Bewirkt |
| --- | --- |
| Enter | schickt die Eingabe ab |
| Hoch, Runter, Bild hoch, Bild runter, Mausrad | blättern im Gespräch |
| Esc | leert das Feld |
| F10, Strg+Q | beenden |

Eine Zeile, die mit einem Schrägstrich beginnt, ist ein Befehl an den
Chat selbst, keine Eingabe; seine Antwort erscheint im Gespräch, und die
Zeile oben zeigt die Einstellungen in Kurzform:

| Befehl | Bewirkt |
| --- | --- |
| `/model <Name>` | das Modell für die nächste Eingabe; der Gast lädt es dann, was dauert, und `/model` allein zeigt es |
| `/models` | listet die Modelle, die der Server des Gasts hat |
| `/system <Text>` | den Systemprompt, die Anweisung, die das Modell vor jeder Eingabe bekommt; `/system` zeigt ihn, `/system off` schickt keinen |
| `/temp <0..2>` | die Zufälligkeit der Antworten, Vorgabe 0.4; 0 antwortet jedes Mal gleich, ab 1 schweift es ab |
| `/max <n>`, `/max off` | die Länge der Antwort in Tokens, Vorgabe 600; ein Modell, das nicht aufhören kann, wird dort abgeschnitten |
| `/think on`, `/think off` | die eigene Denkphase des Modells, Vorgabe aus |
| `/clear` | vergisst das bisherige Gespräch |
| `/settings` | zeigt alle |
| `/help` | listet diese Befehle |

Der vorgegebene Systemprompt ist „Answer briefly, in the language of
the question. Give one version, without apologies or corrections.“; mit
der Temperatur 0.4 und der Grenze von 600 Tokens hält er ein kleines
Modell bei einer Antwort. Die Einstellungen gelten, solange das Fenster
offen ist.

Der Chat schickt das Gespräch mit: Jede Eingabe geht mit den früheren
Fragen und Antworten des Fensters an das Modell (Ollamas `/api/chat`),
sodass eine Nachfrage sich auf das Vorige bezieht, und die Zeile oben
zeigt `ctx N` mit der Zahl der mitgeschickten Wechsel. Der Speicher
fasst 32 KiB: Eine Frage wird bis 2048 Bytes behalten, eine Antwort bis
8192, und die ältesten Wechsel fallen zuerst weg, wenn die Anfrage über
32000 Bytes wachsen würde. Eine gescheiterte Antwort wird nicht
behalten; `/clear` vergisst das Gespräch, `/model` behält es.

`llm.tmxl` braucht kein Fenster: Es nimmt den Namen des Gasts, das
Modell und die Eingabe (den Rest der Zeile), schreibt die Antwort in
sein Log, während sie kommt (`log <id>`), und endet mit einer Zeile wie
`llm: 14 frames, 61 bytes in 820 ms`. Fehler beenden es mit einer
eigenen Zeile: `llm: no guest <Name>`, `llm: error: …` vom Daemon im
Gast oder `llm: status <Code>` vom Modell-Server. Während aus demselben
Gast ein Video läuft, bedient sein Daemon nichts anderes, und der Chat
wartet.

## Wie es gebaut ist

- `main.tmxl` – das Fenster; ein Thread liest den Strom des Gasts über
  `/lib/guest.tmxl`, sodass das Fenster weiter zeichnet.
- `settings.tmxl` – die Einstellungen, die Befehle mit Schrägstrich, das
  Gespräch und der Rumpf der Anfrage.
- `json.tmxl` – liest die Felder der Antworten des Modell-Servers und
  maskiert eine Eingabe.
- `llm.tmxl` – dieselbe Anfrage ohne Fenster.
- `chat_test.tmxl` – Host-Tests des JSON, der Einstellungen und des
  Gesprächs.
