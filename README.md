# PÁLINKA 🥃

![Licenc](https://img.shields.io/badge/licenc-GPL--3.0--or--later-blue)
![Platform](https://img.shields.io/badge/platform-Windows%20x64%20%C2%B7%20Linux%20(beta)-lightgrey)
![Nyelv](https://img.shields.io/badge/%C3%ADrva-Rust%20%C2%B7%20TypeScript-orange)
![Felület](https://img.shields.io/badge/launcher-14%20nyelv%20%C2%B7%20Magyar-success)

**A PÁLINKA** (készítő: **skuza**) a `larp` nagy teljesítményű, önálló Windows x64 alapján készült elágazása: kompatibilitási réteg, amely az Xbox Series címeket natívan futtatja a PC-n. A réteg a saját példányodból indul ki, és három dologban erős: magas, stabil képkocka-szám, kordában tartott VRAM, valamint egérkattintásnyi PC-beállítás.

> **Magyar olvasók figyelmébe:** a launcher felülete **Magyar** nyelven is elérhető (Beállítások → Játék és útvonalak → Launcher nyelve), és magyar Windows esetén automatikusan magyarul indul. Angol változat: [README.en.md](README.en.md).

## Tartalom

- [Mi ez?](#mi-ez)
- [Jogi helyzet](#jogi-helyzet)
- [Közösség és támogatás](#közösség-és-támogatás)
- [Követelmények](#követelmények)
- [Gyors kezdés](#gyors-kezdés)
- [A grafikus launcher](#a-grafikus-launcher)
- [Első személyű kamera](#első-személyű-kamera)
- [HDR](#hdr)
- [Linux](#linux)
- [Parancssor](#parancssor)
- [Felskálázás és képgenerálás](#felskálázás-és-képgenerálás)
- [PC-beállítás és modok](#pc-beállítás-és-modok)
- [Ultrawide](#ultrawide)
- [Billentyűzet és egér](#billentyűzet-és-egér)
- [Fotó üzemmód és képernyőhatások](#fotó-üzemmód-és-képernyőhatások)
- [Teljesítmény](#teljesítmény)
- [Shader-előkészítés](#shader-előkészítés)
- [Akadozó képkockák diagnosztizálása](#akadozó-képkockák-diagnosztizálása)
- [Fordítás forrásból](#fordítás-forrásból)
- [Licenc és köszönet](#licenc-és-köszönet)

## Mi ez?

A PÁLINKA egy kompatibilitási réteg, amely az Xbox Series cím natív Windows-on való futtatását valósítja meg: betölti a címet, HLE modulokon keresztül szolgálja ki a konzol API-jait, a Direct3D 12 felett pedig saját, kézzel írt vagy a réteg saját fordítókimenetéből származó helyettesítő HLSL shaderjeivel jeleníti meg. A cél nem a konzol tökéletes afterázata, hanem a lehető legjobb PC-s élmény: minél több renderelt képkocka, minél stabilabb VRAM-kihasználás, minél kevesebb kézimunka a beállításokkal.

## Jogi helyzet

**Ez a tároló és a kiadott ZIP nem tartalmaz eredeti játékfájlokat, játékkódot, assetet, mentést, gyorsítótárat vagy tulajdonosi SDK-binárist.** A játékot saját, jogszerű példányból kell biztosítanod. A projekt független a cím fejlesztőjétől és kiadójától. A réteg helyettesítő shaderjeit kézzel írták, vagy a réteg saját shaderfordítási kimenetéből adaptálták; részletek a forrásfa `shaders/replace/README.md` fájljában.

## Közösség és támogatás

- Csevegés, segítség, hírek: [PÁLINKA a Fluxeren](https://fluxer.gg/KWtkSeP9)
- Fejlesztés támogatása: [Ko-fi](https://ko-fi.com/skuza)
- Ha a GitHub egyszer elérhetetlen, a launcher automatikusan a tükörről tölti le a kiadásokat.

## Követelmények

- **Minimum GPU:** NVIDIA **RTX** vagy AMD **Radeon RX 6000+ (RDNA 2+)**, mindkettőnél **legalább 8 GB VRAM**. Az NVIDIA RTX a tesztelt Windows-konfiguráció. Mesh shadert nem támogató GPU-kon objektumok hiányozhatnak.
- ⚠️ Az AMD Radeon-támogatás kísérleti (RDNA 2 vagy újabb). Még erős GPU-kon is előfordulhat összeomlás, hiányzó textúra vagy indulási hiba. Kezdd FSR és képgenerálás nélkül.
- Egyes Radeon RX 7000 kártyákon az autóüveg-shader alapból be van kapcsolva; RX 6000, RX 9000 és ismeretlen Radeon eszközök kihagyják, mert egyes meghajtók fordítás közben megakadnak. Ilyenkor az autószélvédő sötét vagy villódzó lehet. `LARP_AMD_GLASS_PREPASS=0` beállítással más Radeon kártyákon is kikapcsolható.
- Windows 10 vagy 11 x64, x86-64-v3 CPU AVX2 támogatással. Kísérleti Linux-támogatás: [Linux útmutató](linux/README.md).
- Direct3D 12-kompatibilis GPU és meghajtó: enhanced barriers, Shader Model 6.6, Resource Binding Tier 3 (direkt descriptor-indexelés), 32 sávos wave-ek. A hardveres sugárkövetéshez DXR kell. ([D3D12 descriptor-indexelési követelmények](https://microsoft.github.io/DirectX-Specs/d3d/HLSL_SM_6_6_DynamicResources.html#device-capability).)
- Windowson a Microsoft Direct3D 12 Agility SDK 1.620.2 az futtatható fájl mellett. A letöltő DLSS-t, FidelityFX-t, Streamline-t és SDL3-t is kínál a használt funkciókhoz.

## Gyors kezdés

**Telepített változat (felhasználónként):** töltsd le a `PALINKA-Setup.exe`-t és a `SHA256SUMS.txt`-t ugyanarról a kiadásról, és futtatás előtt hasonlítsd össze a hash-t:

```powershell
Get-FileHash -Algorithm SHA256 .\PALINKA-Setup.exe
```

Válassz dedikált PÁLINKA-mappát a telepítéshez.

**Hordozható változat:** töltsd le a `palinka-win64.zip`-et és a `SHA256SUMS.txt`-t, ellenőrizd a hash-t, majd csomagold ki egy írható mappába, amely **nem** a játék mappája. Ha a launcher beállításait a futtatható fájl mellett akarod tartani, hozz létre egy üres `palinka-portable.txt` fájlt a `palinka-launcher.exe` mellé az első indítás előtt; a meglévő mentések és beállítások a helyükön maradnak.

Az új telepítések a Windows megjelenítési nyelvét követik, magyar Windows esetén tehát magyarul indulnak. A nyelv bármikor váltható: **Beállítások → Játék és útvonalak → Launcher nyelve** (14 nyelv, köztük **Magyar**), vagy visszaállítható a **Rendszer alapértelmezés**. Ez csak a launchert érinti; a játéknak saját szöveg- és feliratbeállítása van.

Ha több kontroller is csatlakoztatva van, az **Auto** mód ellenőrzi az átrendező szoftverek duplikált bemenetét; ez PlayStation-gomboknál és ravaszoknál kb. 16 ms késleltetést okozhat. Ha egy PlayStation-kontroller nem reagál, telepítsd az **SDL3**-at a **Futtatókörnyezetek** alatt, és válaszd az **SDL** módot a **Beállítások → Irányítás → DualSense kontroller → PlayStation bemenet** részben. Ha az egérkurzor vezérlés közben látszik, próbáld a `LARP_HIDE_PAD_CURSOR=1` értéket; a `bindings.ini` játék közben is szerkeszthető, a játék automatikusan újratölti.

A nyitó videókhoz kapcsold ki a **Beállítások → Játék és útvonalak → Bevezető videók kihagyása** opciót. Régebbi verzióra visszalépni a **Beállítások → Játék és útvonalak → Korábbi verziók** részben lehet (v0.4.15-től); ez a launchert és a futtatóréteget együtt váltja, a játék fájljai, mentései és gyorsítótárai a helyükön maradnak.

## A grafikus launcher

Tartsd a `palinka-launcher.exe`-t a `palinka.exe` mellett. Indulás után a **Lejátszás** lapon válaszd ki a játék mappáját, és a **Futtatókörnyezetek** alatt telepítsd az ajánlott fájlokat; a hibás ellenőrzésű elemeket a **Javítás** gombbal tudod helyrehozni. A grafikai beállítások a **Lejátszás** lapon, a billentyűkiosztások a **Beállítások → Irányítás** alatt módosíthatók, és automatikusan mentődnek. Ha a launcher a Microsoft Edge WebView2 futtatókörnyezet hiányát jelzi, telepítsd vagy javítsd az Evergreen Runtimeot, majd nyisd újra a launchert; a `palinka.exe` parancssor WebView2 nélkül is működik.

## Első személyű kamera

Az első személyű FOV az támogatott 1.0.2.1-es futtatható fájlt igényli. Nyisd meg a **Beállítások → Grafika → Első személyű FOV** opciót, vagy használd a játék közbeni **F10 → HDR és effektek** panelt. Az **Alapértelmezett** megtartja az eredeti kamerát; 70°–120° között választhatsz szöget, ami 16:9 képernyőn vízszintes alapértelmezett szögnek számít. A zoom és a kameraeffektek változtathatják a tényleges látómezőt. **F7**: kameramód váltása a támogatott buildeken.

## HDR

Kapcsold be a HDR-t Windowsban, engedélyezd a **HDR10**-et a **Beállítások → Grafika** részben, majd indítsd újra a játékot. A négy csúszka ott, vagy élőben az **F10 → HDR és effektek** panelen állítható. Az **Alapértelmezett** megtartja a játék saját képbeállításait; a többi érték minden alkalmazáskor felülírja a játék HDR-menüjét.

- **HDR csúcsfényesség** (`hdr_peak_brightness`): a legvilágosabb csúcsok. 400–2000 nit között 100-as lépésekben, valamint 2500, 3000 és 4000 nit választható; a játék alapértelmezése 1000.
- **HDR fekete szint** (`hdr_black_level`): a árnyékok mélysége; alacsonyabb érték mélyebb feketét ad.
- **HDR fényerő** (`hdr_brightness`): az összfényerő a csúcskorláton belül. Mindkét csúszka 0-tól 100-ig, 5-ös lépésekben, alapértelmezés 50.
- **HDR HUD fényerő** (`hdr_paper_white`): a HUD, menük és rétegek fényerőssége: 80, 100, 120, 150 (alap), 180, 203, 250, 300, 400 vagy 500 nit. Közvetlen `palinka.exe` indításnál a `LARP_HDR_PAPER_WHITE` 80–500 között elfogadott; a launcher törli a változót, ezért onnan indítva a csúszkát használd.

Ha a kép elhalványul, változtass egy HDR-értéket az F10 panelen, majd állítsd vissza. A játék a világ megjelenése után rövid idővel egy képkockás fekete-szint korrekcióval frissíti a HDR-beállításait (`LARP_HDR_REFRESH=0` kapcsolja ki ezt a kerülőmegoldást).

## Linux

Windows és Linux ugyanazt a Tauri-launchert használja. Linuxon telepítsd a GTK 3-at és a WebKitGTK 4.1-et, csomagold ki a `palinka-linux-x86_64.tar.gz`-t Linuxos fájlrendszerre, és a kicsomagolt `palinka` mappából indítsd a `./palinka-launcher` parancsot. A **Rendszer** lapon válassz umu-s Proton vagy inicializált Wine-prefix futtatókörnyezetet, majd futtasd a **Beállítások ellenőrzése** lépést. A Linux-támogatás kísérleti; a függőségek, kézi frissítés és parancssori segítők a [Linux útmutatóban](linux/README.md) vannak.

## Parancssor

Nyiss PowerShell-ablakot a kicsomagolt mappában. Az alábbi példa letölti a Direct3D futtatókörnyezetet, a DLSS-t, a Streamline-t, az MFG-Unlockert (RTX 20/30/40 DLSS képgeneráláshoz), a FidelityFX-et és az SDL3-at. A letöltő rögzített SHA-256 kivonatokat ellenőriz, és melléjük menti a felső szintek licencszövegét.

```powershell
.\scripts\get-runtimes.ps1 -Components D3D12,DLSS,Streamline,MFG,FSR,SDL3
$env:LARP_DLSS_PATH = Join-Path $PWD.Path 'dlss'
$env:LARP_STREAMLINE_DIR = Join-Path $PWD.Path 'streamline'
$env:LARP_MFG_UNLOCKER = Join-Path $PWD.Path 'mfg\MFGUnlocker.dll'
$env:LARP_FSR_PATH = Join-Path $PWD.Path 'fsr'
$env:LARP_RESOLUTION = '1920x1080'
$env:LARP_FRAME_RATE = '60'
.\palinka.exe run 'F:\Games\Xbox Series Title\game_scarlett_master.exe' --execute --console series-s
```

Futtasd a `.\palinka.exe config` parancsot az aktív adat- és gyorsítótár-útvonalak listázásához. Windowson az alapértelmezés `%LOCALAPPDATA%\larp\data` és `%LOCALAPPDATA%\larp\cache`; ha a `palinka.exe` mellett már létezik `data` vagy `cache` mappa (hordozható telepítés), azt használja a rendszer, és a launcher is azt veszi fel az első futtatáskor. A `LARP_DATA_DIR` és `LARP_CACHE_DIR` változókkal egyéb hely adható meg.

## Felskálázás és képgenerálás

### DLSS 5 neurális renderelés

Kísérleti, alapból ki van kapcsolva. Natív Windowsot, aktív felskálázót és aktuális NVIDIA-meghajtót igényel; a modellt a **Futtatókörnyezetek beszerzése** telepíti. Az RTX 50 és az ismert RTX PRO Blackwell GPU-k aláírt NVIDIA-modellt és NGX-megerősítést kérnek; az RTX 20/30/40 és az ismert RTX A-sorozat/Ada GPU-k az aláírt modellt preferálják, és 610.88 vagy újabb meghajtóval a SHA-256-tel ellenőrzött openNR tartalékot is használhatják. A modellszám önmagában (pl. RTX 5000) nem azonosítja az architektúrát.

### Natív DLSS képgenerálás RTX 20/30/40/50 GPU-kon (beépített MFG-Unlocker)

NVIDIA RTX GPU-kon a launcher az [Universal MFG-Unlocker v1.7.3](https://github.com/dashdogy/MFG-Unlocker) eszközt közvetlenül az NVIDIA Streamline mellé integrálja, így **natív DLSS képgenerálás (2×–4×) és NVIDIA Reflex** érhető el, az FSR-képgenerálásnál látványosan jobb minőségben:

```ini
upscaler = dlss
upscaler_mode = quality
frame_generator = dlss
frame_generation = 2x
reflex = on
```

- A **játék alapértelmezése (TAAU)** a játék saját felskálázóját használja (1920×1080 kimeneten 1280×720 renderelés); a meglévő `upscaler = off` beállítások ezt megtartják.
- Az `upscaler_mode` értékei: `native` (DLAA), `ultra quality`, `quality`, `balanced`, `performance`, `ultra performance`.
- Series S DLAA-hoz válassz legfeljebb 2560×1440 kimenetet, majd DLSS + Natív/DLAA módot. A Natív mód Series S-en kísérleti, és memóriahiány esetén Quality módra esik vissza.
- DLSS, FSR vagy XeSS esetén az Auto Series S-n Quality, Series X-en Performance módot választ. A skálázott renderméretek whole 16 pixelos csempékre kerekítődnek, hogy a tükrözési bufferek illeszkedjenek: 1920×1080 mellett Quality 1280×720, Performance 960×544 renderelést jelent (Series X Performance 3840×2160-nál 1920×1088). A DLAA a pontos kimeneti felbontást használja. A launcher minden mód mellett kiírja a várható bemeneti méretet; az **F9** mutatja a tényleges render- és kimeneti méretet.
- **XeSS képgenerálás:** telepítsd az **Intel XeSS**-t a **Futtatókörnyezetek** alatt, állítsd a **Képgenerálást** **2x**-re, majd NVIDIA vagy AMD GPU-n válaszd a **XeSS** képgenerátort, és indítsd újra a játékot. A felskálázó maradhat DLSS; ez az Intel swapchainjét választja, és kihagyja az MFG-Unlockert.
- Az **F9 teljesítménypanel mérete** a **Grafika** vagy az **F10 → HDR és effektek** panelen 75%–200% között állítható (alap 100%; `LARP_PANEL_SCALE`, pl. `125%`, felülírja).
- Az FSR felskálázóként és képgenerátorként is elérhető (`frame_generator = fsr`, `frame_generation = 2x`). Az alábbi teljesítményszámok natív renderelt képkockákat mutatnak, képgenerálás kikapcsolva.

## PC-beállítás és modok

A launcher **PC-beállítás** lapja az összeomlások és alacsony képkockaszám tipikus okait vizsgálja: lapozófájl, NVIDIA shader-gyorsítótár-profil, melyik GPU futtatja a `palinka.exe`-t két GPU-s gépekben, hardveres GPU-ütemezés, meghajtóverzió, játék fájlok, kontroller-átrendezők, overlay-ek, RAM- és lemezterület, valamint a videomemória-kapacitás beállításai. Az **összes ajánlás alkalmazása** egy lépésben javítja azokat, amelyekhez rendszergazdai jóváhagyás és újraindítás kell. A korábbi telepítésből érkezők mentései ugyanitt importálhatók, a PÁLINKA saját mentéseinek biztonsági mentése mellett.

A **Modok** lapon nyisd meg a mappát, és a megbízható `.dll`/`.asi` fájlokat másold közvetlenül a `palinka.exe` melletti `mods` mappába, majd frissítsd a listát a launcherben. A módok hozzáférnek a fájljaidhoz és kódot futtatnak a gépeden; a játék indítása előtt kapcsoljuk ki/be a modokat, és a következő indítás alkalmazza őket. A natív modok és a **VISE** külön kezelnek: a natív modok kikapcsolása a VISE-t aktívban hagyja, annak loaderét, pluginjait és szkriptjeit a saját szekciójában kezeld; a Luau-szkriptekhez `vise-luau.asi` kell. Parancssorban a `LARP_MODS_DIR` keresési mappát ad hozzá, a `LARP_NO_MODS=1` kikapcsolja a natív modokat.

## Ultrawide

Kapcsold be az **Ultrawide** funkciót a Grafika oldalon (vagy állítsd a `LARP_ULTRAWIDE=1` értéket), és játssz a monitorod saját felbontásában: 21:9, 32:9 vagy bármilyen más képarány, a HUD és a menük hozzá igazítva. A megoldás a beépített VI-Ultrawide ([outcome](https://github.com/outcome/VI-Ultrawide)), a `palinka.exe`-be integrálva, `dxgi.dll` nélkül; opciói (rögzített `res_x`/`res_y`, `fov_scale`, `hud_scale`, `disable_upscaling`, …) a `palinka.exe` melletti `ultrawide\uw-options.ini` fájlban keletkeznek az első bekapcsolt indításkor. Alapból ki van kapcsolva; 16:9-es játékosnak semmi teendője nincs.

**Ultrawide és 16:10 monitorok:** válassz **3440×1440** vagy 16:10-es felbontást, vagy állíts `LARP_RESOLUTION`-t (pl. `3440x1440`). Ezek az előbeállítások a VI-Ultrawide felbontás-, képarány- és UI-javításait automatikusan használják, még kikapcs Ultrawide mellett is, és figyelmen kívül hagyják az `uw-options.ini`-t. Visszaálláshoz kapcsold ki az Ultrawide-ot, és válassz Alapértelmezett vagy 16:9 felbontást.

## Billentyűzet és egér

A PÁLINKA natív 1:1 nyers egércélzást, ülésfüggő jármű/hajó/repülő-irányítást, sebészi pontosságú natív akciókat (`H` fényszórók, `G` dobás/robbantás, `X` vállváltás, `Ctrl` víz alatti merülés, `RMB` drive-by célzás fékezés nélkül, görgős fegyver váltás, 0 ms-os minijáték-jobbkar-érzékelés), PC-s billentyű- és PlayStation-gombpromptokat, valamint élő, játékbeli **`F10 → Irányítás`** szerkesztőt ad.

A kontroller-sémád változatlan marad. Az alap billentyűkiosztásban **Shift** futás, **Space** ugrás vagy kézifék, **Ctrl** guggolás/dőlés, **N** kürt, **Enter** menümegerősítés. Ismételt koppintások automatizálásához rendeld a **Shift**et **Auto-sprint billentyűhöz**, és válassz **Tap A** sprint módot. A kontroller-visszajelzés némításához állítsd a **Rezgés és haptika erősségét** 0-ra.

**Részletes ravasznyomás:** stabil ravaszt igénylő minijátékokhoz tartsd az **U**-t (LT) vagy az **O**-t (RT); mindkettő 50%-ról indul, és a felső számsorral állítható.

| Tartva | Csökkentés | Növelés |
| --- | --- | --- |
| **U** (LT) | **7** | **8** |
| **O** (RT) | **9** | **0** |

Egyszerű promptokhoz, jármű-interakciókhoz vagy nem érzékelő minijátékokhoz tartsd egyben az **Alt**ot (a **RightStickMouse** alapmódosítója). Két ravasz különböző szinteken egyszerre tartható; például a motortartományhoz tartsd az **Alt + O**-t, koppints a **9**/**0**-ra, majd tartsd tovább. A meglévő billentyűrendelések elsőbbséget élveznek; két ravazsos minijátékokban az egérgombok nyomva tartva fokozatosan emelik, elengedve csökkentik a nyomást.

**Repülés:** billentyűs vezetés mellett **W/S** gáz, **Shift/Ctrl** állásszög, **Q/E** oldalirány, **G** futómű. A gáz a előre/hátra kötéseket követi; válassz két nem ütköző pitch-billentyűt a **Járművek és repülők** alatt.

- **Élő gyorsbillentyűk:** `F5` gyalogos mód kapcsoló · `F6` kurzorzárolás · `F7` első személyű nézet · `F8` járműkamera auto-center (`auto` 1,5 s / `off` / `on`) · `[` / `]` élő AimSensitivity · `F9` teljesítmény-HUD · `F10` beállítások és élő irányítás · `Alt+Enter` keret nélküli teljes képernyő.

## Fotó üzemmód és képernyőhatások

A fotó üzemmód rögzítése teljes felbontású SDR PNG-t ment a PÁLINKA aktív adatmappája alatti `screenshots` mappába (`.\palinka.exe config` mutatja az útvonalat; `LARP_DATA_DIR`-rel módosítható). A HDR10 felvételek SDR-re konvertálódnak.

A **Beállítások → Grafika → Utófeldolgozás és képernyőhatások** szekcióban (és a `settings.ini` valamint a játékbeli `F10` menüben) a következők kapcsolhatók:

- **Motion Blur** (`motion_blur`) — kamera- és objektummozgás-elmosódás.
- **Depth of Field** (`depth_of_field` / `LARP_DEPTH_OF_FIELD=0`) — *kísérleti*; kikapcsolja az élességcsökkenést.
- **Vignette** (`vignette` / `LARP_VIGNETTE=0`) — *kísérleti*; kikapcsolja a sarok-sötétítést.
- **Aim & Speed Vignette** (`aim_vignette` / `LARP_AIM_VIGNETTE=0`) — *kísérleti, 1.0.2.1 build*; a célzási/gyors haladási vignettát és expozícióváltást kapcsolja ki.
- **Dark Screen Edges** (`dark_edges` / `LARP_DARK_EDGES=0`) — *kísérleti, részleges*; a képernyő széleinek sötét átmeneteit távolítja el.
- **Heat Haze** (`heat_haze` / `LARP_HEAT_HAZE=0`) — *kísérleti*; a hőtüremkedés torzítását kapcsolja ki, az égbolt és a légköri szóródás érintetlenül hagyásával.

Az öt shader/kapcsoló alapból **be van kapcsolva**, így a cím képe és a shader-gyorsítótár változatlan marad, amíg ki nem kapcsoljuk őket.

## Teljesítmény

Mért környezet: **RTX 3070 8 GB** + **Ryzen 5 7600 (6C/12T)**, Series S előbeállítás, **1920×1080**, **DLSS Quality (Preset K)**, **hardveres sugárkövetés be**, **natív/képgenerálás ki**, 8 al-render munkás, felmelegített gyorsítótárakkal.

### PÁLINKA v0.4.0 az eredeti larp-alap `v1.2.6-rc.2` ellen (azonos meleg futtatás)

| Teszt | **PÁLINKA v0.4.0** | Alap `v1.2.6-rc.2` | Nyereség |
| --- | ---: | ---: | ---: |
| Város — medián (120 s nyílt világ) | **30,4 fps** (33,0 ms) | 25,4 fps (39,4 ms) | **+19,7%** (+5,0 fps / −6,4 ms) |
| Város — azonos draw-szám (8,4k–9,1k) | **29,8 fps** | 26,0 fps | **+14,6%** (+3,8 fps) |
| Város — 1% low (p99 képidő) | **23,4 fps** (42,8 ms) | 20,4 fps (49,1 ms) | **+14,7%** (+3,0 fps) |
| Város — CPU előkészítés | **3,9 ms** | 6,3 ms | **−38,1%** (−2,4 ms) |
| Prólogus — medián | **47,0 fps** | 43,2 fps | **+8,8%** (+3,8 fps) |
| Prólogus — 1% low | **36,2 fps** | 33,0 fps | **+9,7%** (+3,2 fps) |
| Prólogus — VRAM-csúcs | **6 122 MB** | 6 414 MB | **−292 MB** |

### Determinisztikus prólogus-átvezetés (történeti haladás)

| Mérték / draw-sáv | Eredeti `cnf` v2 | **PÁLINKA v0.2.2** | **PÁLINKA v0.3.0 (Fat LTO + PGO)** | Nyereség az eredetihez |
| --- | ---: | ---: | ---: | ---: |
| Összes medián FPS | 40,20 fps (25,60 ms) | 49,70 fps (20,10 ms) | **49,70 fps** (20,10 ms) | **+23,6%** (−5,50 ms) |
| Összes átlag FPS | 36,34 fps | 45,59 fps | **47,11 fps** | **+29,6%** |
| 500–2000 draw (belső terek) | 43,80 fps (23,90 ms) | 52,50 fps (19,10 ms) | **55,20 fps** (18,10 ms) | **+26,0%** |
| 3000–4500 draw (nagy szabadtér) | 27,60 fps (36,20 ms) | 35,90 fps (27,80 ms) | **38,60 fps** | **+39,9%** |
| 4500–7000 draw (csúcskomplexitás) | 31,50 fps (31,70 ms) | 35,90 fps (27,80 ms) | **36,90 fps** | **+17,1%** |
| Világba lépés ideje | 60,5 s | 52,4 s | **42,4 s** | **−29,9%** |
| VRAM-csúcs | 7511 MB | 7428 MB | **6415 MB** | **−1096 MB** |

### Azonos útvonalú `v0.2.2` → `v0.3.0` fejlődés (`LARP_CARD_TIMES=1`, `-Fast`)

| Build | Medián | Átlag | 1% low | CPU előkészítés | 500–2000 draw | 3000–4500 draw |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| v0.2.2 alap | 38,70 fps | 39,67 fps | 25,40 fps | 6,20 ms | 49,50 fps | 30,20 fps |
| **v0.3.0 (Fat LTO + PGO)** | **50,00 fps** | **47,14 fps** | **33,40 fps** | **3,00 ms** | **55,70 fps** | **37,60 fps** |
| Nettó nyereség | **+11,30 fps (+29,2%)** | +7,47 fps | +8,00 fps (+31,5%) | −3,20 ms | +6,20 fps | +7,40 fps (+24,5%) |

### Nyílt világnyi terheléses teszt (`v0.3.0`, 15 s bemelegítés + 120 s mérés, 7000+ draw)

- **Összesen:** **33,00 fps** medián (30,30 ms), **32,96 fps** átlag, **48,4 s** világba lépés, **5867 MB** VRAM-csúcs; az NVIDIA DXCache-trimmer akár ~3,0 GB rendszer-RAM-munkakészletet szabadít fel, a `sendprep` képkockánként legfeljebb 1,29 ms CPU/GPU-átfedést nyer.
- **Draw-sávok szerint:** 3000–4500: **37,70 fps** · 4500–7000: **33,10 fps** · 7000+: **32,00 fps** (31,30 ms).

A fenti eredmények mögött a Sprintek 1–8 (D3D12 parancslista-beküldések 152,5-ről 78 lista/képkockára szorítása, több mint 28 000 statikus DXIL-utasítás eltávolítása bitre pontos `SV_Position`-invariancia megtartásával) mellett a v0.3.0 Fat LTO + prólogus/város PGO (x86-64-v3), DXR-gyorsítások, zárolás-mentes descriptor-útvonalak, 8 GB-os méret szerint vágott VRAM-heap-elrendezések, osztott `sendprep`-beküldések, a Gimzzy v3.0.0 hangreccsenés- és memóriaszivárgás-javító csomag, valamint shaderfordítási pontosítások állnak. Részletek a [changelogban](CHANGELOG.md).

## Shader-előkészítés

A launcherekbe épített offline shader-előfordítás parancssorból is futtatható az aktív `LARP_CACHE_DIR\shaders` gyorsítótárba:

```powershell
.\palinka.exe prepare-shaders 'F:\Games\Xbox Series Title' --pipelines
```

A **Beállítások → Haladó → Shader-előkészítés** részen választható módból **Teljes** a launcher alapértelmezése; a **Kiegyensúlyozott** a korábbi rajzokban szereplő grafikus és compute shadereket, a **Gyors** csak fordít, pipeline-előkészítés nélkül. Parancssorban: `--prepare-mode full|balanced|fast` (CLI-alap a Gyors; a régi `--pipelines` jelző a Teljest választja, és nem kombinálható móddal).

## Akadozó képkockák diagnosztizálása

Ismétlődő GPU-összeomlás esetén engedélyezd a **Beállítások → Haladó → GPU-összeomlás részletei** opciót, majd indítsd újra a játékot; a diagnosztika többletterheléssel jár, gyűjtés után kapcsold ki. Parancssorból `LARP_D3D12_DRED=hw` ad hardveres breadcrumbokat támogatott eszközökön.

A frissítéskor megtartott shader-gyorsítótár miatt a v0.7.7-re váltás egy shader-újrafordítást igényel; a későbbi frissítések vissza tudják hasznosítani a változatlan fordításokat, ha a GPU-profil és a beállítások egyeznek. A pipeline-manifeszt frissülése miatt az első indítás hosszabb lehet, és amíg van szabad RAM és commit-terület, a korábban használt pipeline-ok és árnyékvetők betöltődnek.

A napló az indítás után 65 ms vagy hosszabb képidőket jelzi; keress `hitch: frame interval` és `DLSS frame generation: paused` sorokat. Minden hitch-jelentés megmutatja az előkészítés alatt másolt adatmennyiséget és időt (`copies_ms`, `copies_mb`), valamint a visszamásolást (`copyback_ms`, `copyback_mb`); a munkások képkockahatárokon át dolgozhatnak, ezért több azonos nézetből származó jelentést hasonlíts össze, mielőtt a lassulást a másolásnak tulajdonítod.

Hibakeresési környezeti változók (mindegyik után indítsd újra a játékot):

| Változó | Hatás |
| --- | --- |
| `LARP_HITCH_MS=100` | 100 ms vagy hosszabb képkockák naplózása; `0` kikapcsolja. |
| `LARP_HOST_RAM_FLOOR_MB=768` | Új opcionális GPU-másolatok kihagyása 768 MiB szabad rendszermemória alatt (alapból ki). |
| `LARP_THIN_PRIORITY=normal` | Fordítószál-prioritás és Windows-energiarendezés visszaállítása. |
| `LARP_THIN_PRIORITY=normal-unthrottled` | Normál prioritás az alap energia-politikájával, a prioritásöröklés elkülönített teszteléséhez. |
| `LARP_BG_ECORES=0` | Háttér-E-magakra helyezés kikapcsolása hibrid CPU-kon. |
| `LARP_ADAPTIVE_MIP_LIMITS=1` | Kísérleti: lassú képkockák után legfeljebb négyszeres textúra-kérés keretesenként, RAM/VRAM-nyomásra visszaáll. |
| `LARP_IN_WORLD_PIPELINE_WORKERS=2` | Indítás utáni pipeline-munkások száma legfeljebb kettő. |
| `LARP_LAZY_PIPELINES=1` | Teljes pipeline-lista visszajátszásának kihagyása; a simább első jelenéslátogatásért hagyd ki. |
| `LARP_PIPELINE_BANNER=startup` | Fordítási folyamatjelző csak indítás közben. |
| `LARP_KEEP_GRAPHICS_PIPELINES=base` | Extra alap pipeline-ok RAMban tartása; `all` a quad-variánsokat is hozzáveszi. |
| `LARP_RR_PREWARM_SR=0` | Tartalék felskálázó korai létrehozásának kihagyása nagy memóriájú GPU-kon. |
| `LARP_DLSS_KEEP_SR=1` | Super Resolution bent tartása Ray Reconstruction mellett minden GPU-n. |

Az ütemezés, pipeline-megtartás és hosszú-képkocka-diagnosztika a [recompdev/Tequila v0.1.0](https://github.com/recompdev/tequila/tree/b1bafc74a939a183e36f98b175cb277c15a50b1f) munkáin alapul (GNU GPL).

## Fordítás forrásból

Telepítsd a Rustot (rustup), a Visual Studio Build Tools C++ x64 munkaterheléssel és Windows SDK-t, valamint egy x64 DirectX Shader Compilert; a Rust-eszközlánc a `rust-toolchain.toml`-ban rögzített. A `DXC` változóval választhatsz fordítót. A launcherhez Node.js 24, pnpm 11 és WebView2 kell; a Windows-telepítőhöz NSIS.

Ellenőrzések a tároló gyökeréből, PowerShellben (a launcher-ellenőrzés a zárolt függőségeket telepíti, a webes UI-t felépíti, majd a Tauri-teszteket fordítja; játék fájlok nem kellenek):

```powershell
.\scripts\check.ps1                   # Futtatóréteg és launcher
.\scripts\check.ps1 -Scope Runtime    # Csak futtatóréteg
.\scripts\check.ps1 -Scope Launcher   # Csak launcher
.\scripts\tests\build-release.ps1     # Ideiglenes csomagolási fixture-ök
```

Build áthelyezésekor tartsd a `shader-replace` mappát a `palinka.exe` mellett; egyedi Cargo célkönyvtár esetén azzal kiválasztva buildelj, hogy a shader-állomány illeszkedjen, vagy használd a `LARP_SHADER_REPLACE` változót. A helyettesítő shaderek legfeljebb négy DXC-munkással fordulnak; soros fordításhoz `cargo build -j 1`. Tiszt checkout csomagolásához futtasd a kiadási szkriptet (helyi, nem commitolt buildhez `-AllowDirty`):

```powershell
.\scripts\build-release.ps1
```

A szkript `-C target-cpu=x86-64-v3` beállítással fordítja a `palinka.exe`-t, és a `palinka-launcher.exe`-vel valamint a helyettesítő shaderekkel együtt a `dist\` mappába írja a hordozható mappát, a ZIP-et, a telepítőt és a kivonatokat. `-SkipInstaller` hordozható buildhez, `-TargetDir` dedikált Cargo-kimenethez, `-SkipBuild` meglévő kiadási build újracsomagolásához.

## Licenc és köszönet

A PÁLINKA **GPL-3.0-or-later** licencű. A harmadik felek forrásai megtartják saját, felső szintű megjegyzéseiket. Minden bináris kiadás mellé az adott build pontos forrásához egyenértékű, ingyenes hozzáférést kell biztosítani, a szkriptekkel, shader-forrásokkal és launcher-forrásokkal együtt; lásd [LICENSE](LICENSE) és a [GPLv3 6. szakasz](https://www.gnu.org/licenses/gpl-3.0.html#section6).

- **VIctory** (Marvisak és közreműködők) szolgáltatta az eredeti Xbox Series kompatibilitási réteget. [VIctory](https://github.com/Marvisak/VIctory).
- **XCL** (ivall és közreműködők) viselkedési referencia volt; az eredményül kapott javítások a VIctory kódjában készültek. [XCL](https://github.com/ivall/xcl).
- **@frizzynero** a shader-gyorsítótár-írási tartalék és az opcionális napsugár-árnyék csempecsomagolás ötletét és megvalósítását adta a [Whiskey v0.1.1](https://github.com/nerofrizzy/Whiskey/releases/tag/v0.1.1) alapján.
- **oVolkra** javította a 3D textúra mip-szintek elrendezését a mélységi blokkok között.
- **wh0am-i** a meleg pipeline-listák konfigurációk közötti megtartásának tervezését jegyzi.
- **borxR** mentésolvasási méretellenőrzéseket, **YCX81** launcher-diagnosztikát (fatális hiányzó importok), **CreativeNa** két helyettesítő shader fordítókompatibilitási problémáját jelentette.
- **VGLALALA** öt pixel-shadert azonosított az opcionális Radeon discard kerülőmegoldáshoz.
- **geektechniquestudios** fejlesztette a köd-csempehatár-javítást, amelyet rinsrevenge portolt.
- **Darner** (TrustNo1 és közreműködők) adta az egér-billentyűzet kötéseket, az 1:1 egérnézetet, a térkép- és menü-hookokat és az utófeldolgozási shader/kapcsoló-eltávolításokat (`depth_of_field`, `vignette`, `aim_vignette`, `dark_edges`), valamint a teljesítmény-alapvonalat.
- **larp (CNF build)** és közreműködői szolgáltatták az elágazás közvetlen forrásbázisát.
- **Community Enhanced larp** és közreműködői több portolt helyesség-, stabilitás- és teljesítményjavítást és képernyőhatás-kapcsolót adtak. [gamingwithhomie/larp](https://github.com/gamingwithhomie/larp).
- **VI-Ultrawide** (outcome) az ultrawide- és tetszőleges felbontás-támogatást adja skálázott HUD-dal (beépítve `crates/larp-ultrawide`-ként). [outcome/VI-Ultrawide](https://github.com/outcome/VI-Ultrawide).
- **Universal MFG-Unlocker** ([dashdogy/MFG-Unlocker](https://github.com/dashdogy/MFG-Unlocker)), amelyet a launcher rögzített SHA-256 ellenőrzéssel tölt le, az RTX 20/30/40 GPU-k natív Streamline DLSS képgenerálását oldja fel.
- **OceanDrive** (SpaYCo és közreműködők, GPL-3.0) adta az aszinkron PSO-fordítást, a lassú PSO-akadás diagnosztikáját, a Series S natív TAAU-tartalékot és az automatikus NVIDIA shader-heap profilt. [OceanDrive](https://oceanport.site/SpaYco/OceanDrive).
- A felső szintű **larpcity/larp** közreműködői (GPL-3.0-or-later) tucatnyi portolt CPU/GPU/DXR/shader/helyesség-javítást adtak a v0.3.0–v0.4.0 sávon. [larpcity/larp](https://github.com/larpcity/larp).
- **GIMZZY** adta a hangreccsenés-javító csomagot, a RAM/VRAM-szivárgás-javításokat és a GPU-átfedés/RT-fejlesztéseket.
- **DropItLikeItsHot**, **MiniXS** és **Boxon** járult hozzá a `LARP_FILLED_LEVELS` javításhoz, a descriptor-életciklus-javításokhoz és a FIGYELŐ/watch/spin-sleep/MCCSS-fejlesztésekhez.

---

**PÁLINKA** — felerősítve, magyarul, jó fejjel. 🥃
