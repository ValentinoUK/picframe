.pragma library

var styles = [
 {id:'themeGlass', de:'Adaptives Glas', en:'Adaptive Glass', color:'#18212d', rim:'#9fb5d0', mat:'#18212d', pad:10, border:1, radius:18, bottom:0, adaptive:true, glass:true},
 {id:'theme', de:'Systemdesign', en:'System Theme', color:'#18212d', rim:'#9fb5d0', mat:'#18212d', pad:12, border:2, radius:12, bottom:0, adaptive:true},
 {id:'black', de:'Galerie Schwarz', en:'Gallery Black', color:'#141414', rim:'#3b3b3b', mat:'#141414', pad:12, border:1, radius:2, bottom:0},
 {id:'white', de:'Galerie Weiß', en:'Gallery White', color:'#f5f3ed', rim:'#dedbd2', mat:'#f5f3ed', pad:14, border:1, radius:3, bottom:0},
 {id:'walnut', de:'Nussbaum', en:'Walnut', color:'#694833', rim:'#a17a53', mat:'#e5d6c1', pad:21, border:5, radius:4, bottom:0},
 {id:'oak', de:'Eiche hell', en:'Light Oak', color:'#c7a375', rim:'#94744d', mat:'#f2e7d4', pad:18, border:3, radius:5, bottom:0},
 {id:'gold', de:'Gold Klassik', en:'Classic Gold', color:'#b18a40', rim:'#f2cf79', mat:'#29231a', pad:19, border:5, radius:3, bottom:0},
 {id:'silver', de:'Silber', en:'Silver', color:'#a0a8b0', rim:'#e1e7eb', mat:'#343b42', pad:12, border:3, radius:7, bottom:0},
 {id:'polaroid', de:'Sofortbild', en:'Instant Print', color:'#f5f2e8', rim:'#e0dcd1', mat:'#f5f2e8', pad:12, border:1, radius:3, bottom:36},
 {id:'cinema', de:'Kino Schwarz', en:'Cinema Black', color:'#08090c', rim:'#42474f', mat:'#08090c', pad:10, border:2, radius:10, bottom:12},
 {id:'glass', de:'Glas', en:'Glass', color:'#70899b', rim:'#dceaf2', mat:'#b1c6d1', pad:8, border:1, radius:20, bottom:0},
 {id:'midnight', de:'Mitternacht', en:'Midnight', color:'#14253d', rim:'#607b9c', mat:'#192b43', pad:14, border:2, radius:18, bottom:0},
 {id:'terracotta', de:'Terrakotta', en:'Terracotta', color:'#a65742', rim:'#d89b7d', mat:'#e1c4aa', pad:16, border:3, radius:12, bottom:0},
 {id:'minimal', de:'Minimalistisch', en:'Minimal', color:'#111111', rim:'#969696', mat:'#111111', pad:3, border:1, radius:0, bottom:0}
];

