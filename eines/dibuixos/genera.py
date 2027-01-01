"""Genera els dibuixos del web.

    python3 eines/dibuixos/genera.py    ->  docs/assets/images/*.svg

Els SVG es desen al repositori: el web no carrega cap script ni cap CDN.
Per canviar un dibuix, edita aquest fitxer i torna'l a executar; no retoquis
els SVG a mà. L'estil (estil.py) és el mateix a tots els mòduls.
"""
from estil import *


def rpo():
    d = Dibuix("rpo-rto", 400, "Dues preguntes que respon l'empresa",
        "L'RPO és el temps entre l'última còpia i el desastre: la feina perduda. L'RTO és el temps fins a tornar a funcionar. Amb una còpia cada nit, l'RPO és de fins a 24 hores.")
    d.linia([(40, 160), (768, 160)], TINTA, 3, fletxa=True)
    for x, t, s, c in ((110, "Última còpia", "ahir, 23:00", TEAL), (420, "Desastre", "avui, 17:00", VERMELL), (680, "Torna a anar", "avui, 21:00", BLAU)): d._(f'<circle cx="{x}" cy="160" r="8" fill="{c}"/>'); d.text(x, 190, t, 15, c, pes=700); d.text(x, 209, s, 13, SUAU)
    d.caixa(110, 84, 307, 54, VERMELL_C, VERMELL, 7, 1.8); d.text(263, 107, "RPO · 18 hores", 16, VERMELL, pes=700); d.text(263, 127, "feina perduda", 13); d.caixa(421, 84, 259, 54, BLAU_C, BLAU, 7, 1.8); d.text(550, 107, "RTO · 4 hores", 16, BLAU, pes=700); d.text(550, 127, "temps aturats", 13)
    d.caixa(28, 228, 364, 62, VERMELL_C, VERMELL, 8, 1.5); d.text(44, 253, "Per baixar l'RPO", 15, VERMELL, "start", 700); d.text(44, 275, "copiar més sovint", 14, anc="start"); d.caixa(408, 228, 364, 62, BLAU_C, BLAU, 8, 1.5); d.text(424, 253, "Per baixar l'RTO", 15, BLAU, "start", 700); d.text(424, 275, "restaurar més de pressa, i haver-ho assajat", 14, anc="start")
    d.nota(306, "Una còpia cada nit vol dir perdre fins a 24 hores. Si només en pots perdre 4, no serveix, per bona que sigui.", "L'RTO no es calcula: es mesura restaurant de debò, amb un cronòmetre.")
    return d


def nomes_afegir():
    d = Dibuix("nomes-afegir", 384, "Si srv01 pot esborrar les còpies, l'intrús també",
        "srv01 envia còpies a copies01 per HTTPS al port 8000. Pot afegir i llegir, però no esborrar. L'intrús que entra a srv01 com a root tampoc pot. La neteja la fa copies01 pel seu compte.")
    d.zona(28, 62, 280, 206, "srv01 · pot estar compromès", "v"); d.zona(492, 62, 280, 206, "copies01 · no es refia de ningú", "t"); d.servidor(90, 150, VERMELL); d.text(90, 196, "restic", 15, pes=700, mono=True); d.persona(228, 152, VERMELL); d.text(228, 190, "intrús", 14, VERMELL, pes=700); d.text(228, 208, "amb root", 13, SUAU)
    d.disc(580, 146, 100, 74, "t"); d.text(580, 206, "rest-server", 14, pes=700, mono=True); d.text(580, 226, "--append-only", 13, TEAL, pes=700, mono=True); d.text(706, 130, "neteja", 14, pes=700); d.text(706, 148, "i vigila,", 13, SUAU); d.text(706, 166, "a les 7", 13, SUAU)
    for y, t, c, ok in ((116, "afegir", TEAL, 1), (154, "llegir", TEAL, 1), (192, "esborrar", VERMELL, 0)): d.linia([(312, y), (488, y)], c, 3, "" if ok else "6 4", True); d.etiqueta(390, y - 1, t, c, FONS, 14); (d.be if ok else d.creu)(462, y)
    d.text(400, 232, "HTTPS, port 8000", 13, SUAU)
    d.nota(284, "copies01 no té cap compte del domini ni comparteix cap contrasenya: entrar al domini no hi dona accés.", "Llegir sí que pot: l'intrús podria veure les còpies de srv01. Per això van xifrades i cada servidor té les seves.", "Només obre el 8000, des dels servidors, i el 22, des de l'equip d'administració.")
    return d


def ordre():
    d = Dibuix("ordre-de-tornar", 380, "L'ordre de tornar el posen les dependències",
        "Primer el tallafocs, després el servidor de còpies i el domini, després la base de dades i els fitxers, i al final el web.")
    for x, y, n, s, c in ((100, 150, "Tallafocs", "la xarxa", "v"), (300, 106, "copies01", "d'on es restaura", "t"), (300, 198, "Domini", "qui és qui", "l"), (510, 106, "Base de dades", "les dades", "o"), (510, 198, "Fitxers", "calen permisos", "o"), (706, 106, "Web", "el que es veu", "b")): d.bloc(x, y, 150 if x != 706 else 130, 58, n, s, c=c)
    for p in ([(177, 140), (221, 112)], [(177, 160), (221, 192)], [(377, 106), (431, 106)], [(377, 114), (431, 188)], [(377, 198), (431, 198)], [(587, 106), (637, 106)]): d.linia(p, TINTA, 2.6, fletxa=True)
    for x, n in ((100, 1), (300, 2), (510, 3), (706, 4)): d.numero(x, 62, n, SUAU)
    d.caixa(28, 244, 744, 46, VERMELL_C, VERMELL, 8, 1.7); d.text(44, 272, "El cercle: per obrir les còpies cal un usuari del domini, i el domini és el que ha caigut.", 14, VERMELL, "start", 700)
    d.nota(306, "El web és el que tothom demana primer, i l'últim que es pot engegar.", "Els comptes de les còpies, fora del domini, i la contrasenya també en paper, en un lloc segur.")
    return d


desa(rpo, ordre, nomes_afegir)
