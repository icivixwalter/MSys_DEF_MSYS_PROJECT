# -*- coding: utf-8 -*-
"""
GENERA_MASTER_PLAN  -  master plan MSYS: dal sorgente .md alle pagine .html (solo libreria standard)

  Si scrive SOLO nei file .md di MASTER_PLAN\\ : gli .html vengono riscritti ad ogni esecuzione.
  MSYS_01_INVENTARIO.md e' generato da MDB\INPUTS\\inventario.json (prodotto da inventario_msys.ps1): non modificarlo.

  Formato .md riconosciuto:
    # titolo   ## sezione   ### sottosezione        - elenco   1. elenco numerato
    | tabella | ... |  (seconda riga |---|)          ``` blocco di codice ```
    **grassetto**  *corsivo*  `codice`  [testo](pagina.md)  (i link .md diventano .html)
    > nota (riquadro)                               --- linea

  Indice:  #01# impostazioni  #02# testo in linea  #03# blocchi  #04# pagina html
           #05# inventario (.md generato dal json)  #06# avvio
"""
import os, re, sys, json, datetime, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import richiami_msys
from html import escape

# #01# impostazioni ---------------------------------------------------------------------------------
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))        # ...\MSys_AA_PROJECT_E_MASTER_PLAN
CARTELLA_MP = os.path.join(BASE, "MASTER_PLAN")
JSON_INV = os.path.join(BASE, "MDB", "INPUTS", "inventario.json")
CSS = "MSYS_stile.css"
MSYS_DIR = os.path.dirname(os.path.dirname(BASE))                                          # ...\MSYS (cartella MASTER)
CARTELLA_SCHEDE = "MICROPROGETTI"        # schede generate dai README dei microprogetti senza master plan
README_GENERICI = {"readme.md", "readme_cartelle_msys.md", "readme_classi_progetto.md",
                   "readme_msys_df00_base.md", "readme_chatgpt.md"}

# #01b# link ai microprogetti -----------------------------------------------------------------------
#   Nelle tabelle con le colonne "Codice" e "Cartella" (es. #04 Mappa dei microprogetti) codice e
#   cartella diventano link che aprono IN UNA NUOVA SCHEDA il master plan del microprogetto:
#     1) <cartella>\MASTER_PLAN\*00_MASTER_PLAN.html   2) altro .html in MASTER_PLAN\ o OBJECT\MASTER_PLAN\
#     3) altrimenti una scheda generata dal README specifico -> MASTER_PLAN\MICROPROGETTI\<cartella>.html
#   Le stesse voci compaiono come sotto menu nel menu a sinistra.
SCHEDE = {}                                                               # cartella -> percorso README

def url_relativo(percorso):
    from urllib.parse import quote
    return quote(os.path.relpath(percorso, CARTELLA_MP).replace("\\", "/"))

def master_plan_di(cartella):
    """url (relativo a MASTER_PLAN\\) della pagina del microprogetto, oppure None"""
    d = os.path.join(MSYS_DIR, cartella)
    if not cartella or not os.path.isdir(d):
        return None
    if os.path.normcase(d) == os.path.normcase(BASE):
        return "MSYS_00_MASTER_PLAN.html"
    for sotto in ("MASTER_PLAN", os.path.join("OBJECT", "MASTER_PLAN")):
        mp = os.path.join(d, sotto)
        if not os.path.isdir(mp):
            continue
        html = sorted(f for f in os.listdir(mp) if f.lower().endswith(".html"))
        scelta = ([f for f in html if re.search(r"00_MASTER_PLAN\.html$", f, re.I)] or
                  [f for f in html if not re.search(r"_\d{4}_\d{2}_\d{2}", f)] or html)
        if scelta:
            return url_relativo(os.path.join(mp, scelta[0]))
    readme = sorted((f for f in os.listdir(d) if re.match(r"readme.*\.md$", f, re.I)),
                    key=lambda f: (f.lower() in README_GENERICI, f.lower() != "readme.md", f.lower()))
    if readme:
        SCHEDE[cartella] = os.path.join(d, readme[0])
        return "%s/%s.html" % (CARTELLA_SCHEDE, cartella)
    return None

