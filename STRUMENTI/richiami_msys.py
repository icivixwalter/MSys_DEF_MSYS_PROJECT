# -*- coding: utf-8 -*-
"""
richiami_msys.py - BLOCCO DEI RICHIAMI alle regole generali, uguale in tutti i master plan dei microprogetti (regola R6)

  La spiegazione delle regole sta SOLO nel master plan generale (MSYS_00_MASTER_PLAN). Nei microprogetti c'e' solo
  questo blocco: link al livello superiore + un PROMEMORIA per ogni regola da tenere a mente, con una riga che dice
  cosa fa e il link alla spiegazione completa.

  Per aggiungere un promemoria: una riga in PROMEMORIA qui sotto, poi:   python STRUMENTI\\richiami_msys.py
  (aggiorna i .md dei master plan dei microprogetti e rigenera i loro .html; le schede dei microprogetti senza master
  plan lo ricevono da genera_master_plan.py).

  Indice: #01# promemoria  #02# blocco md / html  #03# aggiornamento dei file
"""
import html, os, re, subprocess, sys

# #01# promemoria: (codice, titolo, cosa fa, ancora nel master plan generale) ------------------------
PROMEMORIA = [
    ("REGOLE", "Regole di programmazione",
     "tutto il microprogetto segue le regole di programmazione: nomi, codice a 64 bit, codice in testo, hash, "
     "navigatore e salvataggi",
     ""),
    ("R6", "Documentazione e navigazione",
     "il master plan generale da' la vista dall'alto e la macro struttura, questo master plan il dettaglio e la micro "
     "struttura del microprogetto (menu MSYS a sinistra > microprogetto > Struttura della cartella); ogni spiegazione "
     "sta in un solo posto, altrove solo il link",
     "r6-documentazione-di-ogni-microprogetto"),
    ("R8", "Servizi tra microprogetti",
     "per usare dati, classi o form di un altro microprogetto non si copia niente: dati collegati, classi TB12, oppure "
     "si apre il proprietario come programma separato con un parametro (es. navigare con TB99 dentro DF13); guida per "
     "il cliente e per il proprietario e catalogo dei servizi",
     "01d-servizi-tra-microprogetti-come-si-offrono-e-come-si-usano"),
]

GEN = "00_PROGETTO_MASTER_PLAN/MSys_DEF_MSYS_PROJECT/MASTER_PLAN/"
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MSYS = os.path.dirname(os.path.dirname(BASE))   # radice MSYS: MSys_DEF_MSYS_PROJECT sta in 00_PROGETTO_MASTER_PLAN

# #02# blocco ----------------------------------------------------------------------------------------
def _url(su, pagina, ancora=""):
    return su + GEN + pagina + ("#" + ancora if ancora else "")

def blocco_md(su):
    """su = percorso dal master plan del microprogetto alla cartella MSYS (es. '../../')"""
    righe = ["**Livello superiore (top down)**: [Master plan generale MSYS](%s) - regole valide per tutti i microprogetti · "
             "[Struttura delle cartelle e collegamenti](%s) · [Aggiornamenti](%s)"
             % (_url(su, "MSYS_00_MASTER_PLAN.html"), _url(su, "MSYS_05_STRUTTURA_E_COLLEGAMENTI.html"),
                _url(su, "MSYS_00_MASTER_PLAN.html", "12-aggiornamenti-per-anno-e-data"))]
    for cod, tit, cosa, anc in PROMEMORIA:
        righe.append("**Promemoria %s - %s**: %s. [Istruzioni e spiegazione](%s)"
                     % (cod, tit, cosa, _url(su, "MSYS_00_CLAUDE_REGOLE.html", anc)))
    return righe

def blocco_html(su):
    stile = 'style="border:1px solid #c9a227;border-radius:6px;padding:8px 12px;margin:10px 0;font-size:14px"'
    p = ['<strong>Livello superiore (top down)</strong>: <a href="%s">Master plan generale MSYS</a> - regole valide per tutti '
         'i microprogetti · <a href="%s">Struttura delle cartelle e collegamenti</a> · <a href="%s">Aggiornamenti</a>'
         % (_url(su, "MSYS_00_MASTER_PLAN.html"), _url(su, "MSYS_05_STRUTTURA_E_COLLEGAMENTI.html"),
            _url(su, "MSYS_00_MASTER_PLAN.html", "12-aggiornamenti-per-anno-e-data"))]
    for cod, tit, cosa, anc in PROMEMORIA:
        p.append('<strong>Promemoria %s - %s</strong>: %s. <a href="%s">Istruzioni e spiegazione</a>'
                 % (cod, html.escape(tit), html.escape(cosa), _url(su, "MSYS_00_CLAUDE_REGOLE.html", anc)))
    return '<div class="richiami-msys" %s>%s</div>' % (stile, "<br>".join(p))

