# -*- coding: utf-8 -*-
"""
menu_msys.py - genera MASTER_PLAN\\MSYS_MENU.js: il MENU AD ALBERO unico di tutta la documentazione MSYS

  Un solo file, caricato da tutte le pagine (master plan generale, schede, master plan dei microprogetti):
  il menu non si ripete in nessuna pagina (principio R6: una cosa in un solo posto).
  L'albero si costruisce da:
    - la mappa "## 04 Mappa dei microprogetti" di MSYS_00_MASTER_PLAN.md (ordine, codici, compiti)
    - i titoli <h2 id=...> e, per le regole, <h3 id="rN-..."> delle pagine .html gia' generate
  Si lancia dopo aver generato gli html (lo fanno GENERA_MASTER_PLAN.bat e COLLAUDO_MSYS.bat).

  Indice: #01# lettura mappa  #02# titoli di una pagina  #03# albero  #04# scrittura del .js
"""
import html, json, os, re, urllib.parse

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))     # MSys_AA_PROJECT_E_MASTER_PLAN
MSYS = os.path.dirname(os.path.dirname(BASE))   # radice MSYS: MSys_DEF_MSYS_PROJECT sta in 00_PROGETTO_MASTER_PLAN
MP = os.path.join(BASE, "MASTER_PLAN")

# #01# mappa #04 -------------------------------------------------------------------------------------
def mappa():
    righe, dentro = [], False
    for r in open(os.path.join(MP, "MSYS_00_MASTER_PLAN.md"), encoding="utf-8"):
        if r.startswith("## 04 "): dentro = True; continue
        if dentro and r.startswith("## "): break
        m = re.match(r"^\|\s*([^|]+?)\s*\|\s*`([^`]+)`\s*\|\s*(.+?)\s*\|\s*(.+?)\s*\|\s*$", r)
        if dentro and m and m.group(1) not in ("Codice",):
            compito = re.sub(r"[*`]", "", m.group(3))
            righe.append((m.group(1), m.group(2), compito))
    return righe

def master_plan_di(cartella):
    """percorso (assoluto) dell'html del master plan del microprogetto, o della sua scheda"""
    d = os.path.join(MSYS, cartella)
    if os.path.normcase(d) == os.path.normcase(BASE):
        return os.path.join(MP, "MSYS_00_MASTER_PLAN.html")
    for sotto in ("MASTER_PLAN", os.path.join("OBJECT", "MASTER_PLAN")):
        p = os.path.join(d, sotto)
        if os.path.isdir(p):
            h = sorted(f for f in os.listdir(p) if f.lower().endswith(".html"))
            scelta = [f for f in h if re.search(r"00_MASTER_PLAN\.html$", f, re.I)] or \
                     [f for f in h if not re.search(r"_\d{4}_\d{2}_\d{2}", f)]
            if scelta: return os.path.join(p, scelta[0])
    s = os.path.join(MP, "MICROPROGETTI", cartella + ".html")
    return s if os.path.isfile(s) else None

# #02# titoli di una pagina html --------------------------------------------------------------------
def titoli(percorso, livelli=("h2",), filtro=None):
    try: t = open(percorso, encoding="utf-8", errors="replace").read()
    except OSError: return []
    out = []
    for m in re.finditer(r'<(h[23])\s+id="([^"]+)"[^>]*>(.*?)</\1>', t, re.S):
        if m.group(1) not in livelli: continue
        testo = html.unescape(re.sub(r"<[^>]+>", "", m.group(3))).strip()
        if filtro and not filtro(m.group(2), testo): continue
        out.append((testo, m.group(2)))
    return out

def rel(percorso):                                    # url relativo alla cartella MASTER_PLAN del livello 0
    r = os.path.relpath(percorso, MP).replace("\\", "/")
    return "/".join(urllib.parse.quote(p) for p in r.split("/"))

ESCLUSE = re.compile(r"^(BACKUP|OLD|AA_SALVATAGGI|\.git|Logs$|__pycache__)", re.I)