def link_nuova_scheda(url, testo_html):
    return '<a class="micro" href="%s" target="_blank" rel="noopener">%s</a>' % (escape(url), testo_html)

# #02# testo in linea -------------------------------------------------------------------------------
def in_linea(t):
    codici = []
    def salva(m):
        codici.append("<code>" + escape(m.group(1)) + "</code>")
        return "\x00%d\x00" % (len(codici) - 1)
    t = re.sub(r"`([^`]+)`", salva, t)
    t = escape(t, quote=False)
    t = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", t)
    t = re.sub(r"(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?!\w)", r"<em>\1</em>", t)
    def link(m):
        url = m.group(2)
        if url.lower().endswith(".md") or ".md#" in url.lower():
            url = re.sub(r"\.md(#|$)", r".html\1", url, flags=re.I)
        return '<a href="%s">%s</a>' % (escape(url), m.group(1))
    t = re.sub(r"\[([^\]]+)\]\(([^)]+)\)", link, t)
    return re.sub(r"\x00(\d+)\x00", lambda m: codici[int(m.group(1))], t)

def ancora(t):
    return re.sub(r"[^a-z0-9]+", "-", t.lower()).strip("-")

# #03# blocchi --------------------------------------------------------------------------------------
def md_a_html(testo):
    righe = testo.replace("\r\n", "\n").split("\n")
    out, indice, i = [], [], 0
    titolo = ""
    while i < len(righe):
        r = righe[i]
        s = r.strip()
        if s.startswith("```"):
            blocco = []
            i += 1
            while i < len(righe) and not righe[i].strip().startswith("```"):
                blocco.append(righe[i]); i += 1
            out.append("<pre><code>" + escape("\n".join(blocco)) + "</code></pre>")
            i += 1; continue
        m = re.match(r"^(#{1,4})\s+(.*)$", s)
        if m:
            liv, tx = len(m.group(1)), m.group(2).strip()
            if liv == 1 and not titolo:
                titolo = tx
            a = ancora(tx)
            if liv == 2:
                indice.append(("#" + a, in_linea(tx), False))
            out.append('<h%d id="%s">%s</h%d>' % (liv, a, in_linea(tx), liv))
            i += 1; continue
        if s == "---":
            out.append("<hr>"); i += 1; continue
        if s.startswith("|") and i + 1 < len(righe) and re.match(r"^\|?\s*:?-{2,}", righe[i + 1].strip()):
            celle = lambda x: [c.strip() for c in x.strip().strip("|").split("|")]
            intest = [c.strip("*` ").lower() for c in celle(s)]
            ic = intest.index("codice") if "codice" in intest else -1
            ik = intest.index("cartella") if "cartella" in intest else -1
            out.append('<div class="tab"><table><thead><tr>' + "".join("<th>%s</th>" % in_linea(c) for c in celle(s)) + "</tr></thead><tbody>")
            i += 2
            while i < len(righe) and righe[i].strip().startswith("|"):
                cc = celle(righe[i])
                html_celle = [in_linea(c) for c in cc]
                if ic >= 0 and ik >= 0 and max(ic, ik) < len(cc):
                    cartella = cc[ik].strip("`* ")
                    url = master_plan_di(cartella)
                    if url:
                        codice = cc[ic].strip("`* ")
                        html_celle[ik] = link_nuova_scheda(url, escape(cartella))
                        if re.match(r"^[A-Za-z]{2}\d{2}", codice):
                            html_celle[ic] = link_nuova_scheda(url, escape(codice))
                        etich = (codice + " " if re.match(r"^[A-Za-z]{2}\d{2}", codice) else "") + cartella
                        indice.append((url, escape(etich), True))
                out.append("<tr>" + "".join("<td>%s</td>" % c for c in html_celle) + "</tr>")
                i += 1
            out.append("</tbody></table></div>"); continue
        if s.startswith(">"):
            blocco = []
            while i < len(righe) and righe[i].strip().startswith(">"):
                blocco.append(righe[i].strip()[1:].strip()); i += 1
            out.append('<div class="nota">' + "<br>".join(in_linea(b) for b in blocco) + "</div>"); continue
        if re.match(r"^(\s*)([-*]|\d+\.)\s+", r):
            numerato = bool(re.match(r"^\s*\d+\.", r))
            tag = "ol" if numerato else "ul"
            out.append("<%s>" % tag)
            while i < len(righe) and re.match(r"^(\s*)([-*]|\d+\.)\s+", righe[i]):
                rr = righe[i]
                rientro = len(rr) - len(rr.lstrip())
                tx = re.sub(r"^\s*([-*]|\d+\.)\s+", "", rr)
                i += 1
                # righe di continuazione: rientrate e non nuove voci -> stessa voce dell'elenco
                while i < len(righe) and righe[i].startswith("  ") and righe[i].strip() and \
                        not re.match(r"^\s*([-*]|\d+\.)\s+", righe[i]) and not righe[i].strip().startswith("```"):
                    tx += " " + righe[i].strip(); i += 1
                out.append('<li class="l%d">%s</li>' % (min(rientro // 2, 3), in_linea(tx)))
            out.append("</%s>" % tag); continue
        if not s:
            i += 1; continue
        para = [s]
        i += 1
        while i < len(righe) and righe[i].strip() and not re.match(r"^(#{1,4}\s|```|\||>|---$|\s*([-*]|\d+\.)\s)", righe[i].strip()):
            para.append(righe[i].strip()); i += 1
        out.append("<p>" + in_linea(" ".join(para)) + "</p>")
    return titolo, indice, "\n".join(out)

# #04# pagina html ----------------------------------------------------------------------------------
def pagina(titolo, indice, corpo, altre, prefisso="", sorgente="file .md con lo stesso nome"):
    menu = "".join('<a href="%s%s">%s</a>' % (prefisso, escape(f), escape(n)) for f, n in altre)
    toc = []
    for href, testo, sotto in indice:              # sotto=True: microprogetto -> ora sta nel menu ad albero MSYS_MENU.js (R6)
        if not sotto:
            toc.append('<a href="%s">%s</a>' % (escape(href), testo))
    ora = datetime.datetime.now().strftime("%d/%m/%Y %H:%M")
    return """<!doctype html>
<html lang="it"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>%s</title><link rel="stylesheet" href="%s%s"></head>
<body><header><div class="pagine">%s</div></header>
<main><nav class="toc">%s</nav><article>%s</article></main>
<footer>generato da STRUMENTI\\genera_master_plan.py il %s &middot; sorgente: %s</footer>
<script src="%sMSYS_MENU.js"></script>
</body></html>""" % (escape(titolo), prefisso, CSS, menu, "".join(toc), corpo, ora, escape(sorgente), prefisso)

CSS_TESTO = """:root{--sf:#fbfaf7;--tx:#1d2733;--sec:#5b6673;--bd:#d9d6cf;--acc:#9b1c2e;--cod:#eef0f3;--th:#e8ecf2;--nota:#fff6d6}
@media (prefers-color-scheme:dark){:root{--sf:#16191d;--tx:#e6e8eb;--sec:#a2acb8;--bd:#353b43;--acc:#f07a8a;--cod:#232830;--th:#262d36;--nota:#3a3420}}
*{box-sizing:border-box}body{margin:0;background:var(--sf);color:var(--tx);font:15px/1.55 "Segoe UI",system-ui,sans-serif}
header{position:sticky;top:0;background:var(--acc);padding:8px 16px;z-index:2}header a{color:#fff;margin-right:18px;text-decoration:none;font-weight:600}
main{display:flex;gap:24px;max-width:1280px;margin:0 auto;padding:16px}
.toc{flex:0 0 230px;position:sticky;top:52px;align-self:flex-start;max-height:calc(100vh - 70px);overflow:auto;font-size:13px}
.toc a{display:block;color:var(--sec);text-decoration:none;padding:3px 0;border-left:2px solid var(--bd);padding-left:8px}.toc a:hover{color:var(--acc);border-color:var(--acc)}
article{flex:1;min-width:0}h1{font-size:26px;margin:4px 0 12px}h2{font-size:20px;margin:32px 0 8px;padding-bottom:4px;border-bottom:2px solid var(--acc)}
h3{font-size:16px;margin:20px 0 6px}a{color:var(--acc)}code{background:var(--cod);padding:1px 4px;border-radius:3px;font:13px Consolas,monospace}
pre{background:var(--cod);padding:10px;overflow:auto;border-radius:4px}pre code{padding:0}
.tab{overflow-x:auto}table{border-collapse:collapse;margin:8px 0;font-size:14px}th,td{border:1px solid var(--bd);padding:4px 8px;text-align:left;vertical-align:top}th{background:var(--th)}
.nota{background:var(--nota);border-left:4px solid var(--acc);padding:8px 12px;margin:10px 0}li.l1{margin-left:18px}li.l2{margin-left:36px}li.l3{margin-left:54px}
.toc a.sub{font-size:12px;padding:2px 0 2px 20px;color:#1a5fb4;border-left:2px solid var(--bd)}.toc a.sub:hover{color:#0b3d91;border-color:#1a5fb4}
a.micro{color:#1a5fb4;font-weight:600}a.micro:hover{color:#0b3d91}
@media (prefers-color-scheme:dark){.toc a.sub,a.micro{color:#78aeff}.toc a.sub:hover,a.micro:hover{color:#a8cbff}}
footer{color:var(--sec);font-size:12px;text-align:center;padding:24px}
@media (max-width:760px){main{display:block;padding:12px 16px}.toc{display:none}}"""

# #05# inventario: .md generato dal json ------------------------------------------------------------
def separatore(n):
    return any(ch in n for ch in "}{@") or n.startswith("~")

def genera_inventario():
    if not os.path.exists(JSON_INV):
        print("inventario.json assente: eseguire prima STRUMENTI\\inventario_msys.ps1")
        return
    inv = json.load(open(JSON_INV, encoding="utf-8-sig"))
    L = lambda x: x if isinstance(x, list) else ([] if x is None else [x])
    ora = datetime.datetime.fromtimestamp(os.path.getmtime(JSON_INV)).strftime("%d/%m/%Y %H:%M")
    r = ["# Inventario dei microprogetti MSYS", "",
         "> File GENERATO da `STRUMENTI\\genera_master_plan.py` (dati del %s): non modificarlo a mano." % ora,
         "> Per aggiornarlo: `GENERA_MASTER_PLAN.bat`. Il master plan e' in [MSYS_00_MASTER_PLAN](MSYS_00_MASTER_PLAN.md).", "",
         "## Database per microprogetto", "",
         "| Cartella | Database | KB | Tabelle | Collegate | Query | Form | Report | Macro | Moduli | Modificato |",
         "|---|---|---|---|---|---|---|---|---|---|---|"]
    for d in inv:
        r.append("| %s | `%s` | %s | %d | %d | %d | %d | %d | %d | %d | %s |" % (
            d["cartella"], d["file"], d["kb"], len(L(d["tabelle"])), len(L(d["collegate"])), len(L(d["query"])),
            len(L(d["form"])), len(L(d["report"])), len(L(d["macro"])), len(L(d["moduli"])), d.get("modificato", "")))
    # copertura di TB99
    r += ["", "## Collegamenti di TB99_LINK per microprogetto", "",
          "Regola: TB99 collega le tabelle di TUTTI i microprogetti, da DF01 a TB40_PROG, piu' TREEVIEW.", "",
          "| Microprogetto | Database con tabelle locali | Tabelle collegate in TB99 |", "|---|---|---|"]
    tb99 = [c for d in inv if d["cartella"].upper() == "MSYS_TB99_LINK" for c in L(d["collegate"])]
    per_db = collections.Counter(os.path.normcase(c["db"]) for c in tb99)
    for d in inv:
        if d["cartella"].upper() in ("MSYS_TB99_LINK", "MSYS_ATTIVA_GEST") or not L(d["tabelle"]):
            continue
        n = per_db.get(os.path.normcase(d["percorso"]), 0)
        r.append("| %s | `%s` (%d) | %s |" % (d["cartella"], d["file"], len(L(d["tabelle"])), n if n else "**NESSUNA**"))
    # collegamenti rotti
    r += ["", "## Collegamenti rotti (il database collegato non esiste)", ""]
    rotti = [(d["cartella"], d["file"], c) for d in inv for c in L(d["collegate"]) if not os.path.exists(c["db"])]
    if not rotti:
        r.append("Nessuno.")
    else:
        r += ["| Cartella | Database | Tabella collegata | Punta a |", "|---|---|---|---|"]
        r += ["| %s | `%s` | `%s` | `%s` |" % (a, b, c["nome"], c["db"]) for a, b, c in rotti]
    # doppioni
    r += ["", "## Oggetti con lo stesso nome in piu' microprogetti", "",
          "Esclusi i separatori (`}---@`). Gli oggetti `MSys_TB12_*`/`Msys_TB12_*` sono distribuiti da TB12: la copia e' voluta.", "",
          "| Oggetto | Tipo | Microprogetti |", "|---|---|---|"]
    dove = collections.defaultdict(set)
    for d in inv:
        for tipo in ("form", "moduli", "macro", "report", "query"):
            for n in L(d[tipo]):
                if not separatore(n):
                    dove[(n, tipo)].add(d["cartella"])
    doppi = sorted(((n, t, sorted(c)) for (n, t), c in dove.items() if len(c) > 1), key=lambda x: (x[1], x[0].lower()))
    for n, t, c in doppi:
        nota = " *(distribuito da TB12)*" if n.upper().startswith("MSYS_TB12") else ""
        r.append("| `%s`%s | %s | %s |" % (n, nota, t, ", ".join(c)))
    # elenco completo
    r += ["", "## Elenco completo degli oggetti", ""]
    for d in inv:
        r += ["### %s \\ %s" % (d["cartella"], d["file"]), ""]
        if d.get("errore"):
            r += ["> ERRORE di lettura: %s" % d["errore"], ""]
        for tipo, et in (("tabelle", "Tabelle"), ("query", "Query"), ("form", "Form"), ("report", "Report"), ("macro", "Macro"), ("moduli", "Moduli")):
            v = [x for x in L(d[tipo]) if x]
            if v:
                r.append("- **%s (%d)**: %s" % (et, len(v), ", ".join("`%s`" % x for x in v)))
        col = L(d["collegate"])
        if col:
            per = collections.defaultdict(list)
            for c in col:
                per[c["db"]].append(c["nome"])
            r.append("- **Collegate (%d)**:" % len(col))
            for db, nomi in per.items():
                r.append("  - `%s`: %s" % (db, ", ".join("`%s`" % x for x in nomi)))
        r.append("")
    open(os.path.join(CARTELLA_MP, "MSYS_01_INVENTARIO.md"), "w", encoding="utf-8").write("\n".join(r) + "\n")
    print("generato MSYS_01_INVENTARIO.md (%d database, %d doppioni, %d collegamenti rotti)" % (len(inv), len(doppi), len(rotti)))

# #06# avvio ----------------------------------------------------------------------------------------
def main():
    os.makedirs(CARTELLA_MP, exist_ok=True)
    genera_inventario()
    open(os.path.join(CARTELLA_MP, CSS), "w", encoding="utf-8").write(CSS_TESTO)
    mds = sorted(f for f in os.listdir(CARTELLA_MP) if f.lower().endswith(".md"))
    altre = []
    for f in mds:
        t = open(os.path.join(CARTELLA_MP, f), encoding="utf-8-sig").read()
        tit = next((l[2:].strip() for l in t.splitlines() if l.startswith("# ")), f)
        altre.append((f[:-3] + ".html", re.sub(r"^MSYS_\d+_", "", f[:-3]).replace("_", " ")))
    # CLAUDE.md (regole per chi modifica MSYS, nella radice) diventa una pagina del master plan
    CLAUDE_MD = os.path.join(MSYS_DIR, "CLAUDE.md")
    CLAUDE_HTML = "MSYS_00_CLAUDE_REGOLE.html"
    INDICE_HTML = "MSYS_00_INDICE_ALFABETICO.html"
    if os.path.isfile(CLAUDE_MD):
        altre.append((CLAUDE_HTML, "REGOLE DI PROGRAMMAZIONE"))
        altre.append((INDICE_HTML, "INDICE ALFABETICO"))
    for f in mds:
        titolo, indice, corpo = md_a_html(open(os.path.join(CARTELLA_MP, f), encoding="utf-8-sig").read())
        open(os.path.join(CARTELLA_MP, f[:-3] + ".html"), "w", encoding="utf-8").write(pagina(titolo or f, indice, corpo, altre))
        print("html:", f[:-3] + ".html")
    if os.path.isfile(CLAUDE_MD):
        titolo, indice, corpo = md_a_html(open(CLAUDE_MD, encoding="utf-8-sig").read())
        open(os.path.join(CARTELLA_MP, CLAUDE_HTML), "w", encoding="utf-8").write(
            pagina(titolo or "Regole MSYS", indice, corpo, altre, sorgente="CLAUDE.md (radice MSYS)"))
        print("html:", CLAUDE_HTML)
        # ultima pagina del master plan generale: indice A-Z e sommario, copiati (non riscritti) dalla sezione 11 di CLAUDE.md
        testo_c = open(CLAUDE_MD, encoding="utf-8-sig").read()
        k = testo_c.find("## 11. Indice delle regole")
        if k >= 0:
            _, indice_i, corpo_i = md_a_html(testo_c[k:])
            open(os.path.join(CARTELLA_MP, INDICE_HTML), "w", encoding="utf-8").write(
                pagina("Indice delle regole A-Z", indice_i, corpo_i, altre, sorgente="CLAUDE.md, sezione 11 (generato)"))
            print("html:", INDICE_HTML)
    # schede dei microprogetti senza master plan (dal README specifico)
    if SCHEDE:
        os.makedirs(os.path.join(CARTELLA_MP, CARTELLA_SCHEDE), exist_ok=True)
    for cartella, readme in sorted(SCHEDE.items()):
        testo = open(readme, encoding="utf-8-sig", errors="replace").read()
        titolo, indice, corpo = md_a_html(testo)
        rel = os.path.relpath(readme, MSYS_DIR)
        avviso = ('<div class="nota">Il microprogetto <code>%s</code> non ha ancora un master plan: questa scheda '
                  'e\' generata dal suo README (<code>%s</code>).</div>' % (escape(cartella), escape(rel)))
        indice = [(h, t, False) for h, t, s in indice]
        avviso = richiami_msys.blocco_html("../../../") + avviso          # richiami alle regole generali (R6)
        out = os.path.join(CARTELLA_MP, CARTELLA_SCHEDE, cartella + ".html")
        open(out, "w", encoding="utf-8").write(pagina(cartella + (" - " + titolo if titolo else ""), indice,
                                                      ("" if titolo else "<h1>%s</h1>" % escape(cartella)) + avviso + corpo,
                                                      altre, prefisso="../", sorgente="MSYS\\" + rel))
        print("scheda:", CARTELLA_SCHEDE + "/" + cartella + ".html")

if __name__ == "__main__":
    main()
