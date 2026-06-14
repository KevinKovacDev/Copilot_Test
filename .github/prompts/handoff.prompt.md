---
name: handoff
description: Erstellt eine Übergabe-MD mit aktuellem Stand, Entscheidungen und nächsten Schritten
argument-hint: "Titel der Handoff-Datei"
---
Erstelle eine `handoff_${input:title}.md` im Ordner `.context/`.

Inhalt:
- Was wurde gebaut und warum
- Welche Entscheidungen wurden getroffen und aus welchen Gründen
- Was kommt als nächstes
- Welche Conventions gelten (Libraries, Patterns, Naming)

Schreibe präzise. Keine Zusammenfassung von Code, nur Entscheidungen und Kontext.