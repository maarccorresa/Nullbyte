# Nullbyte

**Nullbyte** és una distribució Linux personalitzada basada en Arch Linux, pensada per oferir un sistema ràpid, lleuger, visual i molt configurable.

La prioritat és mantenir un consum de recursos baix sense convertir l'experiència en un entorn exclusivament de terminal. Nullbyte oferirà un escriptori gràfic modern i eines pròpies per configurar i ampliar el sistema.

> **Estat:** fase inicial de planificació. Les decisions descrites són l'especificació del projecte; encara s'han de validar durant el desenvolupament i les proves.

## Objectius

- Consum mínim de recursos i resposta ràpida.
- Escriptori gràfic modern basat en Wayland.
- Interfície visual sense efectes ni serveis innecessaris activats per defecte.
- Configuració gràfica i dreceres de teclat.
- Instal·lació modular: l'usuari escull quines aplicacions vol.
- Centre de control propi per gestionar el sistema.
- Temes visuals intercanviables i extensibles per la comunitat.

## Base i escriptori

| Component | Elecció | Funció |
|---|---|---|
| Distribució base | Arch Linux | Base rolling release |
| Sistema gràfic | Wayland | Sessió gràfica |
| Gestor de finestres | Hyprland | Finestres tiling, espais de treball i dreceres |
| Inici de sessió | SDDM | Inici de sessió gràfic |
| Barra i dock | Waybar | Barra superior i dock d'aplicacions |
| Llançador | Rofi | Cerca d'aplicacions i accés al Control Center |
| Terminal | Foot | Terminal lleugera nativa de Wayland |
| Shell | Fish | Intèrpret de comandes |

### Comportament de l'escriptori

- Hyprland serà l'entorn gràfic principal.
- Es prioritzarà una configuració lleugera, amb animacions i efectes prescindibles desactivats o reduïts.
- Les finestres es podran moure, redimensionar i reorganitzar amb teclat i ratolí.
- Es configuraran deu espais de treball.
- Les dreceres Super+1 fins a Super+9 canviaran als espais 1–9; Super+0 anirà al desè.
- Waybar tindrà una barra superior i un dock central d'aplicacions obertes.
- El dock serà interactiu:
  - Si l'aplicació és en un altre espai de treball, el clic canviarà a aquell espai i enfocarà la finestra.
  - Si ja és a l'espai actual, el clic la minimitzarà o ocultarà.
  - Si no està oberta, el clic iniciarà l'aplicació.
- La minimització no és una funció tradicional de Hyprland: caldrà implementar-la amb una solució pròpia i provar-la per evitar perdre finestres.
- Rofi serà el llançador d'aplicacions i donarà accés al Nullbyte Control Center.

### Foot

Foot serà la terminal predeterminada. Es vol una transparència aproximada del 85% i desenfocament del fons quan sigui compatible. Aquests valors són preferències inicials ajustables.

## Aplicacions predeterminades

| Categoria | Aplicació |
|---|---|
| Gestor de fitxers | RustyFiles (rustyfiles.com) |
| Navegador web | Vivaldi |
| Editor de codi | Sublime Text |
| Comunicació | Yapfast (client de Discord) |
| Terminal | Foot |
| Shell | Fish |

La disponibilitat, l'empaquetament i la compatibilitat de cada aplicació amb Arch Linux s'hauran de verificar abans d'incloure-la a una imatge instal·lable. Les aplicacions que no estiguin als repositoris oficials poden requerir un paquet separat.

## Nullbyte Control Center

El **Nullbyte Control Center** serà una aplicació pròpia, independent i amb interfície gràfica. També es podrà obrir des de Rofi.

La tecnologia encara no està tancada. Es prioritzarà Rust (o C si tècnicament convé més), amb criteris de rendiment, consum baix, mantenibilitat, seguretat i una interfície visual cuidada.

### Apartats

- **Dashboard:** estat general, ús de CPU i RAM, emmagatzematge, xarxa i actualitzacions.
- **Aplicacions:** cercar, instal·lar i eliminar programes.
- **Gaming:** eines i plataformes de joc opcionals; no s'instal·laran per defecte.
- **Desenvolupament:** llenguatges, editors, Git, contenidors i altres eines opcionals.
- **Seguretat:** firewall, privacitat i eines avançades opcionals.
- **Personalització:** temes, fons, icones, cursors, fonts, transparència i dock.
- **Escriptori:** opcions de Hyprland, Waybar, dreceres i finestres.
- **Sistema:** actualitzacions, controladors, serveis i configuració general.

### Instal·lació i gestió de paquets

El Control Center oferirà dues maneres de preparar el sistema:

1. **Perfils predefinits:** Minimal, Developer, Gaming, Security i Full.
2. **Selecció manual:** triar aplicacions i eines per categories.

Els perfils seran conjunts d'opcions, no paquets obligatoris. L'usuari podrà revisar i modificar la selecció abans d'instal·lar.

