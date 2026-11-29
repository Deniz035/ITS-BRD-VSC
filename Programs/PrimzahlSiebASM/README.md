  61. Analyse Aufgabe:
Das Programm soll anhand eines Siebes alle Primzahlen von 2 bis 1000 herausfinden.
Das Sieb funktioniert dabei so, dass zunächst die größte Primzahl, deren Quadrat nicht über 1000 liegt bestimmt wird. In dem Fall ist das die 31, weil 31*31=961 und 32*32=1024.
Die Primzahlen von 2 bis 31 werden als Teiler genutzt. Die errechneten Vielfachen von 2 bis 1000 werden alle gestrichen, da diese keine Primzahlen sind. Alle übrig gebliebenen Zahlen sind dann die Primzahlen.

2. Pseudocode:
Für jede Zahl von 2 bis 1000:
    Setze den Wert des Platzes auf 1

für jede Zahl p von 2 bis 31:
    wenn der Wert des Platzes p 1 ist:
        für jede Zahl n von p*p bis 1000, in Schritten von p:
            Setze den Wert des Platzes n auf 0

Platz = 1
Für jede Zahl n von 2 bis 1000:
     Wenn Zahl n den Wert 1 hat:
          Schreibe die Zahl n an der Stelle Platz
            Erhöhe Platz um 1, nachdem die Zahl geschrieben wurde

3. Feldeansicht:
Index | 2 | 3 | 4 | 5 | 6 | 7 | ... | 995 | 996 | 997 | 998 | 999 | 1000 
Wert  | 1 | 1 | 0 | 1 | 0 | 1 | ... |  0  |  0  |  1  |  0  |  0  |   0  

Die Ansicht ist ein 999-Einheit großes Feld mit den, welche die Zahlen von 2 bis 1000 abdeckt. Ein Index-Feld entspricht je ein Byte und kriegt entweder den Wert 1 (Primzahl) oder 0 (nicht-Primzahl) zugeschrieben.