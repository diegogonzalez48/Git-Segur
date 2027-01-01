"""Genera els dibuixos del web.

    python3 eines/dibuixos/genera.py    ->  docs/assets/images/*.svg

Els SVG es desen al repositori: el web no carrega cap script ni cap CDN.
Per canviar un dibuix, edita aquest fitxer i torna'l a executar; no retoquis
els SVG a mà. L'estil (estil.py) és el mateix a tots els mòduls.
"""
from estil import *


def estacions():
    d = Dibuix("quatre-estacions", 346, "Les quatre estacions d'un canvi",
        "La carpeta on es treballa, l'espai de preparats, la història local i el servidor. Add, commit i push porten el canvi endavant. Restore i reset el porten enrere. A partir del push ho veu tothom.")
    xs = d.cadena(130, (("g", "Carpeta", "hi treballes"), ("b", "Preparat", "tries què hi va"), ("t", "Història local", "ja queda"), ("o", "Servidor", "ho veu tothom")), 72, 28, 772, 62)
    for i, o in enumerate(("add", "commit", "push")): d.text((xs[i] + xs[i + 1]) / 2, 116, o, 14, TINTA, pes=700, mono=True)
    for i, o in enumerate(("restore --staged", "reset --soft HEAD~1")): d.linia([(xs[i + 1], 168), (xs[i + 1], 192 + i * 22), (xs[i] + 20, 192 + i * 22), (xs[i] + 20, 168)], SUAU, 2.4, "5 4", True); d.etiqueta((xs[i] + xs[i + 1]) / 2 + 10, 192 + i * 22, o, SUAU, FONS, 12.5, True)
    d.linia([((xs[2] + xs[3]) / 2, 70), ((xs[2] + xs[3]) / 2, 98)], VERMELL, 2.6, fletxa=True); d.text((xs[2] + xs[3]) / 2, 62, "últim moment per revisar", 13, VERMELL, pes=700); d.text(xs[3], 196, "d'aquí no s'esborra:", 13, VERMELL, pes=700); d.text(xs[3], 214, "es corregeix amb revert", 13, VERMELL, pes=700)
    d.nota(244, "Abans de cada commit: git diff --staged. És el lloc més barat per enxampar una contrasenya.", "Un secret que ja és al servidor està perdut: s'anul·la primer, i després es decideix si es neteja.", "Cada còpia (clone) porta tota la història, també el que es va esborrar.")
    return d


def reset_revert():
    d = Dibuix("reset-i-revert", 410, "reset fa veure que no ha passat; revert ho diu",
        "Partint dels commits A, B i C, reset deixa la branca a B i C desapareix. Revert afegeix un commit nou que fa el contrari de C i conserva tota la història.")
    def c(x, y, n, k, ple=True, r=""): d._(f'<circle cx="{x}" cy="{y}" r="22" fill="{C[k][0] if ple else FONS}" stroke="{C[k][0]}" stroke-width="2.4"{r}/>'); d.text(x, y + 6, n, 16, "#ffffff" if ple else C[k][0], pes=700)
    def l(a, b, y, k="g", t=""): d.linia([(a + 24, y), (b - 24, y)], C[k][0], 3, t)
    d.text(28, 80, "Abans", 15, SUAU, "start", 700); [c(250 + i * 90, 76, n, "b") for i, n in enumerate("ABC")]; l(250, 340, 76, "b"); l(340, 430, 76, "b"); d.etiqueta(510, 76, "main", BLAU, BLAU_C, 14, True)
    d.zona(28, 118, 744, 92, "git reset HEAD~1", "v"); [c(250 + i * 90, 166, n, "b") for i, n in enumerate("AB")]; l(250, 340, 166, "b"); l(340, 430, 166, "v", "5 4"); c(430, 166, "C", "v", False, ' stroke-dasharray="5 4"'); d.text(480, 160, "C desapareix de la branca.", 14, anc="start", pes=600); d.text(480, 180, "Només si encara no l'has pujat.", 14, VERMELL, "start", 700)
    d.zona(28, 222, 744, 92, "git revert C", "t"); [c(250 + i * 76, 270, n, k) for i, (n, k) in enumerate((("A", "b"), ("B", "b"), ("C", "b"), ("C'", "t")))]; [l(250 + i * 76, 326 + i * 76, 270, "b") for i in range(3)]; d.text(518, 264, "C' fa el contrari de C.", 14, anc="start", pes=600); d.text(518, 284, "A les branques compartides.", 14, TEAL, "start", 700)
    d.nota(330, "reset i push --force obliga els altres a arreglar-ho, i pot esborrar la seva feina.", "T'has equivocat amb el reset? git reflog recorda on era la branca.")
    return d


def barreres():
    d = Dibuix("tres-barreres", 410, "Tres barreres per a un secret, i cap de perfecta",
        "Abans del commit, el ganxo de gitleaks. En pujar, la protecció de GitHub. Després, l'escaneig, que només avisa. Si passa les tres, el primer és anul·lar la clau.")
    d.clau(54, 130, VERMELL); d.text(54, 164, "secret", 14, VERMELL, pes=700); d.linia([(84, 130), (124, 130)], VERMELL, 3, fletxa=True)
    for i, (t, e, a, s, c) in enumerate((("Abans del commit", "gitleaks, al ganxo", "atura", "es salta: --no-verify", "b"), ("En pujar", "push protection", "atura", "hi ha un botó", "t"), ("Després", "secret scanning, CI", "només avisa", "ja és fora", "o"))):
        x = 128 + i * 218; d.caixa(x, 72, 190, 130, C[c][1], C[c][0], 10, 2); d.numero(x + 22, 94, i + 1, C[c][0]); d.text(x + 42, 99, t, 15, C[c][0], "start", 700); d.text(x + 95, 128, e, 13.5); d.text(x + 95, 154, a, 16, C[c][0], pes=700); d.text(x + 95, 184, s, 13, SUAU)
        if i < 2: d.linia([(x + 192, 130), (x + 216, 130)], VERMELL, 3, fletxa=True)
    d.text(28, 232, "Ha passat les tres? En aquest ordre:", 15, VERMELL, "start", 700)
    d.cadena(268, (("v", "1 · Anul·la", "la clau, ja"), ("o", "2 · Mira", "l'ha usada algú?"), ("b", "3 · Crea", "una de nova"), ("g", "4 · Decideix", "cal netejar?")), 56, 28, 772, 30)
    d.nota(310, "Esborrar el fitxer i fer un altre commit no serveix: el secret continua a la història i a cada còpia.", "Netejar la història és l'últim pas, no el primer. La clau ja s'ha de donar per llegida.", "El millor secret és el que no existeix: claus de curta durada, emeses quan calen.")
    return d


desa(estacions, reset_revert, barreres)
