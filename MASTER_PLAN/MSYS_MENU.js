/* MSYS_MENU.js - GENERATO da STRUMENTI\menu_msys.py: non modificare a mano.
   Menu ad albero unico di tutta la documentazione MSYS (regola R6: una cosa in un solo posto). */
(function () {
  var DATI = [{"t": "Albero del progetto", "u": "MSYS_00_ALBERO_PROGETTO.html", "n": "struttura a 4 livelli di tutto MSYS", "c": [{"t": "Livello 1 - Base (MSys_BASE_DEF_PROJECT)", "u": "MSYS_00_ALBERO_PROGETTO.html#livello-1-base-msys-base-def-project"}, {"t": "Livello 2 - Progetti", "u": "MSYS_00_ALBERO_PROGETTO.html#livello-2-progetti"}, {"t": "Livello 3 - Microprogetto", "u": "MSYS_00_ALBERO_PROGETTO.html#livello-3-microprogetto"}, {"t": "Livello 4 - Oggetti", "u": "MSYS_00_ALBERO_PROGETTO.html#livello-4-oggetti"}, {"t": "Come navigare", "u": "MSYS_00_ALBERO_PROGETTO.html#come-navigare"}, {"t": "Manutenzione", "u": "MSYS_00_ALBERO_PROGETTO.html#manutenzione"}]}, {"t": "REGOLE DI PROGRAMMAZIONE (CLAUDE.md)", "u": "MSYS_00_CLAUDE_REGOLE.html", "n": "regole generali R1-R9, codice, nomi, 64 bit, hash, navigatore", "c": [{"t": "NAVIGATORE PRINCIPALE: opzioni e uso", "u": "MSYS_00_CLAUDE_REGOLE.html#navigatore-principale-opzioni-e-uso", "n": "opzioni del navigatore, cosa fanno e quando usarle", "p": "navigatore principale opzioni voci menu del navigatore c l m g s r a uso ufficio casa log delle funzioni riga di stato esito"}, {"t": "Regole generali R1-R9", "u": "MSYS_00_CLAUDE_REGOLE.html#r1-responsabilita-e-proprietario", "c": [{"t": "R1 Responsabilita' e proprietario", "u": "MSYS_00_CLAUDE_REGOLE.html#r1-responsabilita-e-proprietario", "p": "r1"}, {"t": "R2 Dipendenze in una sola direzione", "u": "MSYS_00_CLAUDE_REGOLE.html#r2-dipendenze-in-una-sola-direzione", "p": "r2"}, {"t": "R3 Dati collegati, codice trasferito", "u": "MSYS_00_CLAUDE_REGOLE.html#r3-dati-collegati-codice-trasferito", "p": "r3"}, {"t": "R4 Classi della base comune (TB12)", "u": "MSYS_00_CLAUDE_REGOLE.html#r4-classi-della-base-comune-tb12", "p": "r4"}, {"t": "R5 Controllo prima dell'uso", "u": "MSYS_00_CLAUDE_REGOLE.html#r5-controllo-prima-dell-uso", "p": "r5"}, {"t": "R6 Documentazione di ogni microprogetto", "u": "MSYS_00_CLAUDE_REGOLE.html#r6-documentazione-di-ogni-microprogetto", "p": "r6"}, {"t": "R7 Nomi, 64 bit, salvataggi", "u": "MSYS_00_CLAUDE_REGOLE.html#r7-nomi-64-bit-salvataggi", "p": "r7"}, {"t": "R8 Servizi tra microprogetti", "u": "MSYS_00_CLAUDE_REGOLE.html#r8-servizi-tra-microprogetti", "p": "r8"}, {"t": "R9 Operazioni collettive", "u": "MSYS_00_CLAUDE_REGOLE.html#r9-operazioni-collettive", "p": "r9"}]}, {"t": "0. Indice e parole chiave", "u": "MSYS_00_CLAUDE_REGOLE.html#0-indice-e-parole-chiave"}, {"t": "1. Solo a 64 bit", "u": "MSYS_00_CLAUDE_REGOLE.html#1-solo-a-64-bit", "p": "64 bit ptrsafe longptr vba7 win64 32 bit collaudo"}, {"t": "2. Nomi, codici e struttura", "u": "MSYS_00_CLAUDE_REGOLE.html#2-nomi-codici-e-struttura", "p": "nomi schema tabelle tbl codici df tb ut filtri description 64 caratteri quattro codici albero master detail qry estrazione"}, {"t": "3. Codice in testo e hash", "u": "MSYS_00_CLAUDE_REGOLE.html#3-codice-in-testo-e-hash", "p": "hash manifest object mdb sublime testo fine riga"}, {"t": "4. Navigatore e salvataggi", "u": "MSYS_00_CLAUDE_REGOLE.html#4-navigatore-e-salvataggi", "p": "navigatore z ricostruzione recovery msys_nuova msys_old salvataggi s cestino access chiuso log 20_log"}, {"t": "5. Master plan e file generati", "u": "MSYS_00_CLAUDE_REGOLE.html#5-master-plan-e-file-generati", "p": "master plan genera_master_plan html generati menu"}, {"t": "6. Git", "u": "MSYS_00_CLAUDE_REGOLE.html#6-git", "p": "git commit push pull si"}, {"t": "7. Allineamento dopo ogni modifica", "u": "MSYS_00_CLAUDE_REGOLE.html#7-allineamento-dopo-ogni-modifica", "p": "allinea github salvataggi hash master plan livelli"}, {"t": "8. Regole generali R1–R9", "u": "MSYS_00_CLAUDE_REGOLE.html#8-regole-generali-r1-r9", "p": "proprietario dipendenze servizi operazioni collettive"}, {"t": "9. Esempi di costruzione (microprogetto MSys_DF14)", "u": "MSYS_00_CLAUDE_REGOLE.html#9-esempi-di-costruzione-microprogetto-msys-df14", "p": "esempio df14 query form sottoform report"}, {"t": "10. Salvataggi di .git e .gitignore", "u": "MSYS_00_CLAUDE_REGOLE.html#10-salvataggi-di-git-e-gitignore", "p": ".git gitignore metadati aa_salvataggi"}, {"t": "11. Indice delle regole (generato)", "u": "MSYS_00_CLAUDE_REGOLE.html#11-indice-delle-regole-generato", "p": "indice alfabetico sommario sommario gerarchico"}], "k": "regole di programmazione regole claude regole generali"}, {"t": "INDICE ALFABETICO", "u": "MSYS_00_INDICE_ALFABETICO.html", "n": "indice A-Z e sommario delle regole, da CLAUDE.md, sezione 11", "c": [{"t": "11. Indice delle regole (generato)", "u": "MSYS_00_INDICE_ALFABETICO.html#11-indice-delle-regole-generato", "p": "indice alfabetico sommario sommario gerarchico"}], "k": "indice alfabetico indice sommario indice delle regole a-z regole claude"}, {"t": "Livello 0 - Master plan generale", "c": [{"t": "Master plan generale", "u": "MSYS_00_MASTER_PLAN.html", "n": "vista dall'alto", "c": [{"t": "00 Come aggiornare o ricostruire MSYS (da leggere per primo)", "u": "MSYS_00_MASTER_PLAN.html#00-come-aggiornare-o-ricostruire-msys-da-leggere-per-primo"}, {"t": "00b NAVIGATORE: ricostruzione di tutto da GitHub", "u": "MSYS_00_MASTER_PLAN.html#00b-navigatore-ricostruzione-di-tutto-da-github"}, {"t": "01 Finalita'", "u": "MSYS_00_MASTER_PLAN.html#01-finalita"}, {"t": "01b Regole generali valide per tutti i microprogetti", "u": "MSYS_00_MASTER_PLAN.html#01b-regole-generali-valide-per-tutti-i-microprogetti"}, {"t": "01c Workflow: procedure e cartelle", "u": "MSYS_00_MASTER_PLAN.html#01c-workflow-procedure-e-cartelle"}, {"t": "01d Servizi tra microprogetti: come si offrono e come si usano", "u": "MSYS_00_MASTER_PLAN.html#01d-servizi-tra-microprogetti-come-si-offrono-e-come-si-usano"}, {"t": "02 Struttura: cartella MASTER e microprogetti", "u": "MSYS_00_MASTER_PLAN.html#02-struttura-cartella-master-e-microprogetti"}, {"t": "02b Regole di programmazione e i 4 livelli di codice", "u": "MSYS_00_MASTER_PLAN.html#02b-regole-di-programmazione-e-i-4-livelli-di-codice"}, {"t": "03 Definizioni", "u": "MSYS_00_MASTER_PLAN.html#03-definizioni"}, {"t": "04 Mappa dei microprogetti", "u": "MSYS_00_MASTER_PLAN.html#04-mappa-dei-microprogetti"}, {"t": "05 Trasferimento degli oggetti (esportazione e importazione)", "u": "MSYS_00_MASTER_PLAN.html#05-trasferimento-degli-oggetti-esportazione-e-importazione"}, {"t": "06 Collegamenti (TB99_LINK)", "u": "MSYS_00_MASTER_PLAN.html#06-collegamenti-tb99-link"}, {"t": "07 Nomi e chiavi di estrazione (sintesi)", "u": "MSYS_00_MASTER_PLAN.html#07-nomi-e-chiavi-di-estrazione-sintesi"}, {"t": "08 Salvataggi", "u": "MSYS_00_MASTER_PLAN.html#08-salvataggi"}, {"t": "09 Progetti specifici di altri argomenti", "u": "MSYS_00_MASTER_PLAN.html#09-progetti-specifici-di-altri-argomenti"}, {"t": "10 Piano di lavoro", "u": "MSYS_00_MASTER_PLAN.html#10-piano-di-lavoro"}, {"t": "11 Decisioni aperte", "u": "MSYS_00_MASTER_PLAN.html#11-decisioni-aperte"}, {"t": "12 Aggiornamenti per anno e data", "u": "MSYS_00_MASTER_PLAN.html#12-aggiornamenti-per-anno-e-data"}, {"t": "13 Collaudo e strumenti di controllo", "u": "MSYS_00_MASTER_PLAN.html#13-collaudo-e-strumenti-di-controllo"}, {"t": "14 Confronto hash tra ufficio e casa", "u": "MSYS_00_MASTER_PLAN.html#14-confronto-hash-tra-ufficio-e-casa"}]}, {"t": "Macro struttura di MSYS", "u": "MSYS_05_STRUTTURA_E_COLLEGAMENTI.html", "n": "tutte le cartelle, con attivita', master plan e collegamenti"}, {"t": "Guida alla consultazione", "u": "MSYS_07_GUIDA_CONSULTAZIONE.html"}, {"t": "Profili Windows Terminal", "u": "MSYS_08_PROFILI_WINDOWS_TERMINAL.html"}, {"t": "Operazioni collettive", "u": "MSYS_06_OPERAZIONI_COLLETTIVE.html"}, {"t": "Repository GitHub", "u": "MSYS_09_GITHUB.html"}, {"t": "Collaudo", "u": "MSYS_03_COLLAUDO.html"}, {"t": "Collegamenti fuori MSYS", "u": "MSYS_04_COLLEGAMENTI_FUORI_MSYS.html"}, {"t": "Inventario", "u": "MSYS_01_INVENTARIO.html"}, {"t": "Collegamenti tolti", "u": "MSYS_02_COLLEGAMENTI_TOLTI.html"}]}, {"t": "Livello 1 - Applicazione MASTER", "c": [{"t": "MSYS_ATTIVA_GEST", "n": "livello 1 - applicazione MASTER: form master AA_MSys_FORM_M01_GESTIONE_OGGETTI_MASTER che carica le sottoform di tutti i microprogetti (progetti e pagine da TB40) (manca il master plan)"}]}, {"t": "Livello 2 - Microprogetti", "c": [{"t": "DF00 MSys_DF00", "u": "MICROPROGETTI/MSys_DF00.html", "n": "modello base da copiare per un nuovo microprogetto"}, {"t": "DF01 MSys_DF01", "u": "MICROPROGETTI/MSys_DF01.html", "n": "comandi e menu", "c": [{"t": "Dati raccolti - tabella visualizzaile in MarkdownPreview e copiabile direttamente in excel", "u": "MICROPROGETTI/MSys_DF01.html#dati-raccolti-tabella-visualizzaile-in-markdownpreview-e-copiabile-direttamente-in-excel"}]}, {"t": "DF02 MSys_DF02", "u": "MICROPROGETTI/MSys_DF02.html", "n": "tipi di oggetto (FORM, QUERY, TABELLE...)", "c": [{"t": "NOTE", "u": "MICROPROGETTI/MSys_DF02.html#note"}, {"t": "tabelle access e di sistema gestite", "u": "MICROPROGETTI/MSys_DF02.html#tabelle-access-e-di-sistema-gestite"}, {"t": "# IL CODICE DEL PROGETTO codice ----> $Project$Msys$DF02.00_(per la tabella MSys_DF02_TIPO_OGGETTO = TIPO OGGETTO)\\", "u": "MICROPROGETTI/MSys_DF02.html#il-codice-del-progetto-codice-project-msys-df02-00-per-la-tabella-msys-df02-tipo-oggetto-tipo-oggetto"}, {"t": "FAQ E CODICI", "u": "MICROPROGETTI/MSys_DF02.html#faq-e-codici"}]}, {"t": "DF03 MSys_DF03", "u": "MICROPROGETTI/MSys_DF03.html", "n": "quote"}, {"t": "DF04 MSys_DF04", "u": "MICROPROGETTI/MSys_DF04.html", "n": "utile"}, {"t": "DF05 MSys_DF05", "u": "MICROPROGETTI/MSys_DF05.html", "n": "(nei vecchi README: attributi della tabella)"}, {"t": "DF06 MSys_DF06", "u": "MICROPROGETTI/MSys_DF06.html", "n": "attributi della tabella"}, {"t": "DF10 MSys_DF10", "u": "MICROPROGETTI/MSys_DF10.html", "n": "utile"}, {"t": "DF11 MSys_DF11", "u": "MICROPROGETTI/MSys_DF11.html", "n": "codici di progetto"}, {"t": "DF12 MSys_DF12", "u": "MICROPROGETTI/MSys_DF12.html", "n": "utile"}, {"t": "DF13 MSys_DF13", "u": "MICROPROGETTI/MSys_DF13.html", "n": "DLL del progetto: tabelle Msys_DF13_DLL_PROGETTO, Msys_DF14_DLL_LIBRERIE, Msys_DLL_LIBRERIE; moduli MSys_DF13_Mdl01/Mdl04"}, {"t": "DF14 MSys_DF14", "u": "MICROPROGETTI/MSys_DF14.html", "n": "utile"}, {"t": "TB01 MSys_TB01_PROGETTI", "n": "progetti, tipi oggetti (TB02) ed elenco oggetti (TB03) (manca il master plan)"}, {"t": "TB06 MSys_TB06_MENU", "n": "menu: voci (TB06), funzioni (TB07), oggetti (TB08) (manca il master plan)"}, {"t": "TB12 Msys_TB12_FILES", "n": "base comune: libreria di classi (LOG, FILE, DATABASE, OGGETTI, controlli prima dell'uso cls05) da trasferire ai clienti (R3, R4); moduli interni (test, help, duplicati); form GESTIONI, registro servizi, help (manca il master plan)"}, {"t": "TB30 Msys_TB30_UTIL", "u": "MICROPROGETTI/Msys_TB30_UTIL.html", "n": "utilita' di esportazione e importazione degli oggetti tra progetti (A -> B), come soggetto principale o terzo", "c": [{"t": "NOTE", "u": "MICROPROGETTI/Msys_TB30_UTIL.html#note"}, {"t": "tabelle access e di sistema gestite", "u": "MICROPROGETTI/Msys_TB30_UTIL.html#tabelle-access-e-di-sistema-gestite"}, {"t": "FAQ E CODICI", "u": "MICROPROGETTI/Msys_TB30_UTIL.html#faq-e-codici"}]}, {"t": "TB40 MSys_TB40_PROG", "u": "MICROPROGETTI/MSys_TB40_PROG.html", "n": "archivio dei progetti in lavorazione (progetti e pagine): unica fonte di progetti e pagine della form master; le vecchie 401, 402, 501, 502 sono cancellate (06/12/2026)", "c": [{"t": "Database", "u": "MICROPROGETTI/MSys_TB40_PROG.html#database"}, {"t": "Tabelle", "u": "MICROPROGETTI/MSys_TB40_PROG.html#tabelle"}, {"t": "Chiave di estrazione", "u": "MICROPROGETTI/MSys_TB40_PROG.html#chiave-di-estrazione"}, {"t": "Usato da", "u": "MICROPROGETTI/MSys_TB40_PROG.html#usato-da"}]}, {"t": "TB99 MSys_TB99_LINK", "n": "tutti i collegamenti di tutti i microprogetti da DF01 a TB40_PROG + TREEVIEW (manca il master plan)"}, {"t": "MSys_TREEVIEW", "u": "MICROPROGETTI/MSys_TREEVIEW.html", "n": "treeview: ultimo microprogetto"}]}, {"t": "Confronto hash (ufficio / casa)", "n": "manifest del codice puro e esiti del confronto", "c": [{"t": "Manifest casa", "u": "../../../05_HASH/HASH_GIACOMO_CASA.html"}, {"t": "Manifest ufficio", "u": "../../../05_HASH/HASH_GIACOMO_UFFICIO.html"}, {"t": "Esito confronto casa", "u": "../../../05_HASH/CONFRONTO_CASA.html", "n": "risultato e differenze del confronto"}]}, {"t": "TODO - da fare e in corso", "u": "MSYS_10_TODO.html", "n": "punto di ripartenza: attive e da fare, in ordine", "c": [{"t": "ATTIVE (in corso)", "u": "MSYS_10_TODO.html#attive-in-corso"}, {"t": "TODO (in ordine)", "u": "MSYS_10_TODO.html#todo-in-ordine"}], "k": "todo da fare attive ripartire attivita in corso ripartenza"}, {"t": "DONE - attivita' eseguite", "u": "MSYS_11_DONE.html", "n": "gia' fatto: attivita' completate e commit", "c": [{"t": "ESEGUITE (DONE)", "u": "MSYS_11_DONE.html#eseguite-done"}], "k": "done eseguite fatte completate commit storico"}];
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
