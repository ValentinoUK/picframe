# PicFrame

Maintainer: Anjo (ValentinoUK).

**Your photos. Your desktop. Your memories.**

![PicFrame on Omarchy, with frame settings and a black-and-white portrait](preview.png)

The preview shows the tested 0.3.3 interface; the portrait is AI-generated.

PicFrame is a multilingual local photo-frame plugin for Omarchy Quattro (target: 4.5 / 4.6). Version 0.3.4 is the Marketplace Edition candidate. Version 0.3.3 was successfully tested by the maintainer on Omarchy 4.6, including language switching and photo selection. The new vertical bar layout still requires a live test. The source was created with AI assistance; review it before use or publication.

## About PicFrame

I have always been passionate about computers, photography and the freedom to make things my own. When I discovered Omarchy, I felt something was missing: a personal space for the photographs that mean something to us.

No matter how beautifully a desktop is designed, sometimes a single photograph is enough to remind us of someone special, a familiar place or an unforgettable moment.

That is how PicFrame came to be. Technology should do more than work well; it should also reflect something personal. That is why I want to share PicFrame with the community, free of charge and as an open-source project.

*Yours, Anjo ❤️*

## Features

- One desktop frame, fourteen styles with selectable previews: black, white, walnut, oak, gold, silver, instant print, cinema, glass-inspired, midnight, terracotta and minimal. Wood and glass styles use stylised colours, not physical textures or background blur.
- Adaptive Glass and System Theme styles use the live Omarchy background and accent colours. Glass opacity is independent of photo opacity; this is alpha transparency, not compositor blur or wallpaper colour extraction.
- Automatic frame width (8–45% of the selected screen, capped at 900 logical pixels) and proportional position after dragging; fixed size is also available. Existing 0.1 configurations retain their fixed size until automatic sizing is enabled.
- Pick individual images or a non-recursive folder (up to 500 photos); JPG, PNG, WebP and BMP. No RAW decoding.
- Local slideshow, 5–600 seconds; previous/next; original files stay untouched.
- Drag to reposition, scroll to resize, choose a monitor, lock position, hide/show, crop/fit, portrait/square/landscape, opacity and monochrome.
- German, English, French, Brazilian Portuguese and Spanish, automatic system language or manual selection. Native file dialogs follow the desktop's Qt locale.
- The bar icon uses a compact square slot when `root.vertical` is true, and retains the native horizontal layout otherwise. The native Omarchy button handles theme colours and interaction; the settings window is independent of the bar edge.
- No network, API keys, sudo, external helper daemon or extra Quickshell instance. A local configuration file stores selected file paths, not copies of photos.

## Install from GitHub

Once the public repository is available:

```sh
omarchy plugin add https://github.com/ValentinoUK/picframe.git --enable
```

If you already installed the development plugin `picframe.desktop`, disable it first with `omarchy plugin disable picframe.desktop` to avoid loading two photo frames. Both editions use the same local settings file; keep a backup and do not run both together.

## Install locally (development archive)

Extract the archive and run from its root:

```sh
bash install-local.sh
```

The installer checks the manifest with Omarchy, copies only PicFrame files into `~/.config/omarchy/plugins/io.github.valentinouk.picframe`, rescans and enables it. It refuses to overwrite an existing plugin unless you explicitly pass `--upgrade`. That option disables the old plugin, saves its files and a copy of the settings (if present) to `~/PicFrame-Backup-*`, then installs the new version. The active settings file is retained. An unsuccessful activation does not automatically restore the old version. If an enable step fails, the copied files remain available for diagnosis. No user system configuration is edited directly; Omarchy manages plugin enablement.

The interactive installer asks for the icon position: left, centre left, centre right, right or default. The chosen widget is moved to the end of that section. On older shells it tries `center` if the split centre sections are not supported. Non-interactive installations use the manifest default. The settings window has nine quick desktop frame positions; these are independent of the icon position.

Open settings with the ▧ bar button, a right click/double click on the frame, or:

```sh
omarchy-shell io.github.valentinouk.picframe settings
```

If the bar icon does not appear, use the command above and add the widget in Omarchy's bar settings. You can also try `omarchy bar move io.github.valentinouk.picframe --section right`.

To upgrade an existing local installation (or install fresh):

```sh
bash install-local.sh --upgrade
omarchy restart shell
```

### Dependencies

Omarchy Quattro, its running Quickshell/Wayland shell and Qt 6 Quick, Quick Controls, Quick Dialogs, Quick Effects, Qt Labs FolderListModel, SVG and the standard image format plugins. These are expected on a normal Omarchy installation but must be verified locally. Installer: Bash and GNU coreutils; no external downloads. The plugin runs with your normal user permissions inside the Omarchy shell (not sandboxed).

