**Aufgabe 4:**
1. Analyse Aufgabe:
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

**Aufgabe 5:**
1. Kontrollstrukturen und Sprungbefehle:
- cmd: prüft zwei operanden => Prüft Schleifen-Obergrenzen (cmp R1,#1000, cmp R1, #31, cmp R5,#1000) sowie den Wahrheitswert im Sieb (cmp R4, #1)
- bls: branch if lower or same => Springt in nächste Anweisungen (do1, do2, do3), solange die Obergrenze noch nicht überschritten ist
- beq: Branch if equal => prüft ob der Wert von R4 mit #1 übereinstimmt und springt dann zu then1
- bne: Branch if not equal => springt zu step2 wenn der Wert von R4 nicht mit #1 übereinstimmt
- b: Unbedingter Sprung => Beendet eine Schleife und springt sofort zur nächsten Anweisung (b enddo1, b enddo2, b enddo3, b until1, b until2, b until3)

2. Anweisungen:
- for, until, do: for-schleife => Schleife die eine angegeben Anzahl (until) oft läuft und dabei eine Befehl ausführt (do)
- if, then: if-Verzweigung => Verzweigung die eine Bedingung prüft (if) und sich entweder als wahr oder falsch ergeben soll und dann eine Anweisung ausführt (then)
- step: nächster schritt des Codeblocks
- enddo: beendet sofort ein Codeblock (Schleife) wenn eine bestimmte Bedingung erfüllt wurde und verlässt sie