La interfície haurà de mostrar:
- Aplicacions instal·lades i disponibles.
- Descripció i mida estimada quan la informació estigui disponible.
- Dependències que s'afegiran o eliminaran.
- Confirmació abans de fer canvis al sistema.
- Progrés, sortida i registre de les operacions.
- Gestió d'errors i cancel·lació quan sigui segur.

Les operacions privilegiades s'executaran amb permisos explícits. La interfície no haurà d'executar ordres arbitràries com a root ni amagar què s'instal·la.

## Temes i personalització

Nullbyte inclourà diversos temes visuals:

- **Dark Minimal:** negre, gris i accent vermell.
- **Cyberpunk:** lila, blau i colors neó.
- **Light:** blanc i gris.
- **Glass:** transparències i desenfocament.
- **Nord:** blaus freds i grisos.
- **Gruvbox:** colors càlids d'estil retro.

Els temes podran modificar coordinadament Hyprland, Waybar, Rofi, Foot, notificacions, fons de pantalla, icones i cursors.

El Control Center inclourà:
- Vista prèvia abans d'aplicar un tema.
- Canvi de tema sense tancar la sessió quan sigui possible.
- Recuperació del tema anterior i tema per defecte.
- Creació, importació i exportació de temes.
- Format de paquets documentat perquè la comunitat en pugui crear i compartir.

Els temes de tercers s'hauran de validar abans d'aplicar-los, especialment si contenen scripts o configuracions executables.

## Seguretat, serveis i actualitzacions

- Configuració inicial de firewall i protecció bàsica.
- Gestió dels serveis en segon pla.
- Informació i controls de connexió de xarxa.
- Actualitzacions de seguretat.
- Eines avançades de ciberseguretat opcionals des del Control Center.
- El sistema avisarà quan hi hagi actualitzacions i l'usuari decidirà quan instal·lar-les.

Com que Arch Linux és rolling release, el mecanisme d'actualització haurà d'informar de possibles intervencions manuals. No s'aplicaran actualitzacions silenciosament.

## Gaming

Nullbyte **no instal·larà plataformes ni eines de videojocs per defecte**. Cada usuari podrà instal·lar Steam, Proton, Lutris, Heroic o altres eines des de l'apartat Gaming del Control Center.

## Principis de desenvolupament

1. **Lleugeresa primer:** evitar serveis residents i dependències innecessàries.
2. **Modularitat:** separar sistema base, escriptori, aplicacions i funcions opcionals.
3. **Transparència:** mostrar què fa cada acció i quins canvis s'aplicaran.
4. **Seguretat:** privilegis mínims i confirmació per a operacions sensibles.
5. **Accessibilitat:** controls gràfics i dreceres de teclat.
6. **Compatibilitat:** provar cada component en una instal·lació neta d'Arch Linux.
7. **Rendiment mesurable:** comparar consum en repòs, temps d'arrencada i resposta de l'escriptori.

## Full de ruta inicial

- [x] Definir Arch Linux com a base.
- [x] Escollir Hyprland com a entorn gràfic.
- [x] Definir SDDM, Waybar, Rofi, Foot i Fish.
- [x] Escollir les aplicacions predeterminades inicials.
- [x] Definir el comportament dels espais de treball i del dock.
- [x] Definir el concepte del Nullbyte Control Center.
- [x] Definir perfils d'instal·lació i selecció manual.
- [x] Definir el sistema de temes.
- [ ] Verificar disponibilitat i compatibilitat de tots els paquets.
- [ ] Dissenyar l'arquitectura del repositori i el procés de construcció.
- [ ] Crear una primera imatge de desenvolupament amb Archiso.
- [ ] Configurar i provar l'escriptori base.
- [ ] Desenvolupar el dock funcional.
- [ ] Desenvolupar el Nullbyte Control Center.
- [ ] Implementar el sistema de temes.
- [ ] Provar instal·lació, actualitzacions, rendiment i recuperació.

## Desenvolupament actual

La primera estructura de desenvolupament ja està al repositori:

- Perfil inicial d'Archiso a `archiso/`.
- Llista inicial de paquets per a la ISO x86_64.
- Configuracions inicials de Hyprland, Waybar, Foot i Fish.
- Configuració inicial de SDDM per a la sessió live de desenvolupament.
- Script `build.sh` per executar la construcció amb `mkarchiso`.
- `.gitignore` per excloure els directoris de treball i les ISO generades.

Aquesta estructura és un **bootstrap inicial**, encara no una ISO validada. Encara cal revisar el perfil amb la versió actual d'Archiso, comprovar la disponibilitat dels paquets i fer una construcció i arrencada de prova en una màquina virtual.

## Estat del projecte

Nullbyte continua en fase inicial. Les configuracions pujades són una primera base de desenvolupament, no una versió estable ni una ISO provada. Les funcionalitats descrites com a objectius encara s'han d'implementar i validar.

---

Projecte: https://github.com/maarccorresa/Nullbyte