### Controls and persistence

Settings are saved to `~/.config/omarchy/picframe.json`. This file contains local paths and preferences; do not publish it. The bundled sample is an original vector illustration, not a private photo. The desktop surface accepts pointer input only inside the frame. It does not reserve workspace space. If another desktop layer covers it, try disabling that other layer temporarily for diagnosis; layer ordering is compositor-dependent. Only one monitor is used at a time.

```sh
omarchy-shell io.github.valentinouk.picframe toggle
omarchy-shell io.github.valentinouk.picframe next
omarchy-shell io.github.valentinouk.picframe previous
```

## Disable / remove

```sh
omarchy plugin disable io.github.valentinouk.picframe
omarchy plugin remove io.github.valentinouk.picframe
```

If needed, restart the shell using `omarchy restart shell`. The settings file is retained intentionally. Delete it manually only if you no longer want your saved preferences. The plugin never deletes your images.

## Deutsch

PicFrame ist ein lokaler Bilderrahmen für Omarchy mit vierzehn Designvorlagen. Wähle Fotos oder einen Ordner, stelle Größe, Deckkraft, Format und Bildwechsel ein. Ziehe den Rahmen mit der Maus und verwende das Mausrad zum Skalieren. Rechtsklick oder Doppelklick öffnet die Einstellungen. Die Sprache kann im Einstellungsfenster zwischen Deutsch, Englisch, Französisch, brasilianischem Portugiesisch, Spanisch und Systemsprache gewechselt werden. Eine Monitorauswahl ist enthalten. Die Rahmen „Adaptives Glas“ und „Systemdesign“ übernehmen die aktuellen Hintergrund- und Akzentfarben von Omarchy. Die Glas-Deckkraft ist separat einstellbar. Die automatische Größe richtet sich nach der Bildschirmbreite und wird auf die verfügbare Fläche begrenzt. Bestehende Einstellungen bleiben beim Update erhalten; die automatische Größe kann bei einer älteren Konfiguration manuell aktiviert werden. Es handelt sich um Transparenz, nicht um Hintergrundunschärfe oder eine Farbanalyse des Fotos. Die Fotos bleiben unverändert und werden nicht hochgeladen.

Der interaktive Installer fragt die Position des Symbols in der oberen Leiste ab: links, Mitte links, Mitte rechts, rechts oder Standard. Das Symbol wird am Ende der gewählten Gruppe platziert, sofern die Shell dies unterstützt. Im Einstellungsfenster stehen neun Schnellpositionen für den Bilderrahmen auf dem gewählten Monitor zur Verfügung. Installation, Deaktivierung und Entfernung siehe oben. Version 0.3.3 wurde vom Entwickler unter Omarchy 4.6 mit erfolgreicher Sprach- und Bilderauswahl getestet. Version 0.3.4 ergänzt die kompakte Darstellung in vertikalen Leisten. Der praktische Test dieser Änderung sowie weitere Kompatibilitätstests stehen noch aus.

### Die Idee hinter PicFrame

Ich habe schon immer eine Leidenschaft für Computer, Fotografie und die Freiheit, Dinge selbst zu gestalten. Als ich Omarchy für mich entdeckte, fiel mir auf, dass etwas fehlte: ein persönlicher Platz für die Bilder, die uns etwas bedeuten.

Ein Desktop kann noch so schön gestaltet sein. Manchmal genügt ein einziges Foto, um uns an einen besonderen Menschen, einen vertrauten Ort oder einen unvergesslichen Augenblick zu erinnern.

Aus diesem Gedanken entstand PicFrame. Technik soll nicht nur funktionieren, sondern auch etwas Persönliches ausdrücken. Deshalb möchte ich PicFrame kostenlos und als Open-Source-Projekt mit der Gemeinschaft teilen.

*Euer Anjo ❤️*

## Publishing checklist

- Permanent proposed plugin ID: `io.github.valentinouk.picframe`. Confirm availability in the marketplace before submitting.
- Use a public GitHub repository with these source files at root. Do not include personal state files or private photos. Add a real screenshot as `preview.png` if desired.
- Validate using `omarchy plugin validate .`, and lint locally with `qmllint -I /usr/share/omarchy/shell Service.qml DesktopFrame.qml SettingsWindow.qml BarWidget.qml`. Runtime testing is still needed even if lint passes.
- Test installation, disable/re-enable, removal, session restart, moving/resizing/locking, file/folder selection, all five languages, slideshows and monitor changes. Check for input blocking and GPU regressions.
- Marketplace guide: https://plugins.omarchy.org/publish.html
- Submit only after reviewing the source and confirming the marketplace checklist: https://github.com/omacom/omarchy-plugin-marketplace/blob/main/SUBMISSION.md

