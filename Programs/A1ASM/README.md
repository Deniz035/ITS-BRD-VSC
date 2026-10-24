# Aufgabe 1 – LEDs auf dem ITS-Board

Endzustand:
Wenn das Programm komplett durchlaufen ist, leuchten am Ende nur die LEDs D08 und D09. Alle anderen LEDs sind aus

Untersuchung mit dem Debugger:
Als ich das Programm mit "Load & Debug" sowie "Step Over" Zeile für Zeile durchgegangen bin, konnte ich analysieren, wie das Board reagiert und welche Auswirkung jede einzelne Zeile hat.
Dabei ist mir auch noch aufgefallen, dass eine gelb markierte Zeile angezeigt wird, welche auf die Zeile andeutet, die als nächstes ausgeführt wird und nicht die, die gerade ausgeführt wird.

LED-Kommentare:
Alle Kommentare stimmen mit dem code der jeweiligen Zeile überein. Die LEDs sind so an und ausgegangen wie es im Kommentar stand, also:
D14 an, D15 an, D08 an, D08 aus, D08 an, D09 an, D14 aus, D15 aus.

Masken-Kommentare:
Die Kommentare bei R2 und R3 sind falsch. 0b0100 wäre 0x04 und nicht 0x40, 0b1000
wäre 0x08 und nicht 0x80. Die richtigen Kommentare wäre 0b01000000 und 0b10000000.
Der Code selbst war aber richtig.

Optimierung:
Am Ende sollen nur D08 und D09 leuchten, weshalb die meisten Zeilen Code unnötig sind.
- D14 und D15 werden zuerst angeschaltet und am Ende wieder ausgeschaltet. Weshalb dies sofort wegfallen kann.
- D08 wird angeschaltet, ausgeschaltet und wieder angeschaltet. Dies sind auch unnötige extra Schritte.

Am Ende bleiben nur "D08 an" und "D09 an" übrig. Die beide kann man
zu einem Befehl zusammenfasse:
    0x03 ; 0b00000011

Neuer Code:
    MOV  R4, #0x03     ; load mask 0b00000011
    STRB R4, [R6]      ; switch on LED D09 and D08