# Construir la ISO de desenvolupament

## Requisits

- Un sistema Arch Linux x86_64 actualitzat.
- Connexió a Internet.
- Permisos d'administrador per executar `mkarchiso`.
- Espai lliure suficient per descarregar paquets, preparar el sistema i generar la ISO.

Instal·la les eines necessàries:

```bash
sudo pacman -Syu
sudo pacman -S --needed archiso git
```

## Descarregar el projecte

```bash
git clone https://github.com/maarccorresa/Nullbyte.git
cd Nullbyte
```

## Construir

Executa el script des del directori del repositori:

```bash
bash build.sh
```

El perfil utilitzat és `archiso/`. Els fitxers temporals es desen a `work/` i la ISO generada es desa a `out/`. Aquests directoris estan exclosos de Git.

## Provar la ISO

Quan la construcció acabi, arrenca la ISO a VMware o QEMU amb una màquina virtual x86_64. Comprova, com a mínim:

- Que la ISO arrenca en mode UEFI.
- Que SDDM inicia la sessió live de Nullbyte.
- Que Hyprland carrega sense errors.
- Que Waybar, Rofi, Foot i Fish s'obren correctament.
- Que la xarxa funciona.
- Que les dreceres Super+1 fins a Super+9 i Super+0 canvien d'espai de treball.

## Estat

Aquest perfil és inicial i encara no s'ha validat amb una construcció completa. Si Archiso informa d'un paquet o paràmetre no vàlid, cal corregir el perfil i repetir la prova abans de considerar la ISO funcional.
