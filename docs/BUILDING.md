# Construir la ISO de desenvolupament a Windows amb WSL2

La construcció es farà des de **Arch Linux oficial per a WSL2**, no des d'Ubuntu. Això permet utilitzar directament `pacman`, `archiso` i `mkarchiso`.

> WSL2 serà l'entorn de construcció. Per provar l'arrencada de la ISO i l'escriptori complet de Nullbyte, utilitza VMware o QEMU a Windows. WSL no substitueix una màquina virtual que arrenqui aquesta ISO.

## 1. Comprovar WSL2 a Windows

Obre PowerShell com a administrador:

```powershell
wsl --update
wsl --status
wsl --list --verbose
```

Comprova que WSL2 està disponible. Si no tens WSL instal·lat, consulta https://learn.microsoft.com/windows/wsl/install.

## 2. Instal·lar Arch Linux per a WSL2

A PowerShell:

```powershell
wsl --install archlinux
```

Quan acabi, inicia Arch:

```powershell
wsl -d archlinux
```

La imatge oficial està documentada a https://wiki.archlinux.org/title/Install_Arch_Linux_on_WSL.

## 3. Preparar Arch Linux

Dins d'Arch, com a root inicial:

```bash
pacman -Syu
pacman -S --needed archiso git sudo nano
useradd -m -G wheel -s /bin/bash nullbyte-dev
EDITOR=nano visudo
```

A `visudo`, habilita la línia següent eliminant el `#` inicial:

```text
%wheel ALL=(ALL:ALL) ALL
```

Desa i surt. Des de PowerShell, inicia Arch amb l'usuari de desenvolupament:

```powershell
wsl -d archlinux -u nullbyte-dev
```

## 4. Descarregar el projecte

Executa dins d'Arch WSL com a `nullbyte-dev`. Desa el repositori al sistema de fitxers Linux (per exemple, `~/Nullbyte`), no a `/mnt/c`, per evitar penalitzacions de rendiment amb molts fitxers.

```bash
cd ~
git clone https://github.com/maarccorresa/Nullbyte.git
cd Nullbyte
```

Si ja tens el repositori:

```bash
cd ~/Nullbyte
git pull
```

## 5. Construir la ISO

```bash
bash build.sh
```

El script utilitza `sudo` per executar `mkarchiso`. La ISO hauria d'aparèixer a `out/`; els fitxers temporals es desen a `work/`.

## 6. Provar la ISO a VMware

Des de Windows, obre VMware Workstation i crea una màquina virtual x86_64 amb la ISO generada. El fitxer és accessible des de Windows a través de la ruta UNC de WSL, per exemple:

```text
\\wsl$\archlinux\home\nullbyte-dev\Nullbyte\out\
```

Configura la màquina virtual amb UEFI i recursos suficients per a l'entorn gràfic. Comprova:

- Que la ISO arrenca en mode UEFI.
- Que SDDM inicia la sessió live de Nullbyte.
- Que Hyprland carrega sense errors.
- Que Waybar, Rofi, Foot i Fish s'obren correctament.
- Que la xarxa funciona.
- Que Super+1 fins a Super+9 i Super+0 canvien d'espai de treball.

## Notes i resolució de problemes

- Si `wsl --install archlinux` no funciona, actualitza WSL amb `wsl --update` i comprova la virtualització i la característica Virtual Machine Platform de Windows.
- Si `mkarchiso` falla en operacions de muntatge, loop devices, namespaces o overlayfs, pot ser una limitació del kernel o de l'entorn WSL2. En aquest cas, utilitza una màquina virtual Arch Linux completa com a entorn de construcció.
- Si la construcció falla per un paquet, revisa el nom i la disponibilitat als repositoris Arch abans de modificar el perfil.
- No consideris la ISO funcional fins que s'hagi construït i arrencat amb èxit en una màquina virtual.

## Estat

Aquest perfil és inicial i encara no s'ha validat amb una construcció completa a WSL2.