# #03# aggiornamento dei file ------------------------------------------------------------------------
MD = [  # (master plan .md del microprogetto, percorso fino a MSYS, cartella con STRUMENTI\md2html.py o None)
    ("03_ARCHIVI_TB/MSys_TB01_PROGETTI/MASTER_PLAN/MSys_TB01_00_MASTER_PLAN.md", "../../../", "03_ARCHIVI_TB/MSys_TB01_PROGETTI/MASTER_PLAN"),
    ("03_ARCHIVI_TB/MSys_TB06_MENU/MASTER_PLAN/MSys_TB06_00_MASTER_PLAN.md", "../../../", "03_ARCHIVI_TB/MSys_TB06_MENU/MASTER_PLAN"),
    ("03_ARCHIVI_TB/MSys_TB99_LINK/MASTER_PLAN/MSys_TB99_00_MASTER_PLAN.md", "../../../", "03_ARCHIVI_TB/MSys_TB99_LINK/MASTER_PLAN"),
    ("03_ARCHIVI_TB/MSys_TB12_FILES/MASTER_PLAN/MSys_TB12_00_MASTER_PLAN.md", "../../../", "03_ARCHIVI_TB/MSys_TB12_FILES/MASTER_PLAN"),
    ("01_FORM_MASTER/MSys_DEF_FORM_MASTER/OBJECT/MASTER_PLAN/Master Plan MSys.md", "../../../../", None),
]
HTML_A_MANO = [("01_FORM_MASTER/MSys_DEF_FORM_MASTER/OBJECT/MASTER_PLAN/Master Plan MSys.html", "../../../../")]

def aggiorna_md(rel, su):
    p = os.path.join(MSYS, rel)
    raw = open(p, "rb").read(); enc = "utf-8-sig" if raw.startswith(b"\xef\xbb\xbf") else "utf-8"
    t = raw.decode(enc); nl = "\r\n" if "\r\n" in t else "\n"; righe = t.split(nl)
    righe = [r for r in righe if not (r.startswith("**Livello superiore (top down)**") or r.startswith("**Promemoria "))]
    i = next(k for k, r in enumerate(righe) if r.startswith("# "))
    while i + 1 < len(righe) and righe[i + 1] == "" and i + 2 < len(righe) and righe[i + 2] == "":
        del righe[i + 1]                                                     # niente righe vuote doppie
    nuovo = []
    for r in blocco_md(su):
        nuovo += ["", r]
    righe[i + 1:i + 1] = nuovo
    open(p, "w", encoding=enc, newline="").write(nl.join(righe))
    print("richiami:", rel)

def aggiorna_html(rel, su):
    p = os.path.join(MSYS, rel); t = open(p, encoding="utf-8").read()
    t = re.sub(r'<div class="richiami-msys".*?</div>\n?', "", t, flags=re.S)
    t = re.sub(r'<p style="border:1px solid #c9a227[^>]*>.*?</p>\n?', "", t, flags=re.S)
    m = re.search(r"</h1>", t)
    t = t[:m.end()] + "\n" + blocco_html(su) + "\n" + t[m.end():]
    tag = '<script src="%s%sMSYS_MENU.js"></script>' % (su, GEN)            # menu ad albero unico (R6)
    if tag not in t:
        t = t.replace("</body>", tag + "\n</body>", 1)
    open(p, "w", encoding="utf-8").write(t); print("richiami:", rel)

def main():
    for rel, su, cart in MD:
        if not os.path.isfile(os.path.join(MSYS, rel)):      # file non presente in questa copia di MSYS: salta, senza fermarsi
            print("SALTATO (file non trovato):", rel); continue
        aggiorna_md(rel, su)
        if cart:
            subprocess.run([sys.executable, os.path.join(MSYS, cart, "STRUMENTI", "md2html.py"), os.path.join(MSYS, cart)],
                           stdout=subprocess.DEVNULL)
    for rel, su in HTML_A_MANO:
        if not os.path.isfile(os.path.join(MSYS, rel)):
            print("SALTATO (file non trovato):", rel); continue
        aggiorna_html(rel, su)

if __name__ == "__main__":
    main()