def struttura(cartella):
    """micro struttura: sottocartelle del microprogetto (link alla cartella) con i file principali (db, master plan)"""
    d = os.path.join(MSYS, cartella)
    if not os.path.isdir(d): return None
    figli = []
    for s in sorted(os.listdir(d), key=str.upper):
        ps = os.path.join(d, s)
        if not os.path.isdir(ps) or ESCLUSE.match(s): continue
        file = []
        for f in sorted(os.listdir(ps), key=str.upper):
            pf = os.path.join(ps, f)
            if os.path.isfile(pf) and re.search(r"\.(mdb|accdb|accde)$", f, re.I) and not re.search(r"_OLD|UFFICIO", f, re.I):
                file.append(nodo("%s (%d KB)" % (f, os.path.getsize(pf) // 1024), rel(ps) + "/"))
            elif os.path.isfile(pf) and f.lower().endswith(".html") and not re.search(r"_\d{4}_\d{2}_\d{2}", f):
                file.append(nodo(f, rel(pf)))
            elif os.path.isdir(pf) and not ESCLUSE.match(f):
                file.append(nodo(f + "\\", rel(pf) + "/"))
        figli.append(nodo(s + "\\", rel(ps) + "/", file or None))
    return nodo("Struttura della cartella", rel(d) + "/", figli or None, "micro struttura di " + cartella)

# #03# albero -----------------------------------------------------------------------------------------
def nodo(testo, url=None, figli=None, nota="", chiavi=""):
    n = {"t": testo}
    if url: n["u"] = url
    if nota: n["n"] = nota
    if chiavi: n["k"] = chiavi                      # parole chiave: il filtro del menu le cerca come il titolo
    if figli: n["c"] = figli
    return n

def pagina_con_sezioni(testo, percorso, nota="", regole=False):
    if not percorso: return nodo(testo, None, None, nota + " (manca il master plan)")
    u = rel(percorso)
    figli = [nodo(t, u + "#" + a) for t, a in titoli(percorso)]
    if regole:   # pagina delle regole (CLAUDE.md): le regole R1..Rn come rami diretti, cosi' il filtro "claude" le trova
        rr = titoli(percorso, ("h3",), lambda a, t: re.match(r"r\d+-", a))
        if rr: figli.insert(0, nodo("Regole generali R1-R%d" % len(rr), u + "#" + rr[0][1], [nodo(t, u + "#" + a) for t, a in rr]))
        # la guida del navigatore (CLAUDE.md, sezione 4) e' un ramo diretto: riferimento d'uso, si trova subito
        nv = titoli(percorso, ("h3",), lambda a, t: a.startswith("navigatore-principale"))
        if nv: figli.insert(0, nodo(nv[0][0], u + "#" + nv[0][1], None, "opzioni del navigatore, cosa fanno e quando usarle"))
    return nodo(testo, u, figli, nota)

def parole_chiave():
    """Tabella della sezione 0 di CLAUDE.md: ancora della sezione -> parole chiave (R1..R9 escluse: le regole hanno le loro)."""
    out = {}
    p = os.path.join(MSYS, "CLAUDE.md")
    if not os.path.isfile(p): return out
    dentro = False
    for r in open(p, encoding="utf-8-sig").read().splitlines():
        if r.startswith("## "): dentro = r.startswith("## 0.")
        if dentro and r.startswith("|") and "(#" in r:
            cel = r.strip().strip("|").split("|")
            m = re.search(r"\(#([^)]+)\)", cel[2]) if len(cel) >= 3 else None
            if not m: continue
            toks = [x.strip().lower() for x in cel[1].split(",") if x.strip()]
            out.setdefault(m.group(1), []).extend(x for x in toks if not re.match(r"r\d+$", x))
    return out

def applica(n, f, par):
    """Campo p (parole precise) su ogni voce della pagina f: le sezioni dalla tabella, ogni regola R<n> da sola."""
    u = n.get("u", "")
    if (f + "#") in u:
        anc = u.split("#", 1)[1]
        if re.match(r"r\d+-", anc) and not n.get("c"):
            n["p"] = re.match(r"(r\d+)-", anc).group(1)
        elif anc in par:
            n["p"] = " ".join(par[anc])
    for c in n.get("c", []): applica(c, f, par)

def albero():
    gen = os.path.join(MP, "MSYS_00_MASTER_PLAN.html")
    l0 = [pagina_con_sezioni("Master plan generale", gen, "vista dall'alto")]
    if os.path.isfile(os.path.join(MP, "MSYS_05_STRUTTURA_E_COLLEGAMENTI.html")):
        l0.insert(1, nodo("Macro struttura di MSYS", "MSYS_05_STRUTTURA_E_COLLEGAMENTI.html", None,
                          "tutte le cartelle, con attivita', master plan e collegamenti"))
    for f, t in (("MSYS_07_GUIDA_CONSULTAZIONE.html", "Guida alla consultazione"), ("MSYS_08_PROFILI_WINDOWS_TERMINAL.html", "Profili Windows Terminal"), ("MSYS_06_OPERAZIONI_COLLETTIVE.html", "Operazioni collettive"), ("MSYS_09_GITHUB.html", "Repository GitHub"), ("MSYS_03_COLLAUDO.html", "Collaudo"), ("MSYS_04_COLLEGAMENTI_FUORI_MSYS.html", "Collegamenti fuori MSYS"),
                 ("MSYS_01_INVENTARIO.html", "Inventario"), ("MSYS_02_COLLEGAMENTI_TOLTI.html", "Collegamenti tolti")):
        if os.path.isfile(os.path.join(MP, f)): l0.append(nodo(t, f))
    l1, l2 = [], []
    for cod, cart, compito in mappa():
        if cod == "L0": continue
        voce = pagina_con_sezioni(("%s %s" % (cod, cart)) if cod not in ("L1", "—", "-") else cart,
                                  master_plan_di(cart), compito)
        s = struttura(cart)                                   # micro struttura visibile da ogni pagina (R6)
        if s: voce.setdefault("c", []).insert(0, s)
        (l1 if cod == "L1" else l2).append(voce)
    testa = []
    PAROLE = parole_chiave()
    for f, t, nota in (("MSYS_00_ALBERO_PROGETTO.html", "Albero del progetto", "struttura a 4 livelli di tutto MSYS"),
                       ("MSYS_00_CLAUDE_REGOLE.html", "REGOLE DI PROGRAMMAZIONE (CLAUDE.md)", "regole generali R1-R9, codice, nomi, 64 bit, hash, navigatore"),
                       ("MSYS_00_INDICE_ALFABETICO.html", "INDICE ALFABETICO", "indice A-Z e sommario delle regole, da CLAUDE.md, sezione 11")):
        p = os.path.join(MP, f)
        if os.path.isfile(p):
            testa.append(pagina_con_sezioni(t, p, nota, regole=(f == "MSYS_00_CLAUDE_REGOLE.html")))
            applica(testa[-1], f, PAROLE)
            if f == "MSYS_00_CLAUDE_REGOLE.html":
                testa[-1]["k"] = "regole di programmazione regole claude regole generali"
            if f == "MSYS_00_INDICE_ALFABETICO.html":
                testa[-1]["k"] = "indice alfabetico indice sommario indice delle regole a-z regole claude"
    # attivita': TODO (punto di ripartenza) e DONE (gia' eseguite), rami propri del menu, in fondo all'albero
    attivita = []
    for f, t, nota, chiavi in (("MSYS_10_TODO.html", "TODO - da fare e in corso", "punto di ripartenza: attive e da fare, in ordine", "todo da fare attive ripartire attivita in corso ripartenza"),
                               ("MSYS_11_DONE.html", "DONE - attivita' eseguite", "gia' fatto: attivita' completate e commit", "done eseguite fatte completate commit storico")):
        p = os.path.join(MP, f)
        if os.path.isfile(p):
            attivita.append(pagina_con_sezioni(t, p, nota))
            applica(attivita[-1], f, PAROLE)
            attivita[-1]["k"] = chiavi
    # confronto hash ufficio/casa: manifest e esiti (pagine generate in 05_HASH da GENERA_MANIFEST_HASH.ps1)
    hd = os.path.join(MSYS, "05_HASH")
    voci = []
    if os.path.isdir(hd):
        for f in sorted(os.listdir(hd)):
            if re.match(r"HASH_GIACOMO_.*\.html$", f, re.I):
                voci.append(nodo("Manifest " + f[len("HASH_GIACOMO_"):-5].lower(), rel(os.path.join(hd, f))))
        for f in sorted(os.listdir(hd)):
            if re.match(r"CONFRONTO_.*\.html$", f, re.I):
                voci.append(nodo("Esito confronto " + f[len("CONFRONTO_"):-5].lower(), rel(os.path.join(hd, f)), None,
                                 "risultato e differenze del confronto"))
    if not any(v["t"].startswith("Esito") for v in voci):
        voci.append(nodo("Confronto ufficio-casa: non ancora eseguito", None, None,
                         "va generato a casa: vedi sezione 14 del master plan"))
    extra = [nodo("Confronto hash (ufficio / casa)", None, voci, "manifest del codice puro e esiti del confronto")]
    return testa + [nodo("Livello 0 - Master plan generale", None, l0), nodo("Livello 1 - Applicazione MASTER", None, l1),
            nodo("Livello 2 - Microprogetti", None, l2)] + extra + attivita

# #04# scrittura del .js -------------------------------------------------------------------------------
JS = r"""/* MSYS_MENU.js - GENERATO da STRUMENTI\menu_msys.py: non modificare a mano.
   Menu ad albero unico di tutta la documentazione MSYS (regola R6: una cosa in un solo posto). */
(function () {
  var DATI = __DATI__;
  var me = document.currentScript; if (!me) return;
  var base = me.src.substring(0, me.src.lastIndexOf("/") + 1);          // cartella MASTER_PLAN del livello 0
  var qui = decodeURIComponent(location.href.split("#")[0]).toLowerCase();
  var css = "#msysmenu{position:fixed;top:0;left:0;bottom:0;width:290px;overflow:auto;z-index:50;background:#fbfaf7;"
    + "border-right:1px solid #d9d6cf;font:13px/1.45 'Segoe UI',system-ui,sans-serif;padding:44px 8px 16px;color:#1d2733;"
    + "transition:transform .15s}#msysmenu.chiuso{transform:translateX(-100%)}"
    + "#msysmenu a{color:#1d2733;text-decoration:none}#msysmenu a:hover{color:#9b1c2e;text-decoration:underline}"
    + "#msysmenu details{margin-left:10px}#msysmenu summary{cursor:pointer;padding:2px 0;list-style:none}"
    + "#msysmenu summary::before{content:'▸ ';color:#9b1c2e}#msysmenu details[open]>summary::before{content:'▾ '}"
    + "header{padding-left:110px!important}main>nav.toc{display:none!important}"
    + "#msysmenu .foglia{display:block;margin-left:24px;padding:1px 0}#msysmenu .qui{font-weight:700;color:#9b1c2e}"
    + "#msysmenu .liv{font-weight:700;margin-left:0;margin-top:6px}"
    + "#msysmenu #msysbarra{position:sticky;top:0;z-index:2;background:inherit;padding-bottom:4px}"
    + "#msysmenu #msysfiltro,#msysmenu #msysscelta{display:block;width:100%;box-sizing:border-box;margin:0 0 4px;padding:4px 6px;border:1px solid #b38f00;border-radius:4px;font:13px 'Segoe UI',sans-serif;background:#fff;color:#1d2733}"
    + "#msysbtn{position:fixed;top:8px;left:8px;z-index:60;border:1px solid #b38f00;background:#ffd21f;color:#1d2733;"
    + "border-radius:4px;padding:4px 10px;font:700 13px 'Segoe UI',sans-serif;cursor:pointer;box-shadow:0 1px 3px rgba(0,0,0,.3)}"
    + "#msysbtn:hover{background:#ffe066}"
    + "#msyszoom{position:fixed;top:8px;right:8px;z-index:60;display:flex;gap:4px;align-items:center}"
    + "#msyszoom button{border:1px solid #b38f00;background:#ffd21f;color:#1d2733;border-radius:4px;padding:3px 9px;"
    + "font:700 13px 'Segoe UI',sans-serif;cursor:pointer;box-shadow:0 1px 3px rgba(0,0,0,.3)}#msyszoom button:hover{background:#ffe066}"
    + "#msyszoom span{font:700 12px 'Segoe UI',sans-serif;min-width:48px;text-align:center;background:#fff;color:#1d2733;"
    + "border:1px solid #b38f00;border-radius:4px;padding:3px 4px;cursor:pointer}"
    + "body.msys-aperto{padding-left:300px}@media (max-width:900px){body.msys-aperto{padding-left:0}}"
    + "@media (prefers-color-scheme:dark){#msysmenu{background:#16191d;color:#e6e8eb;border-color:#353b43}"
    + "#msysmenu a{color:#e6e8eb}#msysmenu a:hover,#msysmenu .qui{color:#f07a8a}}";
  var st = document.createElement("style"); st.textContent = css; document.head.appendChild(st);
  function stessaPagina(u) { return u && (base + u).split("#")[0].toLowerCase() === qui ||
                             decodeURIComponent((base + u).split("#")[0]).toLowerCase() === qui; }
  function contieneQui(n) { if (n.u && stessaPagina(n.u)) return true;
    return (n.c || []).some(contieneQui); }
  function crea(n, liv) {
    var a = n.u ? '<a href="' + base + n.u + '"' + (n.n ? ' title="' + n.n.replace(/"/g, "&quot;") + '"' : "")
      + (stessaPagina(n.u) && n.u.indexOf("#") < 0 ? ' class="qui"' : "") + ">" + n.t + "</a>" : n.t;
    var k = n.k ? ' data-k="' + n.k.replace(/"/g, "&quot;") + '"' : "";
    var pz = n.p ? ' data-p="' + n.p.replace(/"/g, "&quot;") + '"' : "";
    if (!n.c) return '<span class="foglia"' + k + pz + ">" + a + "</span>";
    var aperto = liv === 0 || contieneQui(n);
    return "<details" + k + pz + (aperto ? " open data-o='1'" : "") + "><summary" + (liv === 0 ? ' class="liv"' : "") + ">" + a
      + "</summary>" + n.c.map(function (f) { return crea(f, liv + 1); }).join("") + "</details>";
  }
  var nav = document.createElement("nav"); nav.id = "msysmenu";
  nav.innerHTML = DATI.map(function (n) { return crea(n, 0); }).join("");
  // barra in alto: ricerca per parti di parola + menu a tendina dei menu completi
  nav.insertAdjacentHTML("afterbegin", '<div id="msysbarra"><input id="msysfiltro" type="search" placeholder="Cerca nel menu (parti di parola)" autocomplete="off">'
    + '<select id="msysscelta" title="Mostra un solo menu completo"><option value="">Tutti i menu</option></select></div>');
  var barra = nav.querySelector("#msysbarra"), filtro = nav.querySelector("#msysfiltro"), scelta = nav.querySelector("#msysscelta");
  // voci della tendina: ogni ramo principale; per i gruppi senza pagina propria (livelli, confronto hash) anche i loro rami
  var menuEl = [];
  function etichetta(el) { var s = el.tagName === "DETAILS" ? el.querySelector(":scope > summary") : el; return (s ? s.textContent : "").trim(); }
  function voce(el, testo) { menuEl.push(el); var o = document.createElement("option"); o.value = String(menuEl.length - 1); o.textContent = testo; scelta.appendChild(o); }
  Array.prototype.forEach.call(nav.children, function (c) {
    if (c === barra) return;
    voce(c, etichetta(c));
    var sum = c.tagName === "DETAILS" ? c.querySelector(":scope > summary") : null;
    if (sum && !sum.querySelector("a")) Array.prototype.forEach.call(c.children, function (f) { if (f.tagName !== "SUMMARY") voce(f, "\u00a0\u00a0\u2514 " + etichetta(f)); });
  });
  function testoNodo(el) { var s = el.tagName === "DETAILS" ? el.querySelector(":scope > summary") : el; return ((s ? s.textContent : "") + " " + (el.getAttribute("data-k") || "")).toLowerCase(); }
  // mostra un ramo se il suo titolo o un discendente contiene q; con q vuoto ripristina lo stato iniziale
  // ogni parola della ricerca (separata da spazi o virgole) deve comparire, in qualsiasi ordine
  function corrisponde(el, q) { var s = testoNodo(el); return q.replace(/,/g, " ").split(" ").every(function (w) { return !w || s.indexOf(w) >= 0; }); }
  function precisa(el, q) { var s = (el.getAttribute("data-p") || "").toLowerCase(); return q.replace(/,/g, " ").split(" ").every(function (w) { return !w || s.indexOf(w) >= 0; }); }
  function filtra(el, q, forzato) {
    var own = !q || corrisponde(el, q);
    var pre = !!q && el.hasAttribute("data-p") && precisa(el, q);
    if (el.tagName !== "DETAILS") { var ok = forzato || own || pre; el.style.display = ok ? "" : "none"; return ok; }
    var kids = false, dentro = forzato || (q && (own || pre));
    Array.prototype.forEach.call(el.children, function (c) { if (c.tagName !== "SUMMARY" && filtra(c, q, dentro)) kids = true; });
    var vis = forzato || own || pre || kids; el.style.display = vis ? "" : "none";
    el.open = q ? vis : el.hasAttribute("data-o");
    return vis;
  }
  // applica insieme la ricerca e la scelta della tendina: la ricerca lavora dentro il menu scelto
  function aggiorna() {
    var q = filtro.value.trim().toLowerCase();
    var sel = scelta.value === "" ? null : menuEl[+scelta.value];
    Array.prototype.forEach.call(nav.children, function (c) { if (c !== barra) filtra(c, q, false); });
    if (!sel) return;
    if (!q) { sel.style.display = ""; if (sel.tagName === "DETAILS") sel.open = true; }
    for (var el = sel; el && el !== nav; el = el.parentElement) {        // nasconde i rami fuori dal menu scelto
      var padre = el.parentElement;
      Array.prototype.forEach.call(padre.children, function (f) { if (f !== el && f !== barra && f.tagName !== "SUMMARY") f.style.display = "none"; });
      if (padre.tagName === "DETAILS") { padre.style.display = ""; padre.open = true; }
    }
  }
  filtro.addEventListener("input", aggiorna);
  scelta.addEventListener("change", function () {
    try { localStorage.setItem("msys-scelta", scelta.value ? scelta.options[scelta.selectedIndex].textContent : ""); } catch (e) {}
    aggiorna();
  });
  // la scelta resta salvata nel browser, come lo zoom: passando da una pagina all'altra il menu scelto resta
  try { var sc = localStorage.getItem("msys-scelta");
    if (sc) Array.prototype.some.call(scelta.options, function (o) { if (o.value && o.textContent === sc) { scelta.value = o.value; return true; } return false; });
  } catch (e) {}
  if (scelta.value) aggiorna();
  var btn = document.createElement("button"); btn.id = "msysbtn"; btn.type = "button";
  var chiave = "msys-menu-aperto", aperto = window.innerWidth > 900;
  try { var v = localStorage.getItem(chiave); if (v !== null) aperto = v === "1"; } catch (e) {}
  function applica() { nav.classList.toggle("chiuso", !aperto); document.body.classList.toggle("msys-aperto", aperto);
    btn.textContent = aperto ? "◀ MSYS" : "▶ MSYS";          // freccia sinistra = chiudi, destra = apri
    btn.title = aperto ? "Chiudi il menu MSYS" : "Apri il menu di tutta la documentazione MSYS";
    try { localStorage.setItem(chiave, aperto ? "1" : "0"); } catch (e) {} }
  btn.onclick = function () { aperto = !aperto; applica(); };
  // zoom del testo: A- / A+ scalano l'intera pagina (menu compreso); la scala resta salvata nel browser
  var scalaKey = "msys-scala", scala = 1;
  try { var sv = parseFloat(localStorage.getItem(scalaKey)); if (sv > 0) scala = sv; } catch (e) {}
  var zoomBox = document.createElement("div"); zoomBox.id = "msyszoom";
  zoomBox.innerHTML = '<button type="button" id="msyszmeno" title="Riduci il testo">A−</button>'
    + '<span id="msyszlab" title="Torna al 100%">100%</span>'
    + '<button type="button" id="msyszpiu" title="Ingrandisci il testo">A+</button>';
  function scalaApplica(n) { scala = Math.round(Math.min(1.8, Math.max(0.8, n)) * 10) / 10;
    document.documentElement.style.zoom = scala;
    zoomBox.querySelector("#msyszlab").textContent = Math.round(scala * 100) + "%";
    try { localStorage.setItem(scalaKey, String(scala)); } catch (e) {} }
  zoomBox.querySelector("#msyszmeno").onclick = function () { scalaApplica(scala - 0.1); };
  zoomBox.querySelector("#msyszpiu").onclick = function () { scalaApplica(scala + 0.1); };
  zoomBox.querySelector("#msyszlab").onclick = function () { scalaApplica(1); };
  document.body.appendChild(nav); document.body.appendChild(btn); document.body.appendChild(zoomBox);
  applica(); scalaApplica(scala);
})();
"""

def main():
    dati = json.dumps(albero(), ensure_ascii=False)
    out = os.path.join(MP, "MSYS_MENU.js")
    open(out, "w", encoding="utf-8").write(JS.replace("__DATI__", dati))
    print("menu:", out)

if __name__ == "__main__":
    main()