function defaults() {
 return {version:2, language:'auto', style:'themeGlass', files:[], folder:'', screen:'', x:80, y:100, relativeX:50, relativeY:90, autoSize:true, sizePercent:18, frameOpacity:55, width:320, shape:'portrait', fit:'crop', mono:false, opacity:100, interval:30, slideshow:true, locked:false, shown:true};
}
function clamp(v, min, max, fallback) {
 return typeof v === 'number' && isFinite(v) ? Math.min(max, Math.max(min, Math.round(v))) : fallback;
}
function option(v, options, fallback) { return options.indexOf(v) >= 0 ? v : fallback; }
function localUrl(v) { return typeof v === 'string' && v.indexOf('file:///') === 0 && v.length <= 8192; }
function normalize(raw) {
 var d=defaults(); raw=raw && typeof raw==='object' ? raw : {};
 d.language=option(raw.language,languages,d.language);
 d.style=option(raw.style,styles.map(function(s){return s.id;}),d.style);
 d.files=Array.isArray(raw.files) ? raw.files.filter(localUrl).slice(0,500) : [];
 d.folder=localUrl(raw.folder) ? raw.folder : '';
 if(d.folder) d.files=[];
 d.screen=typeof raw.screen==='string' ? raw.screen.slice(0,256) : '';
 d.x=clamp(raw.x,0,32768,d.x); d.y=clamp(raw.y,0,32768,d.y);
 d.width=clamp(raw.width,160,900,d.width);
 d.sizePercent=clamp(raw.sizePercent,8,45,d.sizePercent);
 d.frameOpacity=clamp(raw.frameOpacity,0,100,d.frameOpacity);
 // Existing 0.1 settings retain their fixed size and pixel position.
 if(raw.version===1) {d.autoSize=false; d.relativeX=-1; d.relativeY=-1;}
 d.relativeX=clamp(raw.relativeX,-1,1000,d.relativeX);
 d.relativeY=clamp(raw.relativeY,-1,1000,d.relativeY);
 d.shape=option(raw.shape,['portrait','square','landscape'],d.shape);
 d.fit=option(raw.fit,['crop','fit'],d.fit);
 d.opacity=clamp(raw.opacity,25,100,d.opacity);
 d.interval=clamp(raw.interval,5,600,d.interval);
 ['mono','slideshow','locked','shown','autoSize'].forEach(function(k){if(typeof raw[k]==='boolean') d[k]=raw[k];});
 return d;
}
function frameStyle(id){return styles.find(function(s){return s.id===id;}) || styles[0];}
function responsiveWidth(state, screenWidth, screenHeight, style) {
 var desired=state.autoSize?screenWidth*state.sizePercent/100:state.width;
 var maxHeightWidth=(screenHeight-16-style.pad*2-style.bottom)*ratio(state.shape)+style.pad*2;
 return Math.max(1,Math.min(900,desired,Math.max(1,screenWidth-16),Math.max(1,maxHeightWidth)));
}
function position(pixel, relative, available) {
 available=Math.max(0,available);
 return Math.max(0,Math.min(available,relative>=0?available*relative/1000:pixel));
}
function relativePosition(pixel, available) {
 return available>0?Math.round(Math.max(0,Math.min(1,pixel/available))*1000):0;
}
function ratio(shape){return shape==='portrait' ? 4/5 : shape==='landscape' ? 16/10 : 1;}
function german(language, locale){return language==='de' || (language==='auto' && String(locale).toLowerCase().indexOf('de')===0);}

// Nine convenient positions, using proportional coordinates and a small edge gap.
function anchorPosition(row, column) {
 var points=[30,500,970];
 return {relativeX:points[clamp(column,0,2,1)], relativeY:points[clamp(row,0,2,1)], shown:true};
}