MIT license. No third-party photos or borrowed code included; APIs belong to their respective projects.

## International Edition

Five languages: Deutsch · English · Français · Português brasileiro · Español.

### L’idée derrière PicFrame

Depuis toujours, j’aime l’informatique, la photographie et la liberté de créer. En découvrant Omarchy, j’ai remarqué qu’il manquait une petite chose essentielle : un espace pour les photos qui nous tiennent à cœur.

Derrière chaque écran, il y a une personne, une histoire et des souvenirs. Une seule photo suffit parfois à nous rapprocher de quelqu’un qui nous manque, d’un lieu aimé ou d’un instant que nous ne voulons pas oublier.

C’est ainsi qu’est né PicFrame. La technologie peut aussi avoir du cœur. Je souhaite partager ce petit projet librement et gratuitement avec toute la communauté, pour que chacun puisse donner une place à ses souvenirs sur son bureau.

Avec toute mon amitié, Anjo ❤️

### A ideia por trás do PicFrame

Sempre fui apaixonado por computadores, fotografia e pela liberdade de criar. Ao descobrir o Omarchy, senti falta de algo simples, mas essencial: um espaço para as fotos que guardamos no coração.

Por trás de cada tela há uma pessoa, uma história e lembranças. Às vezes, uma única foto basta para nos aproximar de alguém de quem sentimos saudade, de um lugar querido ou de um momento que não queremos esquecer.

Foi assim que nasceu o PicFrame. A tecnologia também pode ter coração. Quero compartilhar este pequeno projeto de código aberto gratuitamente com toda a comunidade, para que cada pessoa possa dar um lugar às suas lembranças na área de trabalho.

Com carinho, Anjo ❤️

### La idea detrás de PicFrame

Siempre me han apasionado los ordenadores, la fotografía y la libertad de crear. Al descubrir Omarchy, sentí que faltaba algo sencillo, pero esencial: un lugar para las fotos que llevamos en el corazón.

Detrás de cada pantalla hay una persona, una historia y recuerdos. A veces basta una sola foto para acercarnos a alguien a quien echamos de menos, a un lugar querido o a un instante que no queremos olvidar.

Así nació PicFrame. La tecnología también puede tener corazón. Quiero compartir este pequeño proyecto de código abierto de forma gratuita con toda la comunidad, para que cada persona pueda dar un lugar a sus recuerdos en el escritorio.

Con cariño, Anjo ❤️

### Die Idee hinter PicFrame

Schon immer begeistern mich Computer, Fotografie und die Freiheit, selbst etwas zu gestalten. Als ich Omarchy entdeckte, fehlte mir eine kleine, aber wesentliche Sache: ein Platz für die Fotos, die uns am Herzen liegen.

Hinter jedem Bildschirm steckt ein Mensch mit einer Geschichte und Erinnerungen. Manchmal genügt ein einziges Foto, um uns einem Menschen näherzubringen, den wir vermissen, einem geliebten Ort oder einem Augenblick, den wir nicht vergessen möchten.

So entstand PicFrame. Auch Technik darf ein Herz haben. Dieses kleine Open-Source-Projekt möchte ich kostenlos mit der Gemeinschaft teilen, damit jeder seinen Erinnerungen einen Platz auf dem Desktop geben kann.

Euer Anjo ❤️

### The idea behind PicFrame

I have always loved computers, photography and the freedom to create. When I discovered Omarchy, I felt one small but meaningful thing was missing: a place for the photographs we hold dear.

Behind every screen is a person with a story and memories. Sometimes a single photograph brings us closer to someone we miss, a place we love or a moment we never want to forget.

That is how PicFrame came to be. Technology can have a heart, too. I want to share this little open-source project freely with the community, so everyone can give their memories a place on their desktop.

Yours, Anjo ❤️

## Development checks (0.3.4)

Run `bash check-local.sh` on Omarchy to validate the manifest and QML. The script creates a temporary import alias for the `qs` namespace used by Quickshell. It removes the temporary directory afterwards. It does not install or activate the plugin. Run `node tests/model.test.cjs` for pure JavaScript model tests. A successful static check is not a substitute for a live desktop test.

Version 0.3.3 uses a directly instantiated FolderListModel rather than assigning Loader.item (QObject) to a typed property. A known Quickshell tooling warning about PanelWindow being uncreatable can remain; see https://github.com/quickshell-mirror/quickshell/issues/543. Runtime testing is still required.

### 0.3.4 Marketplace Edition candidate

- Use `root.vertical` to switch the native bar button to a square slot for vertical bars.
- Preserve the existing horizontal size and settings IPC.
- Include the maintainer’s desktop preview and record the 0.3.3 live test.
- Test left and right bar positions and transparent themes locally before claiming compatibility.