var languages = ["auto", "de", "en", "fr", "pt-BR", "es"];
var translations = {
  "fr": {
    "Settings": "Paramètres",
    "Choose photos": "Choisir des photos",
    "Images": "Images",
    "Choose a photo folder": "Choisir un dossier de photos",
    "Your photos. Your desktop.": "Vos photos. Votre bureau.",
    "Quick frame position": "Position rapide du cadre",
    "Choose a position on the selected monitor. The frame will be shown.": "Choisissez une position sur l’écran sélectionné. Le cadre sera affiché.",
    "Top left": "En haut à gauche",
    "Top centre": "En haut au centre",
    "Top right": "En haut à droite",
    "Middle left": "Au milieu à gauche",
    "Centred": "Au centre",
    "Middle right": "Au milieu à droite",
    "Bottom left": "En bas à gauche",
    "Bottom centre": "En bas au centre",
    "Bottom right": "En bas à droite",
    "Hide About PicFrame": "Masquer À propos",
    "About PicFrame": "À propos de PicFrame",
    "The idea behind PicFrame": "L’idée derrière PicFrame",
    "Free and open source": "Gratuit et open source",
    "Choose folder": "Choisir un dossier",
    "System language": "Langue du système",
    "Folder: ": "Dossier : ",
    " photos selected": " photos sélectionnées",
    "Sample image · Choose your own photos.": "Image d’exemple · Choisissez vos photos.",
    "Choose frame": "Choisir un cadre",
    "Image and position": "Image et position",
    "Monitor": "Écran",
    "Automatic": "Automatique",
    "Aspect ratio": "Format",
    "Portrait": "Portrait",
    "Square": "Carré",
    "Landscape": "Paysage",
    "Image fit": "Ajustement de l’image",
    "Crop to fill": "Recadrer pour remplir",
    "Fit entire photo": "Afficher la photo entière",
    "Automatic screen sizing": "Taille automatique selon l’écran",
    "Fit to screen": "Adapter à l’écran",
    "Size": "Taille",
    "Glass opacity": "Opacité du verre",
    "Opacity": "Opacité",
    "Slide interval": "Intervalle du diaporama",
    "Black & white": "Noir et blanc",
    "Slideshow": "Diaporama",
    "Lock position": "Verrouiller la position",
    "Show frame": "Afficher le cadre",
    "Previous": "Précédent",
    "Next": "Suivant",
    "Reset position": "Réinitialiser la position",
    "Close": "Fermer",
    "Tip: drag the frame and resize with the mouse wheel. Right-click opens settings. Photos are never modified or uploaded.": "Astuce : déplacez le cadre et redimensionnez-le avec la molette. Un clic droit ouvre les paramètres. Les photos ne sont ni modifiées ni envoyées en ligne.",
    "Invalid settings. Changes will save a new configuration.": "Paramètres invalides. Les modifications enregistreront une nouvelle configuration.",
    "Could not save settings.": "Impossible d’enregistrer les paramètres.",
    "Cannot read image": "Impossible de lire l’image",
    "I have always loved computers, photography and the freedom to create. When I discovered Omarchy, I felt one small but meaningful thing was missing: a place for the photographs we hold dear.": "Depuis toujours, j’aime l’informatique, la photographie et la liberté de créer. En découvrant Omarchy, j’ai remarqué qu’il manquait une petite chose essentielle : un espace pour les photos qui nous tiennent à cœur.",
    "Behind every screen is a person with a story and memories. Sometimes a single photograph brings us closer to someone we miss, a place we love or a moment we never want to forget.": "Derrière chaque écran, il y a une personne, une histoire et des souvenirs. Une seule photo suffit parfois à nous rapprocher de quelqu’un qui nous manque, d’un lieu aimé ou d’un instant que nous ne voulons pas oublier.",
    "That is how PicFrame came to be. Technology can have a heart, too. I want to share this little open-source project freely with the community, so everyone can give their memories a place on their desktop.": "C’est ainsi qu’est né PicFrame. La technologie peut aussi avoir du cœur. Je souhaite partager ce petit projet librement et gratuitement avec toute la communauté, pour que chacun puisse donner une place à ses souvenirs sur son bureau.",
    "Yours, Anjo ❤️": "Avec toute mon amitié, Anjo ❤️",
    "Adaptive Glass": "Verre adaptatif",
    "System Theme": "Thème du système",
    "Gallery Black": "Galerie noire",
    "Gallery White": "Galerie blanche",
    "Walnut": "Noyer",
    "Light Oak": "Chêne clair",
    "Classic Gold": "Or classique",
    "Silver": "Argent",
    "Instant Print": "Tirage instantané",
    "Cinema Black": "Cinéma noir",
    "Glass": "Verre",
    "Midnight": "Minuit",
    "Terracotta": "Terracotta",
    "Minimal": "Minimaliste"
  },
  "pt-BR": {
    "Settings": "Configurações",
    "Choose photos": "Escolher fotos",
    "Images": "Imagens",
    "Choose a photo folder": "Escolher uma pasta de fotos",
    "Your photos. Your desktop.": "Suas fotos. Sua área de trabalho.",
    "Quick frame position": "Posição rápida da moldura",
    "Choose a position on the selected monitor. The frame will be shown.": "Escolha uma posição no monitor selecionado. A moldura será exibida.",
    "Top left": "Superior esquerdo",
    "Top centre": "Superior central",
    "Top right": "Superior direito",
    "Middle left": "Meio esquerdo",
    "Centred": "Centralizado",
    "Middle right": "Meio direito",
    "Bottom left": "Inferior esquerdo",
    "Bottom centre": "Inferior central",
    "Bottom right": "Inferior direito",
    "Hide About PicFrame": "Ocultar sobre o PicFrame",
    "About PicFrame": "Sobre o PicFrame",
    "The idea behind PicFrame": "A ideia por trás do PicFrame",
    "Free and open source": "Gratuito e de código aberto",
    "Choose folder": "Escolher pasta",
    "System language": "Idioma do sistema",
    "Folder: ": "Pasta: ",
    " photos selected": " fotos selecionadas",
    "Sample image · Choose your own photos.": "Imagem de exemplo · Escolha suas fotos.",
    "Choose frame": "Escolher moldura",
    "Image and position": "Imagem e posição",
    "Monitor": "Monitor",
    "Automatic": "Automático",
    "Aspect ratio": "Proporção",
    "Portrait": "Retrato",
    "Square": "Quadrado",
    "Landscape": "Paisagem",
    "Image fit": "Ajuste da imagem",
    "Crop to fill": "Recortar para preencher",
    "Fit entire photo": "Exibir a foto inteira",
    "Automatic screen sizing": "Tamanho automático conforme a tela",
    "Fit to screen": "Ajustar à tela",
    "Size": "Tamanho",
    "Glass opacity": "Opacidade do vidro",
    "Opacity": "Opacidade",
    "Slide interval": "Intervalo da apresentação",
    "Black & white": "Preto e branco",
    "Slideshow": "Apresentação de slides",
    "Lock position": "Bloquear posição",
    "Show frame": "Mostrar moldura",
    "Previous": "Anterior",
    "Next": "Próximo",
    "Reset position": "Redefinir posição",
    "Close": "Fechar",
    "Tip: drag the frame and resize with the mouse wheel. Right-click opens settings. Photos are never modified or uploaded.": "Dica: arraste a moldura e redimensione com a roda do mouse. Clique com o botão direito para abrir as configurações. As fotos não são alteradas nem enviadas para a internet.",
    "Invalid settings. Changes will save a new configuration.": "Configurações inválidas. As alterações salvarão uma nova configuração.",
    "Could not save settings.": "Não foi possível salvar as configurações.",
    "Cannot read image": "Não foi possível ler a imagem",
    "I have always loved computers, photography and the freedom to create. When I discovered Omarchy, I felt one small but meaningful thing was missing: a place for the photographs we hold dear.": "Sempre fui apaixonado por computadores, fotografia e pela liberdade de criar. Ao descobrir o Omarchy, senti falta de algo simples, mas essencial: um espaço para as fotos que guardamos no coração.",
    "Behind every screen is a person with a story and memories. Sometimes a single photograph brings us closer to someone we miss, a place we love or a moment we never want to forget.": "Por trás de cada tela há uma pessoa, uma história e lembranças. Às vezes, uma única foto basta para nos aproximar de alguém de quem sentimos saudade, de um lugar querido ou de um momento que não queremos esquecer.",
    "That is how PicFrame came to be. Technology can have a heart, too. I want to share this little open-source project freely with the community, so everyone can give their memories a place on their desktop.": "Foi assim que nasceu o PicFrame. A tecnologia também pode ter coração. Quero compartilhar este pequeno projeto de código aberto gratuitamente com toda a comunidade, para que cada pessoa possa dar um lugar às suas lembranças na área de trabalho.",
    "Yours, Anjo ❤️": "Com carinho, Anjo ❤️",
    "Adaptive Glass": "Vidro adaptativo",
    "System Theme": "Tema do sistema",
    "Gallery Black": "Galeria preta",
    "Gallery White": "Galeria branca",
    "Walnut": "Nogueira",
    "Light Oak": "Carvalho claro",
    "Classic Gold": "Ouro clássico",
    "Silver": "Prata",
    "Instant Print": "Foto instantânea",
    "Cinema Black": "Cinema preto",
    "Glass": "Vidro",
    "Midnight": "Meia-noite",
    "Terracotta": "Terracota",
    "Minimal": "Minimalista"
  },
  "es": {
    "Settings": "Ajustes",
    "Choose photos": "Elegir fotos",
    "Images": "Imágenes",
    "Choose a photo folder": "Elegir una carpeta de fotos",
    "Your photos. Your desktop.": "Tus fotos. Tu escritorio.",
    "Quick frame position": "Posición rápida del marco",
    "Choose a position on the selected monitor. The frame will be shown.": "Elige una posición en el monitor seleccionado. Se mostrará el marco.",
    "Top left": "Arriba a la izquierda",
    "Top centre": "Arriba en el centro",
    "Top right": "Arriba a la derecha",
    "Middle left": "Centro izquierda",
    "Centred": "Centrado",
    "Middle right": "Centro derecha",
    "Bottom left": "Abajo a la izquierda",
    "Bottom centre": "Abajo en el centro",
    "Bottom right": "Abajo a la derecha",
    "Hide About PicFrame": "Ocultar acerca de PicFrame",
    "About PicFrame": "Acerca de PicFrame",
    "The idea behind PicFrame": "La idea detrás de PicFrame",
    "Free and open source": "Gratuito y de código abierto",
    "Choose folder": "Elegir carpeta",
    "System language": "Idioma del sistema",
    "Folder: ": "Carpeta: ",
    " photos selected": " fotos seleccionadas",
    "Sample image · Choose your own photos.": "Imagen de ejemplo · Elige tus fotos.",
    "Choose frame": "Elegir marco",
    "Image and position": "Imagen y posición",
    "Monitor": "Monitor",
    "Automatic": "Automático",
    "Aspect ratio": "Proporción",
    "Portrait": "Vertical",
    "Square": "Cuadrado",
    "Landscape": "Horizontal",
    "Image fit": "Ajuste de imagen",
    "Crop to fill": "Recortar para llenar",
    "Fit entire photo": "Mostrar la foto completa",
    "Automatic screen sizing": "Tamaño automático según la pantalla",
    "Fit to screen": "Adaptar a la pantalla",
    "Size": "Tamaño",
    "Glass opacity": "Opacidad del cristal",
    "Opacity": "Opacidad",
    "Slide interval": "Intervalo de la presentación",
    "Black & white": "Blanco y negro",
    "Slideshow": "Presentación de diapositivas",
    "Lock position": "Bloquear posición",
    "Show frame": "Mostrar marco",
    "Previous": "Anterior",
    "Next": "Siguiente",
    "Reset position": "Restablecer posición",
    "Close": "Cerrar",
    "Tip: drag the frame and resize with the mouse wheel. Right-click opens settings. Photos are never modified or uploaded.": "Consejo: arrastra el marco y cambia su tamaño con la rueda del ratón. El clic derecho abre los ajustes. Las fotos no se modifican ni se suben a internet.",
    "Invalid settings. Changes will save a new configuration.": "Ajustes no válidos. Los cambios guardarán una nueva configuración.",
    "Could not save settings.": "No se pudieron guardar los ajustes.",
    "Cannot read image": "No se puede leer la imagen",
    "I have always loved computers, photography and the freedom to create. When I discovered Omarchy, I felt one small but meaningful thing was missing: a place for the photographs we hold dear.": "Siempre me han apasionado los ordenadores, la fotografía y la libertad de crear. Al descubrir Omarchy, sentí que faltaba algo sencillo, pero esencial: un lugar para las fotos que llevamos en el corazón.",
    "Behind every screen is a person with a story and memories. Sometimes a single photograph brings us closer to someone we miss, a place we love or a moment we never want to forget.": "Detrás de cada pantalla hay una persona, una historia y recuerdos. A veces basta una sola foto para acercarnos a alguien a quien echamos de menos, a un lugar querido o a un instante que no queremos olvidar.",
    "That is how PicFrame came to be. Technology can have a heart, too. I want to share this little open-source project freely with the community, so everyone can give their memories a place on their desktop.": "Así nació PicFrame. La tecnología también puede tener corazón. Quiero compartir este pequeño proyecto de código abierto de forma gratuita con toda la comunidad, para que cada persona pueda dar un lugar a sus recuerdos en el escritorio.",
    "Yours, Anjo ❤️": "Con cariño, Anjo ❤️",
    "Adaptive Glass": "Cristal adaptativo",
    "System Theme": "Tema del sistema",
    "Gallery Black": "Galería negra",
    "Gallery White": "Galería blanca",
    "Walnut": "Nogal",
    "Light Oak": "Roble claro",
    "Classic Gold": "Oro clásico",
    "Silver": "Plata",
    "Instant Print": "Foto instantánea",
    "Cinema Black": "Cine negro",
    "Glass": "Cristal",
    "Midnight": "Medianoche",
    "Terracotta": "Terracota",
    "Minimal": "Minimalista"
  }
};
function activeLanguage(language, locale) {
 if(language !== 'auto' && languages.indexOf(language)>=0) return language;
 var prefix=String(locale).toLowerCase().split(/[-_.]/)[0];
 return prefix==='pt'?'pt-BR':option(prefix,['de','en','fr','es'],'en');
}
function translate(language, deText, enText) {
 if(language==='de') return deText;
 var table=translations[language];
 return table && Object.prototype.hasOwnProperty.call(table,enText)?table[enText]:enText;
}
