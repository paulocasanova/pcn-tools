-- ============================================================
-- Pcn Tools  -  1.4.0  (dec/2026)
-- © Paulo Casa Nova. All rights reserved.
-- https://www.linkedin.com/in/paulocasanova/
-- 3ds Max 2020 - 2027
--
-- INSTALL (EN): drag this file into a 3ds Max viewport, or
--   Scripting > Run Script > choose this file. The panel opens
--   and the button stays in Customize User Interface > Category "Pcn".
-- INSTALAR (PT): arraste este arquivo para a viewport do 3ds Max, ou
--   Scripting > Run Script > escolha este arquivo. O painel abre e o
--   botao fica em Customize User Interface > Category "Pcn".
-- INSTALAR (ES): arrastre este archivo a un visor de 3ds Max, o
--   Scripting > Run Script > elija este archivo. El panel se abre y el
--   boton queda en Customize User Interface > Category "Pcn".
--
-- 1.2.1: dedicatorias das bandeiras no idioma escolhido
-- 1.2.0: italiano e russo (bandeiras IT e RU); tooltips das bandeiras com agradecimentos
-- 1.1.4: dica em PT "Nao seja amador" e em ES "No seas novato"
-- 1.1.3: dica sem o "Dad's tip"
-- 1.1.2: dica do papai nos tooltips de linhas (Sweep em vez de Enable in Renderer)
-- 1.1.1: linha com "Enable in Renderer" conta como linha (so linha com Sweep conta como geometria); Materials: "Ignore lines"
-- 1.1.0: tooltip explicativo em todos os botoes e opcoes (EN/PT/ES)
-- 1.0.9: Relink Files logo abaixo do Project Importer
-- 1.0.8: limpeza do CAD - preto vira cinza escuro (branco continua virando cinza claro)
-- 1.0.7: Paste from CAD - so na 1a vez mostra a janela do importador com instrucao para manter a cor de cada linha; depois nunca mais
-- 1.0.6: Paste from CAD sem a janela de importacao (usa as ultimas opcoes do importador)
-- 1.0.5: Work Grids - grid selecionada na viewport fica marcada na lista
-- 1.0.4: Select Modifiers logo abaixo do Copy Modifiers
-- 1.0.3: grids criadas com o nome Grid_001, Grid_002...
-- 1.0.2: Work Grids - botoes "Selecionar grid" e "Usar como grid" para a grid marcada na lista
-- 1.0.1: Scene Collector - opcao "Relinkar esta cena para a pasta nova" (desligada: a cena aberta continua nos arquivos originais)
-- 1.0.0: primeira versao publica (ScriptSpot)
-- 0.4.3: titulos das secoes com inicial maiuscula; "Viewport Textures" sem (PDF)
-- 0.4.2: Clean scene - o 1o clique em Limpar analisa e pede confirmacao; o 2o limpa
-- 0.4.1: Clean scene - "tamanho zero" marcado por padrao e restrito a malha, spline e primitivas (nunca particulas, Forest, RailClone e outros plugins)
-- 0.4.0: Select modifiers sem Mandar p/ topo e p/ base
-- 0.3.9: Select modifiers no layout do rModifierControl (Todos os objetos / Selecionados em botoes redondos no topo)
-- 0.3.8: Juntar arquivos vira "Scene Collector" e passa a ser a ultima secao (antes do Sobre)
-- 0.3.7: Copiar entre Max so com a miniatura (maior), sem texto
-- 0.3.6: Pivo com botoes Base pivot e Center pivot; titulos das secoes sem Start/End
-- 0.3.5: Pivo em cubo 3D desenhado (27 pontos clicaveis, destaque ao passar o mouse)
-- 0.3.4: miniatura sem comando "max view undo" (restaura a vista guardada); Grids simplificado: 1 clique seleciona, 2 cliques usa, lista cresce sozinha, grid a partir do objeto selecionado (giro so em Z)
-- 0.3.3: Copiar entre Max com miniatura (preview) de cada slot
-- 0.3.2: revisao de nomes: nenhuma variavel com nome reservado ou de constante do Max (ok, e, gray, refresh)
-- 0.3.1: corrige erro de sintaxe (funcao com nome reservado "collect"); Limpar cena sem "local" dentro de where
-- 0.3.0: abre em ingles por padrao (lingua universal); textos e tooltips iniciais em ingles
-- 0.2.9: tooltip explicando o "Voltar para 128 ao salvar"
-- 0.2.8: Fim - Limpar cena (analisar; layers e grupos vazios, objetos vazios e de tamanho zero; selecionar duplicados no mesmo lugar)
-- 0.2.7: Fim - Juntar arquivos (copia tudo o que a cena usa para \\maps ou outra pasta e relinka); Inicio - Textura na viewport (Nitrous, volta para 128 ao salvar)
-- 0.2.6: Inicio - Relink de arquivos (texturas, proxies, IES...) procurando numa pasta e em todas as subpastas
-- 0.2.5: botao Tudo visivel (objetos, layers e categorias do Hide by Category)
-- 0.2.4: Pivo - cubo de 27 pontos (topo, meio, base) na caixa do proprio objeto, girado ou nao
-- 0.2.3: Selecao e esconder (tudo, inverter, inverter + escondidos, nada; esconder/mostrar selecionados, esconder nao selecionados, mostrar tudo - inclusive layers escondidos)
-- 0.2.2: Copiar entre Max - opcao "Versoes diferentes do Max" (salva a copia na versao mais antiga que este Max consegue)
-- 0.2.1: Copiar entre Max comeca com 1 slot; setas para ate 10 (igual ao Copiar modificadores)
-- 0.2.0: Inicio - Copiar entre Max (5 slots numa pasta comum a todas as janelas e versoes do Max)
-- 0.1.9: Fim - Materiais (selecionar sem material, ignorando linhas; remover material dos selecionados); Sobre alinhado
-- 0.1.8: Fim - Selecionar modifiers (lista com contagem; selecionar objetos; ligar, desligar, desligar so na viewport, apagar, topo, base)
-- 0.1.7: Copiar modificadores em slots (5 iniciais, setas para mais/menos, Limpar, renomear no slot, Colar = instancia, Unico = copia)
-- 0.1.6: Copiar modificadores (do topo da pilha ou o selecionado no Modify; pilha inteira; colar como copia ou instancia)
-- 0.1.5: Fim - Wire colors (por nome, layer, material, aleatoria; linhas opcionais; Sweep conta como geometria); secoes marcadas Inicio / Fim
-- 0.1.4: Grids de trabalho (lista das grids da cena, nova grid por 2 pontos, homegrid, vista, coordenadas)
-- 0.1.3: Project Importer importa tambem .max (merge de varios arquivos), .obj, .3ds e .stl
-- 0.1.2: Project Importer - Colar do CAD (Ctrl+C no AutoCAD / ZWCAD / DraftSight / outros CADs, arquivo copiado no Explorer ou DXF em texto)
-- 0.1.1: bandeiras US / BR / ES; textos nao cortam mais (largura fixa); checkboxes alinhados
-- 0.1.0: base do painel (EN/PT/ES, Sobre) + Project Importer
-- ============================================================

macroScript Pcn_Tools category:"Pcn" buttonText:"Pcn Tools" tooltip:"Pcn Tools"
(
	global PcnTools_Flt, PcnTools, PcnTools_Lang, PcnTools_Imp, PcnTools_Grid, PcnTools_Cp, PcnTools_Rl, PcnTools_Tx, PcnTools_Wire, PcnTools_ModSel, PcnTools_Mat, PcnTools_Cl, PcnTools_Col, PcnTools_Mods, PcnTools_Sel, PcnTools_Pv, PcnTools_About
	global PcnTools_ModClip
	try (closeRolloutFloater PcnTools_Flt) catch()

	struct PcnToolsS
	(
		version = "1.4.0",
		lang = "US",
		iniFile = (getDir #plugcfg) + "\\Pcn_Tools.ini",
		exts = #(".max", ".dwg", ".dxf", ".skp", ".rvt", ".fbx", ".obj", ".3ds", ".stl"),

		-- ---------- textos (EN / PT / ES) ----------
		keys = #("imp", "folder", "clean", "sub", "lines", "group", "cleanSel", "pick", "pickFolder", \
		         "noFiles", "noSel", "done", "objs", "files", "canceled", "rvtWarn", "fail", "failSkp", \
		         "about", "rights", "paste", "noClip", "clipFail", \
		         "grids", "newGrid", "home", "gridView", "gridSel", "coordGrid", "coordView", "gridP1", "gridP2", \
		         "start", "end", "wName", "wLayer", "wMat", "wRand", "wSel", "wNum", "wLines", "wShort", \
		         "mods", "mCopy", "mPaste", "mStack", "mUnique", "mEmpty", "mNoMod", "mHave", "mSkip", "mClear", \
		         "ms", "msSel", "msRef", "msOnly", "msOn", "msOff", "msOffVp", "msDel", "msTop", "msBot", "msNone", "msAllObj", "msSelObj", \
		         "mat", "matNo", "matDel", "matLines", "matAll", \
		         "cp", "cpEmpty", "cpOpen", "cpNewer", "cpOld", \
		         "sel", "sAll", "sInv", "sInvH", "sNone", "hSel", "hUnsel", "uSel", "uAll", \
		         "pv", "pvTop", "pvMid", "pvBot", "vAll", "vTip", \
		         "rl", "rlBtn", "rlNone", "rlSearch", "rlDone", "rlOf", "rlMiss", "rlCanceled", \
		         "col", "colMaps", "colOther", "colMax", "colSave", "colCopied", "colMissing", \
		         "tx", "txSize", "txBack", "txShowSel", "txHideSel", "txShowAll", "txHideAll", "txNoNitrous", \
		         "cl", "clAn", "clGo", "clLay", "clGrp", "clEmp", "clZero", "clDup", "clDupNone", "clNothing", "txBackTip", "cpPrev", "gFromObj", "gTip", "pvTip", "pvBase", "pvCenter", "clConfirm", "colRel", "colRelTip", "gSel", "gUse", "pasteSetup", \
		       "dUS", "dBR", "dES", "dIT", "dRU", "dwgTip", "cpRefresh"),
		en = #("Import project (MAX, DWG, SKP, RVT, FBX...)", "Import all files in a folder...", \
		       "Clean after import", "Keep CAD layers as sublayers", "Delete lines (SKP)", \
		       "One group per file", "Clean selection", "Choose the files", "Choose the folder", \
		       "No supported files in this folder.", "Select the objects first.", "Done:", "objects", \
		       "file(s)", "Canceled.", "Revit: the first import may install a component and take a while.", \
		       "Could not import:", "If the file is from a newer program version (SketchUp, 3ds Max...), save it in an older version and try again.", \
		       "About", "All rights reserved.", "Paste from CAD (Ctrl+C in your CAD first)", \
		       "Nothing to paste. Copy the drawing in your CAD (Ctrl+C) and try again.", \
		       "Could not read this drawing. If your CAD is newer than 3ds Max, save it as an older DWG version and try again.", \
		       "Work Grids", "New grid from 2 points (along a wall)", "Homegrid", "Grid view", "Select", \
		       "Coords: Grid", "Coords: View", "Click the first point", "Click the second point (X direction)", \
		       "Start", "End", "By name", "By layer", "By material", "Random", "Selected only", \
		       "Ignore number at the end (Chair001 = Chair)", "Also color lines (CAD)", "Short palette (16 colors)", \
		       "Copy Modifiers", "Copy", "Paste", "Copy the whole stack", "Unique", \
		       "Empty slot.", "This object has no modifiers.", "Copied:", "skipped (not compatible)", "Clear", \
		       "Select Modifiers", "Select objects with this modifier", "Refresh list", "Apply only to selected objects", "Enable", "Disable", \
		       "Off in viewport only", "Delete", "Move to top", "Move to bottom", "No modifiers in the scene.", "All objects", "Selected", \
		       "Materials", "Select objects without material", "Remove material from selected", \
		       "Ignore lines", "All objects have a material.", \
		       "Copy Between Max", "empty", "Open folder", "This copy came from a newer 3ds Max and cannot be opened here.", "Different Max versions (save as oldest possible)", \
		       "Selection and Hide", "Select all", "Invert", "Invert + hidden", "Select none", \
		       "Hide selected", "Hide unselected", "Unhide selected", "Unhide all", "Pivot", "Top", "Middle", "Bottom", "Everything visible", \
		       "Unhides all objects, all layers and all categories (Display panel > Hide by Category). Use it when things stay invisible even after Unhide All.", \
		       "Relink Files", "Choose a folder and relink...", "No missing files in this scene.", "Searching (Esc cancels)...", \
		       "Relinked", "of", "Not found:", "Search canceled.", \
		       "Scene Collector", "Collect into \\maps next to the .max", "Collect into another folder...", \
		       "Also save a copy of the .max there", "Save the scene first (the \\maps folder goes next to the .max).", \
		       "files copied and relinked", "Missing files (not copied):", \
		       "Viewport Textures", "Size:", "Back to 128 when saving the file", \
		       "Show (selected)", "Hide (selected)", "Show (all)", "Hide (all)", \
		       "This only works with the Nitrous viewport.", \
		       "Clean Scene", "Analyze", "Clean checked", "Empty layers", "Empty groups", \
		       "Empty objects (0 faces / 0 splines)", "Zero-size objects", "Select duplicates (same place)", \
		       "No duplicates found.", "Nothing to clean.", \
		       "Recommended. Viewport textures at 2048/4096 make the scene heavy: slow to save and open, and it may even crash. With this on, the size goes back to 128 every time you save.", "Preview thumbnail", "Grid from selection", "Mark a grid in the list, then use the buttons below. 2 clicks also make it the active grid.", "Click a point of the cube to move the pivot there. Each selected object uses its own box (works with rotated objects).", "Base pivot", "Center pivot", "Check the numbers above. Click Clean again to delete.", "Relink this scene to the new folder (organize my PC)", \
		       "On: your open scene starts using the copied files. Off: your scene keeps the original files; only the copied .max points to the new folder (best for sending to someone).", "Select grid", "Use as grid", \
		       "First time only: the 3ds Max import window will open now.\n\nTo keep the color of each CAD line, set\n\"Derive AutoCAD Primitives by\" = \"Entity, Blocks as Node Hierarchy\"\nand click OK.\n\nFrom now on Paste from CAD uses this setting without any window, for any CAD program.", \
		       "English - so everyone around the world can understand.", "Thanks to my Brazilian friends who tested and helped with this project: Igor Mattioli, Felipe Junqueira, Lucas Krueger and Vinicius Nogueira. And to Nereu Felzke and Juliano Salazar, who have helped me since my start in 3D.", "For my friends in Latin America.", "In honor of my friend Francesco Gaiba.", "In honor of my friend Andrey Tikhoshkov.", "This DWG may be newer than this 3ds Max can read. In your CAD, use Save As and pick an older DWG version (AutoCAD 2013 or 2010), then import again.", "Refresh"),
		pt = #("Importar projeto (MAX, DWG, SKP, RVT, FBX...)", "Importar todos de uma pasta...", \
		       "Limpar ao importar", "Manter layers do CAD como sublayers", "Apagar linhas (SKP)", \
		       "Um grupo por arquivo", "Limpar seleção", "Escolha os arquivos", "Escolha a pasta", \
		       "Nenhum arquivo compatível nesta pasta.", "Selecione os objetos primeiro.", "Pronto:", "objetos", \
		       "arquivo(s)", "Cancelado.", "Revit: a primeira importação pode instalar um componente e demorar.", \
		       "Não foi possível importar:", "Se o arquivo for de uma versão mais nova do programa (SketchUp, 3ds Max...), salve numa versão mais antiga e tente de novo.", \
		       "Sobre", "Todos os direitos reservados.", "Colar do CAD (Ctrl+C no CAD antes)", \
		       "Nada para colar. Copie o desenho no seu CAD (Ctrl+C) e tente de novo.", \
		       "Não foi possível ler este desenho. Se o seu CAD for mais novo que o 3ds Max, salve como DWG de versão mais antiga e tente de novo.", \
		       "Grids de Trabalho", "Nova grid por 2 pontos (pela parede)", "Homegrid", "Vista da grid", "Selecionar", \
		       "Coord.: Grid", "Coord.: View", "Clique o primeiro ponto", "Clique o segundo ponto (direção do X)", \
		       "Início", "Fim", "Por nome", "Por layer", "Por material", "Aleatória", "Só selecionados", \
		       "Ignorar número no fim (Cadeira001 = Cadeira)", "Colorir também linhas (CAD)", "Paleta curta (16 cores)", \
		       "Copiar Modificadores", "Copiar", "Colar", "Copiar a pilha inteira", "Único", \
		       "Slot vazio.", "Este objeto não tem modificadores.", "Copiado:", "ignorados (não compatíveis)", "Limpar", \
		       "Selecionar Modifiers", "Selecionar objetos com este modifier", "Atualizar lista", "Aplicar só nos selecionados", "Ligar", "Desligar", \
		       "Desligar só na viewport", "Apagar", "Mandar p/ topo", "Mandar p/ base", "Nenhum modifier na cena.", "Todos os objetos", "Selecionados", \
		       "Materiais", "Selecionar sem material", "Remover material dos selecionados", \
		       "Ignorar linhas", "Todos os objetos têm material.", \
		       "Copiar entre Max", "vazio", "Abrir pasta", "Esta cópia veio de um 3ds Max mais novo e não abre neste.", "Versões diferentes do Max (salva na mais antiga)", \
		       "Seleção e Esconder", "Selecionar tudo", "Inverter", "Inverter + ocult.", "Desselecionar", \
		       "Esconder selec.", "Esconder o resto", "Mostrar selec.", "Mostrar tudo", "Pivô", "Topo", "Meio", "Base", "Tudo visível", \
		       "Mostra todos os objetos, todos os layers e todas as categorias (painel Display > Hide by Category). Use quando algo continua invisível mesmo depois do Unhide All.", \
		       "Relink de Arquivos", "Escolher pasta e relinkar...", "Nenhum arquivo faltando nesta cena.", "Procurando (Esc cancela)...", \
		       "Relinkados", "de", "Não encontrados:", "Busca cancelada.", \
		       "Coletor da Cena", "Juntar em \\maps ao lado do .max", "Juntar em outra pasta...", \
		       "Salvar também uma cópia do .max lá", "Salve a cena primeiro (a pasta \\maps fica ao lado do .max).", \
		       "arquivos copiados e relinkados", "Arquivos faltando (não copiados):", \
		       "Textura na Viewport", "Tamanho:", "Voltar para 128 ao salvar o arquivo", \
		       "Mostrar (selec.)", "Esconder (selec.)", "Mostrar (todos)", "Esconder (todos)", \
		       "Isso só funciona com a viewport Nitrous.", \
		       "Limpar Cena", "Analisar", "Limpar marcados", "Layers vazios", "Grupos vazios", \
		       "Objetos vazios (0 faces / 0 splines)", "Objetos de tamanho zero", "Selecionar duplicados (mesmo lugar)", \
		       "Nenhum duplicado encontrado.", "Nada para limpar.", \
		       "Recomendado. Textura na viewport em 2048/4096 deixa a cena pesada: demora para salvar e abrir, e pode até travar. Com isto ligado, o tamanho volta para 128 sempre que você salvar.", "Miniatura (preview)", "Grid da seleção", "Marque uma grid na lista e use os botões abaixo. 2 cliques também passam a usar a grid.", "Clique num ponto do cubo para levar o pivô até ele. Cada objeto selecionado usa a própria caixa (funciona com objeto girado).", "Pivô na base", "Pivô no centro", "Confira os números acima. Clique em Limpar de novo para apagar.", "Relinkar esta cena para a pasta nova (organizar meu PC)", \
		       "Ligado: a cena aberta passa a usar os arquivos copiados. Desligado: sua cena continua nos arquivos originais; só o .max copiado aponta para a pasta nova (melhor para enviar para alguém).", "Selecionar grid", "Usar como grid", \
		       "Só na primeira vez: a janela de importação do 3ds Max vai abrir agora.\n\nPara manter a cor de cada linha do CAD, escolha\n\"Derive AutoCAD Primitives by\" = \"Entity, Blocks as Node Hierarchy\"\ne clique em OK.\n\nDaqui para frente o Paste from CAD usa essa opção sem janela nenhuma, para qualquer programa de CAD.", \
		       "Inglês - para o mundo inteiro entender.", "Obrigado aos amigos brasileiros que testaram e ajudaram neste projeto: Igor Mattioli, Felipe Junqueira, Lucas Krueger e Vinicius Nogueira. E a Nereu Felzke e Juliano Salazar, que me ajudam desde o meu início no 3D.", "Para meus amigos da América Latina.", "Homenagem ao meu amigo Francesco Gaiba.", "Homenagem ao meu amigo Andrey Tikhoshkov.", "Este DWG pode ser mais novo do que este 3ds Max consegue ler. No seu CAD, use Salvar como e escolha uma versão mais antiga do DWG (AutoCAD 2013 ou 2010) e importe de novo.", "Atualizar"),
		es = #("Importar proyecto (MAX, DWG, SKP, RVT, FBX...)", "Importar todos de una carpeta...", \
		       "Limpiar al importar", "Mantener capas del CAD como subcapas", "Borrar líneas (SKP)", \
		       "Un grupo por archivo", "Limpiar selección", "Elija los archivos", "Elija la carpeta", \
		       "No hay archivos compatibles en esta carpeta.", "Seleccione los objetos primero.", "Listo:", "objetos", \
		       "archivo(s)", "Cancelado.", "Revit: la primera importación puede instalar un componente y tardar.", \
		       "No se pudo importar:", "Si el archivo es de una versión más nueva del programa (SketchUp, 3ds Max...), guárdelo en una versión anterior e intente de nuevo.", \
		       "Acerca de", "Todos los derechos reservados.", "Pegar desde CAD (Ctrl+C en su CAD antes)", \
		       "Nada para pegar. Copie el dibujo en su CAD (Ctrl+C) e intente de nuevo.", \
		       "No se pudo leer este dibujo. Si su CAD es más nuevo que 3ds Max, guárdelo como DWG de una versión anterior e intente de nuevo.", \
		       "Rejillas de Trabajo", "Nueva rejilla por 2 puntos (por la pared)", "Homegrid", "Vista de rejilla", "Seleccionar", \
		       "Coord.: Grid", "Coord.: View", "Haga clic en el primer punto", "Haga clic en el segundo punto (dirección de X)", \
		       "Inicio", "Final", "Por nombre", "Por capa", "Por material", "Aleatorio", "Solo seleccionados", \
		       "Ignorar número al final (Silla001 = Silla)", "Colorear también líneas (CAD)", "Paleta corta (16 colores)", \
		       "Copiar Modificadores", "Copiar", "Pegar", "Copiar la pila completa", "Único", \
		       "Ranura vacía.", "Este objeto no tiene modificadores.", "Copiado:", "omitidos (no compatibles)", "Limpiar", \
		       "Seleccionar Modificadores", "Seleccionar objetos con este modificador", "Actualizar lista", "Aplicar solo a seleccionados", "Activar", "Desactivar", \
		       "Apagar solo en visor", "Borrar", "Mover arriba", "Mover abajo", "No hay modificadores en la escena.", "Todos los objetos", "Seleccionados", \
		       "Materiales", "Seleccionar objetos sin material", "Quitar material de seleccionados", \
		       "Ignorar líneas", "Todos los objetos tienen material.", \
		       "Copiar entre Max", "vacío", "Abrir carpeta", "Esta copia viene de un 3ds Max más nuevo y no se puede abrir aquí.", "Versiones distintas de Max (guarda en la más antigua)", \
		       "Selección y Ocultar", "Seleccionar todo", "Invertir", "Invertir + ocult.", "Deseleccionar", \
		       "Ocultar selec.", "Ocultar no selec.", "Mostrar selec.", "Mostrar todo", "Pivote", "Arriba", "Medio", "Abajo", "Todo visible", \
		       "Muestra todos los objetos, todas las capas y todas las categorías (panel Display > Hide by Category). Úselo cuando algo sigue invisible incluso después de Unhide All.", \
		       "Revincular Archivos", "Elegir carpeta y revincular...", "No faltan archivos en esta escena.", "Buscando (Esc cancela)...", \
		       "Revinculados", "de", "No encontrados:", "Búsqueda cancelada.", \
		       "Recolector de Escena", "Reunir en \\maps junto al .max", "Reunir en otra carpeta...", \
		       "Guardar también una copia del .max allí", "Guarde la escena primero (la carpeta \\maps va junto al .max).", \
		       "archivos copiados y revinculados", "Archivos faltantes (no copiados):", \
		       "Texturas en el Visor", "Tamaño:", "Volver a 128 al guardar el archivo", \
		       "Mostrar (selec.)", "Ocultar (selec.)", "Mostrar (todos)", "Ocultar (todos)", \
		       "Esto solo funciona con el visor Nitrous.", \
		       "Limpiar Escena", "Analizar", "Limpiar marcados", "Capas vacías", "Grupos vacíos", \
		       "Objetos vacíos (0 caras / 0 splines)", "Objetos de tamaño cero", "Seleccionar duplicados (mismo lugar)", \
		       "No se encontraron duplicados.", "Nada que limpiar.", \
		       "Recomendado. Las texturas del visor en 2048/4096 hacen la escena pesada: tarda en guardar y abrir, y hasta puede colgarse. Con esto activado, el tamaño vuelve a 128 cada vez que guardas.", "Miniatura (vista previa)", "Rejilla de selección", "Marque una rejilla en la lista y use los botones de abajo. 2 clics también la convierten en la rejilla activa.", "Haga clic en un punto del cubo para llevar el pivote allí. Cada objeto seleccionado usa su propia caja (funciona con objetos girados).", "Pivote en la base", "Pivote al centro", "Revise los números de arriba. Haga clic en Limpiar de nuevo para borrar.", "Revincular esta escena a la carpeta nueva (organizar mi PC)", \
		       "Activado: la escena abierta pasa a usar los archivos copiados. Desactivado: su escena sigue con los archivos originales; solo el .max copiado apunta a la carpeta nueva (mejor para enviar a alguien).", "Selec. rejilla", "Usar como rejilla", \
		       "Solo la primera vez: ahora se abrirá la ventana de importación de 3ds Max.\n\nPara mantener el color de cada línea del CAD, elija\n\"Derive AutoCAD Primitives by\" = \"Entity, Blocks as Node Hierarchy\"\ny haga clic en OK.\n\nDesde ahora Paste from CAD usa esta opción sin ninguna ventana, para cualquier programa de CAD.", \
		       "Inglés - para que todo el mundo entienda.", "Gracias a mis amigos brasileños que probaron y ayudaron en este proyecto: Igor Mattioli, Felipe Junqueira, Lucas Krueger y Vinicius Nogueira. Y a Nereu Felzke y Juliano Salazar, que me ayudan desde mis inicios en el 3D.", "Para mis amigos de Latinoamérica.", "Homenaje a mi amigo Francesco Gaiba.", "Homenaje a mi amigo Andrey Tikhoshkov.", "Este DWG puede ser más nuevo de lo que este 3ds Max puede leer. En tu CAD, usa Guardar como y elige una versión más antigua del DWG (AutoCAD 2013 o 2010), y vuelve a importar.", "Actualizar"),
		it = #("Importa progetto (MAX, DWG, SKP, RVT, FBX...)", \
		       "Importa tutti i file di una cartella...", \
		       "Pulisci dopo l'importazione", \
		       "Mantieni i layer del CAD come sottolayer", \
		       "Elimina le linee (SKP)", \
		       "Un gruppo per file", \
		       "Pulisci selezione", \
		       "Scegli i file", \
		       "Scegli la cartella", \
		       "Nessun file compatibile in questa cartella.", \
		       "Seleziona prima gli oggetti.", \
		       "Fatto:", \
		       "oggetti", \
		       "file", \
		       "Annullato.", \
		       "Revit: la prima importazione può installare un componente e richiedere tempo.", \
		       "Impossibile importare:", \
		       "Se il file è di una versione più recente del programma (SketchUp, 3ds Max...), salvalo in una versione precedente e riprova.", \
		       "Info", \
		       "Tutti i diritti riservati.", \
		       "Incolla dal CAD (prima Ctrl+C nel tuo CAD)", \
		       "Niente da incollare. Copia il disegno nel tuo CAD (Ctrl+C) e riprova.", \
		       "Impossibile leggere questo disegno. Se il tuo CAD è più recente di 3ds Max, salvalo come DWG di una versione precedente e riprova.", \
		       "Griglie di Lavoro", \
		       "Nuova griglia da 2 punti (lungo un muro)", \
		       "Homegrid", \
		       "Vista griglia", \
		       "Seleziona", \
		       "Coord.: Griglia", \
		       "Coord.: Vista", \
		       "Clicca il primo punto", \
		       "Clicca il secondo punto (direzione X)", \
		       "Inizio", \
		       "Fine", \
		       "Per nome", \
		       "Per layer", \
		       "Per materiale", \
		       "Casuale", \
		       "Solo selezionati", \
		       "Ignora il numero finale (Sedia001 = Sedia)", \
		       "Colora anche le linee (CAD)", \
		       "Palette ridotta (16 colori)", \
		       "Copia Modificatori", \
		       "Copia", \
		       "Incolla", \
		       "Copia tutto lo stack", \
		       "Unico", \
		       "Slot vuoto.", \
		       "Questo oggetto non ha modificatori.", \
		       "Copiato:", \
		       "saltati (non compatibili)", \
		       "Svuota", \
		       "Seleziona Modificatori", \
		       "Seleziona gli oggetti con questo modificatore", \
		       "Aggiorna lista", \
		       "Applica solo agli oggetti selezionati", \
		       "Attiva", \
		       "Disattiva", \
		       "Disattiva solo nel viewport", \
		       "Elimina", \
		       "Sposta in cima", \
		       "Sposta in fondo", \
		       "Nessun modificatore nella scena.", \
		       "Tutti gli oggetti", \
		       "Selezionati", \
		       "Materiali", \
		       "Seleziona oggetti senza materiale", \
		       "Rimuovi il materiale dai selezionati", \
		       "Ignora le linee", \
		       "Tutti gli oggetti hanno un materiale.", \
		       "Copia tra Max", \
		       "vuoto", \
		       "Apri cartella", \
		       "Questa copia viene da un 3ds Max più recente e non si può aprire qui.", \
		       "Versioni diverse di Max (salva nella più vecchia)", \
		       "Selezione e Nascondi", \
		       "Seleziona tutto", \
		       "Inverti", \
		       "Inverti + nasc.", \
		       "Deseleziona", \
		       "Nascondi selez.", \
		       "Nascondi il resto", \
		       "Mostra selez.", \
		       "Mostra tutto", \
		       "Pivot", \
		       "Sopra", \
		       "Centro", \
		       "Sotto", \
		       "Tutto visibile", \
		       "Mostra tutti gli oggetti, tutti i layer e tutte le categorie (pannello Display > Hide by Category). Usalo quando qualcosa resta invisibile anche dopo Unhide All.", \
		       "Ricollega File", \
		       "Scegli una cartella e ricollega...", \
		       "Nessun file mancante in questa scena.", \
		       "Ricerca in corso (Esc annulla)...", \
		       "Ricollegati", \
		       "di", \
		       "Non trovati:", \
		       "Ricerca annullata.", \
		       "Raccogli Scena", \
		       "Raccogli in \\maps accanto al .max", \
		       "Raccogli in un'altra cartella...", \
		       "Salva anche una copia del .max lì", \
		       "Salva prima la scena (la cartella \\maps va accanto al .max).", \
		       "file copiati e ricollegati", \
		       "File mancanti (non copiati):", \
		       "Texture nel Viewport", \
		       "Dimensione:", \
		       "Torna a 128 quando salvi il file", \
		       "Mostra (selez.)", \
		       "Nascondi (selez.)", \
		       "Mostra (tutte)", \
		       "Nascondi (tutte)", \
		       "Funziona solo con il viewport Nitrous.", \
		       "Pulisci Scena", \
		       "Analizza", \
		       "Pulisci selezionati", \
		       "Layer vuoti", \
		       "Gruppi vuoti", \
		       "Oggetti vuoti (0 facce / 0 spline)", \
		       "Oggetti di dimensione zero", \
		       "Seleziona duplicati (stessa posizione)", \
		       "Nessun duplicato trovato.", \
		       "Niente da pulire.", \
		       "Consigliato. Le texture del viewport a 2048/4096 appesantiscono la scena: lenta da salvare e aprire, e può persino bloccarsi. Con questa opzione, la dimensione torna a 128 ogni volta che salvi.", \
		       "Anteprima (miniatura)", \
		       "Griglia da selezione", \
		       "Segna una griglia nella lista e usa i pulsanti sotto. Anche 2 clic la rendono la griglia attiva.", \
		       "Clicca un punto del cubo per spostare lì il pivot. Ogni oggetto selezionato usa il proprio box (funziona con oggetti ruotati).", \
		       "Pivot alla base", \
		       "Pivot al centro", \
		       "Controlla i numeri qui sopra. Clicca di nuovo su Pulisci per eliminare.", \
		       "Ricollega questa scena alla nuova cartella (organizzare il mio PC)", \
		       "Attivo: la scena aperta inizia a usare i file copiati. Disattivo: la tua scena mantiene i file originali; solo il .max copiato punta alla nuova cartella (meglio per inviarla a qualcuno).", \
		       "Seleziona griglia", \
		       "Usa come griglia", \
		       "Solo la prima volta: ora si aprirà la finestra di importazione di 3ds Max.\n\nPer mantenere il colore di ogni linea del CAD, imposta\n\"Derive AutoCAD Primitives by\" = \"Entity, Blocks as Node Hierarchy\"\ne clicca OK.\n\nDa ora in poi Incolla dal CAD usa questa impostazione senza nessuna finestra, per qualsiasi programma CAD.", \
		       "Inglese - perché tutto il mondo possa capire.", "Grazie ai miei amici brasiliani che hanno testato e aiutato in questo progetto: Igor Mattioli, Felipe Junqueira, Lucas Krueger e Vinicius Nogueira. E a Nereu Felzke e Juliano Salazar, che mi aiutano dai miei inizi nel 3D.", "Per i miei amici dell'America Latina.", "Omaggio al mio amico Francesco Gaiba.", "Omaggio al mio amico Andrey Tikhoshkov.", "Questo DWG potrebbe essere più recente di quanto questo 3ds Max riesca a leggere. Nel tuo CAD usa Salva con nome e scegli una versione DWG più vecchia (AutoCAD 2013 o 2010), poi importa di nuovo.", "Aggiorna"),
		ru = #("Импорт проекта (MAX, DWG, SKP, RVT, FBX...)", \
		       "Импорт всех файлов из папки...", \
		       "Очистить после импорта", \
		       "Сохранить слои CAD как подслои", \
		       "Удалить линии (SKP)", \
		       "Одна группа на файл", \
		       "Очистить выделенное", \
		       "Выберите файлы", \
		       "Выберите папку", \
		       "В этой папке нет поддерживаемых файлов.", \
		       "Сначала выделите объекты.", \
		       "Готово:", \
		       "объектов", \
		       "файл(ов)", \
		       "Отменено.", \
		       "Revit: первый импорт может установить компонент и занять время.", \
		       "Не удалось импортировать:", \
		       "Если файл из более новой версии программы (SketchUp, 3ds Max...), сохраните его в более старой версии и попробуйте снова.", \
		       "О программе", \
		       "Все права защищены.", \
		       "Вставить из CAD (сначала Ctrl+C в CAD)", \
		       "Нечего вставлять. Скопируйте чертеж в CAD (Ctrl+C) и попробуйте снова.", \
		       "Не удалось прочитать чертеж. Если ваш CAD новее 3ds Max, сохраните его как DWG более старой версии и попробуйте снова.", \
		       "Рабочие Сетки", \
		       "Новая сетка по 2 точкам (вдоль стены)", \
		       "Homegrid", \
		       "Вид сетки", \
		       "Выделить", \
		       "Коорд.: Сетка", \
		       "Коорд.: Вид", \
		       "Щелкните первую точку", \
		       "Щелкните вторую точку (направление X)", \
		       "Начало", \
		       "Конец", \
		       "По имени", \
		       "По слою", \
		       "По материалу", \
		       "Случайно", \
		       "Только выделенные", \
		       "Игнорировать номер в конце (Стул001 = Стул)", \
		       "Красить также линии (CAD)", \
		       "Короткая палитра (16 цветов)", \
		       "Копировать Модификаторы", \
		       "Копировать", \
		       "Вставить", \
		       "Копировать весь стек", \
		       "Отдельно", \
		       "Слот пуст.", \
		       "У этого объекта нет модификаторов.", \
		       "Скопировано:", \
		       "пропущено (несовместимо)", \
		       "Очистить", \
		       "Выбор Модификаторов", \
		       "Выделить объекты с этим модификатором", \
		       "Обновить список", \
		       "Применять только к выделенным", \
		       "Включить", \
		       "Выключить", \
		       "Выкл. только во вьюпорте", \
		       "Удалить", \
		       "Наверх", \
		       "Вниз", \
		       "В сцене нет модификаторов.", \
		       "Все объекты", \
		       "Выделенные", \
		       "Материалы", \
		       "Выделить объекты без материала", \
		       "Убрать материал с выделенных", \
		       "Игнорировать линии", \
		       "У всех объектов есть материал.", \
		       "Копирование Между Max", \
		       "пусто", \
		       "Открыть папку", \
		       "Эта копия сделана в более новом 3ds Max и не может быть открыта здесь.", \
		       "Разные версии Max (сохранить в самой старой)", \
		       "Выделение и Скрытие", \
		       "Выделить все", \
		       "Инвертировать", \
		       "Инверт. + скрытые", \
		       "Снять выделение", \
		       "Скрыть выделенные", \
		       "Скрыть остальные", \
		       "Показать выдел.", \
		       "Показать все", \
		       "Опорная Точка", \
		       "Верх", \
		       "Середина", \
		       "Низ", \
		       "Все видимым", \
		       "Показывает все объекты, все слои и все категории (панель Display > Hide by Category). Используйте, когда что-то остается невидимым даже после Unhide All.", \
		       "Перелинковка Файлов", \
		       "Выбрать папку и перелинковать...", \
		       "В этой сцене нет отсутствующих файлов.", \
		       "Поиск (Esc — отмена)...", \
		       "Перелинковано", \
		       "из", \
		       "Не найдено:", \
		       "Поиск отменен.", \
		       "Сборщик Сцены", \
		       "Собрать в \\maps рядом с .max", \
		       "Собрать в другую папку...", \
		       "Также сохранить туда копию .max", \
		       "Сначала сохраните сцену (папка \\maps создается рядом с .max).", \
		       "файлов скопировано и перелинковано", \
		       "Отсутствующие файлы (не скопированы):", \
		       "Текстуры во Вьюпорте", \
		       "Размер:", \
		       "Возвращать 128 при сохранении файла", \
		       "Показать (выдел.)", \
		       "Скрыть (выдел.)", \
		       "Показать (все)", \
		       "Скрыть (все)", \
		       "Работает только с вьюпортом Nitrous.", \
		       "Очистка Сцены", \
		       "Анализ", \
		       "Очистить отмеченное", \
		       "Пустые слои", \
		       "Пустые группы", \
		       "Пустые объекты (0 граней / 0 сплайнов)", \
		       "Объекты нулевого размера", \
		       "Выделить дубликаты (на одном месте)", \
		       "Дубликаты не найдены.", \
		       "Нечего очищать.", \
		       "Рекомендуется. Текстуры вьюпорта 2048/4096 утяжеляют сцену: она долго сохраняется и открывается и может даже зависнуть. Если включено, при каждом сохранении размер возвращается к 128.", \
		       "Миниатюра (превью)", \
		       "Сетка по выделенному", \
		       "Отметьте сетку в списке и используйте кнопки ниже. Двойной щелчок тоже делает ее активной.", \
		       "Щелкните точку куба, чтобы переместить туда опорную точку. Каждый выделенный объект использует свой габарит (работает с повернутыми объектами).", \
		       "Пивот внизу", \
		       "Пивот в центре", \
		       "Проверьте цифры выше. Нажмите Очистить еще раз, чтобы удалить.", \
		       "Перелинковать эту сцену на новую папку (порядок на моем ПК)", \
		       "Вкл.: открытая сцена начинает использовать скопированные файлы. Выкл.: ваша сцена остается с исходными файлами; только скопированный .max указывает на новую папку (лучше для отправки кому-то).", \
		       "Выделить сетку", \
		       "Сделать активной", \
		       "Только в первый раз: сейчас откроется окно импорта 3ds Max.\n\nЧтобы сохранить цвет каждой линии CAD, выберите\n\"Derive AutoCAD Primitives by\" = \"Entity, Blocks as Node Hierarchy\"\nи нажмите OK.\n\nДальше Вставить из CAD будет использовать эту настройку без окон, для любой CAD-программы.", \
		       "Английский - чтобы понимал весь мир.", "Спасибо бразильским друзьям, которые тестировали и помогали в этом проекте: Igor Mattioli, Felipe Junqueira, Lucas Krueger и Vinicius Nogueira. И Nereu Felzke и Juliano Salazar, которые помогают мне с самого начала в 3D.", "Для моих друзей из Латинской Америки.", "В честь моего друга Francesco Gaiba.", "В честь моего друга Andrey Tikhoshkov.", "Этот DWG может быть новее, чем умеет читать этот 3ds Max. В вашей CAD-программе выберите «Сохранить как» и более старую версию DWG (AutoCAD 2013 или 2010), затем импортируйте снова.", "Обновить"),

		fn tx k =
		(
			local i = findItem keys k
			if i == 0 then k
			else case lang of
			(
				"US": en[i]
				"ES": es[i]
				"BR": pt[i]
				"IT": it[i]
				"RU": ru[i]
				default: en[i]
			)
		),

		fn iniGet k = getINISetting iniFile "Pcn_Tools" k,
		fn iniSet k v = setINISetting iniFile "Pcn_Tools" k v,

		fn loadLang =
		(
			local v = iniGet "lang"
			if v == "EN" do v = "US"
			if v == "PT" do v = "BR"
			if v == "US" or v == "BR" or v == "ES" or v == "IT" or v == "RU" do lang = v
		),

		fn applyAll =
		(
			try (PcnTools_Lang.mark()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Imp.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Grid.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Wire.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Mods.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_ModSel.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Mat.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Cp.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Rl.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Tx.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Col.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Cl.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Sel.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_Pv.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
			try (PcnTools_About.applyLang()) catch (format "Pcn Tools: %\n" (getCurrentException()))
		),

		fn setLang l =
		(
			lang = l
			iniSet "lang" l
			applyAll()
		),

		-- ---------- objetos novos ----------
		-- todo objeto criado depois recebe um handle maior que os ja existentes
		fn maxHandle =
		(
			local m = 0
			for o in objects do (local h = o.inode.handle; if h > m do m = h)
			m
		),

		fn newSince h = for o in objects where o.inode.handle > h collect o,

		-- ---------- layers ----------
		fn nextProjectName =
		(
			local n = 1
			while (LayerManager.getLayerFromName ("000_Project" + (formattedPrint n format:"02d"))) != undefined do n += 1
			"000_Project" + (formattedPrint n format:"02d")
		),

		fn getLayer nm =
		(
			local l = LayerManager.getLayerFromName nm
			if l == undefined do l = LayerManager.newLayerFromName nm
			l
		),

		fn isWhite c = (c.r >= 250 and c.g >= 250 and c.b >= 250),
		fn isBlack c = (c.r <= 30 and c.g <= 30 and c.b <= 30),

		-- ---------- limpeza ----------
		-- devolve #(quantidade de objetos, nome do layer principal)
		fn cleanObjs objs subLayers cad:true =
		(
			objs = for o in objs where isValidNode o collect o
			local result = #(0, "")
			if objs.count > 0 do
			(
				local mainName = nextProjectName()
				local mainL = getLayer mainName
				local prefix = substring mainName 5 -1
				local cinza = color 200 200 200
				local cinzaEscuro = color 120 120 120
				local blocks = #()
				local srcNames = #()
				local subSrc = #()
				local subDst = #()
				local n = 0

				for o in objs do
				(
					if cad and classOf o == LinkComposite then append blocks o
					else
					(
						-- arquivos .max: so organiza os layers (cores, animacao e hierarquia ficam como vieram)
						if cad do
						(
							-- cor que o objeto mostrava no CAD (do layer ou propria)
							local c = if o.colorByLayer then o.layer.wirecolor else o.wirecolor
							-- branco = cinza claro; preto = cinza escuro (os dois somem na viewport)
							if isWhite c then c = cinza
							else if isBlack c do c = cinzaEscuro
							o.colorByLayer = false
							o.wirecolor = c

							-- controlador simples, mantendo a posicao
							if classOf o.transform.controller != prs do
							(
								local tm = o.transform
								o.transform.controller = prs()
								o.transform = tm
							)

							-- sai do bloco (instancias continuam instancias)
							local p = o.parent
							if p != undefined and classOf p == LinkComposite do
							(
								append blocks p
								o.parent = undefined
							)
						)

						-- layer
						local srcL = o.layer
						appendIfUnique srcNames srcL.name
						if subLayers then
						(
							local k = findItem subSrc srcL.name
							local dst
							if k == 0 then
							(
								dst = getLayer (prefix + "_" + srcL.name)
								try (dst.setParent mainL) catch()
								dst.wirecolor = srcL.wirecolor
								append subSrc srcL.name
								append subDst dst
							)
							else dst = subDst[k]
							dst.addNode o
						)
						else mainL.addNode o
						n += 1
					)
				)

				-- pais de bloco que ficaram vazios
				blocks = makeUniqueArray blocks
				local vazios = for b in blocks where isValidNode b and b.children.count == 0 collect b
				if vazios.count > 0 do delete vazios

				-- layers de origem que ficaram vazios (nunca o layer 0)
				for nm in srcNames where nm != "0" do
				(
					local l = LayerManager.getLayerFromName nm
					if l != undefined do try
					(
						if l.canDelete() do LayerManager.deleteLayerByName nm
					) catch()
				)

				result = #(n, mainName)
			)
			result
		),

		-- ---------- importacao ----------
		-- devolve #(arquivos ok, objetos, ultimo layer, arquivos com erro, cancelado)
		fn importFiles files doClean subLayers noLines doGroup noDialog:false =
		(
			local okFiles = 0
			local totObjs = 0
			local lastLayer = ""
			local failed = #()
			local canceled = false

			local temRvt = false
			for f in files where (toLower (getFilenameType f)) == ".rvt" do temRvt = true
			if temRvt do messageBox (tx "rvtWarn") title:"Pcn Tools"

			local i = 1
			local dialogDone = noDialog
			local tImp = 0
			local tLimpa = 0
			-- painel de comandos na aba Create: o painel Modify nao fica se atualizando a cada objeto
			try (max create mode) catch()
			while i <= files.count and not canceled do
			(
				local f = files[i]
				local h = maxHandle()
				-- primeiro arquivo: janela do proprio Max (resize, unidades...); os outros repetem as mesmas opcoes
				local ext = toLower (getFilenameType f)
				local isOk
				local t0 = timeStamp()
				if ext == ".max" then
				(
					-- merge sem janelas: nomes repetidos ganham numero, materiais repetidos sao renomeados
					isOk = try (mergeMAXFile f #noRedraw #autoRenameDups #renameMtlDups #neverReparent quiet:true) catch false
					if not isOk do append failed f
				)
				else
				(
					-- so o primeiro arquivo que nao e .max mostra a janela do Max; os outros repetem as opcoes
					isOk = if not dialogDone then (importFile f) else (importFile f #noPrompt)
					if not isOk do
					(
						if not dialogDone then canceled = true else append failed f
					)
					dialogDone = true
				)
				tImp += timeStamp() - t0
				if isOk do
				(
					okFiles += 1
					local t1 = timeStamp()
					local novos = newSince h
					-- sem desfazer: gravar o "undo" de milhares de objetos deixava a limpeza muito lenta
					-- (a propria importacao do Max tambem nao se desfaz)
					with redraw off
					(
						undo off
						(
							if noLines and (toLower (getFilenameType f)) == ".skp" do
							(
								local linhas = for o in novos where isValidNode o and superClassOf o == shape collect o
								if linhas.count > 0 do delete linhas
								novos = for o in novos where isValidNode o collect o
							)

							local mainL = undefined
							if doClean then
							(
								local r = cleanObjs novos subLayers cad:(ext != ".max")
								totObjs += r[1]
								if r[2] != "" do (lastLayer = r[2]; mainL = LayerManager.getLayerFromName r[2])
								novos = for o in novos where isValidNode o collect o
							)
							else totObjs += novos.count

							if doGroup and novos.count > 0 do
							(
								local g = group novos name:(getFilenameFile f)
								if mainL != undefined do mainL.addNode g
							)
						)
					)
					tLimpa += timeStamp() - t1
				)
				i += 1
			)
			format "Pcn Tools - import: % s, cleanup: % s, objects: %\n" ((tImp / 100) / 10.0) ((tLimpa / 100) / 10.0) totObjs
			#(okFiles, totObjs, lastLayer, failed, canceled)
		),

		-- ---------- colar do CAD ----------
		-- 1) AutoCAD / ZWCAD / DraftSight e parecidos: ao dar Ctrl+C eles salvam um DWG temporario
		--    e deixam o caminho dele na area de transferencia; procuramos esse caminho
		-- 2) arquivo .dwg/.dxf copiado no Explorer
		-- 3) DXF copiado como texto
		-- devolve o caminho de uma copia nossa na pasta temp, ou "" se nao achou nada
		fn findDwgPath txt =
		(
			local res = ""
			if txt != undefined and txt != "" do
			(
				local rx = dotNetClass "System.Text.RegularExpressions.Regex"
				local ms = rx.Matches txt "[A-Za-z]:\\[^\x00-\x1f<>\"|?*]*?\.(dwg|dxf)" (dotNetClass "System.Text.RegularExpressions.RegexOptions").IgnoreCase
				for i = 0 to ms.Count - 1 while res == "" do
				(
					local f = (ms.item[i]).Value
					if doesFileExist f do res = f
				)
			)
			res
		),

		fn clipToFile =
		(
			local src = ""
			local cb = dotNetClass "System.Windows.Forms.Clipboard"
			local dobj = try (cb.GetDataObject()) catch undefined
			if dobj != undefined do
			(
				-- 2) arquivos copiados no Explorer
				if cb.ContainsFileDropList() do
				(
					local col = cb.GetFileDropList()
					for i = 0 to col.Count - 1 while src == "" do
					(
						local f = col.item[i]
						local ext1 = toLower (getFilenameType f)
						if (ext1 == ".dwg" or ext1 == ".dxf") and doesFileExist f do src = f
					)
				)
				-- 1) formatos de CAD
				if src == "" do
				(
					local fmts = dobj.GetFormats()
					local enc = dotNetClass "System.Text.Encoding"
					for i = 1 to fmts.count while src == "" do
					(
						local fm = fmts[i]
						if (findString (toLower fm) "text") == undefined and (findString (toLower fm) "bitmap") == undefined do
						(
							local d = try (dobj.GetData fm) catch undefined
							if d != undefined do
							(
								local txt = undefined
								if isKindOf d String then txt = d
								else if (classOf d) == dotNetObject do
								(
									local bytes = try (d.ToArray asDotNetObject:true) catch undefined
									if bytes != undefined do
									(
										txt = enc.Unicode.GetString bytes
										src = findDwgPath txt
										if src == "" do txt = enc.Default.GetString bytes
									)
								)
								if src == "" do src = findDwgPath txt
							)
						)
					)
				)
				-- 3) DXF em texto
				if src == "" and cb.ContainsText() do
				(
					local t = cb.GetText()
					if (findString t "SECTION") != undefined and (findString t "ENTITIES") != undefined do
					(
						local tmpDxf = (getDir #temp) + "\\Pcn_Tools_clipboard.dxf"
						try ((dotNetClass "System.IO.File").WriteAllText tmpDxf t; src = tmpDxf) catch()
					)
				)
			)
			-- copia para a nossa pasta temp (o CAD pode apagar ou travar o original)
			local dst = ""
			if src != "" do
			(
				if (findString src "Pcn_Tools_clipboard") != undefined then dst = src
				else
				(
					dst = (getDir #temp) + "\\Pcn_Tools_clipboard" + (getFilenameType src)
					if doesFileExist dst do deleteFile dst
					if not (copyFile src dst) do dst = src
				)
			)
			dst
		),

		-- ---------- wire colors ----------
		palette16 = #((color 220 60 60), (color 60 160 220), (color 80 200 80), (color 230 180 30), \
		              (color 180 80 220), (color 40 200 180), (color 230 120 40), (color 200 80 140), \
		              (color 120 160 60), (color 90 120 210), (color 200 150 90), (color 150 70 70), \
		              (color 60 140 140), (color 160 110 200), (color 210 210 70), (color 150 150 150)),

		-- o mesmo nome gera sempre a mesma cor, em qualquer cena
		fn strHash str =
		(
			local h = 7
			for i = 1 to str.count do h = mod (h * 31 + (bit.charAsInt str[i])) 1000003
			h as integer
		),

		fn colorForKey key short =
		(
			local h = strHash (toLower key)
			if short then palette16[(mod h palette16.count) as integer + 1]
			else
			(
				local c = color 255 0 0
				c.h = mod (h * 0.618034 * 255.0) 255.0
				c.s = 140 + (mod h 70)
				c.v = 185 + (mod (h / 7) 60)
				c
			)
		),

		fn randomColor =
		(
			local c = color 255 0 0
			c.h = random 0.0 255.0
			c.s = random 140 210
			c.v = random 185 245
			c
		),

		-- tira o numero do fim do nome: Cadeira001, Cadeira_01, Cadeira.1 = Cadeira
		fn stripNum str =
		(
			local i = str.count
			while i >= 1 and (findString "0123456789" str[i]) != undefined do i -= 1
			while i >= 1 and (findString " _-." str[i]) != undefined do i -= 1
			if i < 1 then str else substring str 1 i
		),

		-- geometria sempre; linha so se pedir. Linha com Sweep ja e geometria
		fn isWireTarget o lines =
		(
			if isGroupHead o then false
			else
			(
				local sc = superClassOf o
				if sc == GeometryClass then (classOf o != TargetObject)
				-- linha so entra se pedir; linha com Sweep ja e geometria. "Enable in Renderer" continua sendo linha
				else if sc == shape then lines
				else false
			)
		),

		-- modo: #name #layer #material #random ; devolve quantos objetos mudaram
		fn wireColor mode selOnly lines noNum short =
		(
			local src = if selOnly then (selection as array) else (objects as array)
			local n = 0
			undo "Pcn Tools" on
			(
				for o in src where isWireTarget o lines do
				(
					local c = undefined
					case mode of
					(
						#name: c = colorForKey (if noNum then (stripNum o.name) else o.name) short
						#layer: c = colorForKey ("layer:" + o.layer.name) short
						#material: if o.material != undefined do c = colorForKey ("mtl:" + o.material.name) short
						default: c = randomColor()
					)
					if c != undefined do
					(
						-- sem isso a cor nao aparece quando o objeto esta com "cor por layer"
						o.colorByLayer = false
						o.wirecolor = c
						n += 1
					)
				)
			)
			redrawViews()
			n
		),

		-- ---------- selecionar modifiers ----------
		-- devolve #(classes, quantidade de objetos com cada uma), em ordem alfabetica
		fn modTypes =
		(
			local cls = #()
			local cnt = #()
			for o in objects where o.modifiers.count > 0 do
			(
				local vistos = #()
				for m in o.modifiers do
				(
					local c = classOf m
					if findItem vistos c == 0 do
					(
						append vistos c
						local k = findItem cls c
						if k == 0 then (append cls c; append cnt 1) else cnt[k] += 1
					)
				)
			)
			-- ordena pelo nome
			local nomes = for c in cls collect (c as string)
			local ord = for i = 1 to nomes.count collect i
			fn cmpIdx a b nms:#() = stricmp nms[a] nms[b]
			qsort ord cmpIdx nms:nomes
			#(for i in ord collect cls[i], for i in ord collect cnt[i])
		),

		-- acao: #on #off #offvp #delete ; devolve quantos objetos mudaram
		fn modAction cls act selOnly =
		(
			local src = if selOnly then (selection as array) else (objects as array)
			local n = 0
			undo "Pcn Tools" on
			(
				for o in src where o.modifiers.count > 0 do
				(
					local ms = for m in o.modifiers where classOf m == cls collect m
					if ms.count > 0 do
					(
						case act of
						(
							#on: for m in ms do (m.enabled = true; m.enabledInViews = true)
							#off: for m in ms do m.enabled = false
							#offvp: for m in ms do (m.enabled = true; m.enabledInViews = false)
							#delete: for m in ms do deleteModifier o m
						)
						n += 1
					)
				)
			)
			redrawViews()
			n
		),

		-- ---------- copiar entre Max ----------
		-- pasta temp do Windows: a mesma para todas as janelas e todas as versoes do Max
		fn cpDir =
		(
			local d = ((dotNetClass "System.IO.Path").GetTempPath()) + "Pcn_Tools"
			makeDir d all:true
			d
		),
		fn cpFile i = (cpDir()) + "\\slot" + (i as string) + ".max",
		fn cpIni = (cpDir()) + "\\slots.ini",

		fn cpPrevFile i = (cpDir()) + "\\slot" + (i as string) + ".bmp",

		-- miniatura: mostra so a selecao, enquadra, tira a foto e devolve tudo como estava
		-- (nada disso entra no Ctrl+Z; a vista volta com o undo de vista do proprio Max)
		fn cpPreview i =
		(
			local escondidos = #()
			local grade = try (viewport.getGridVisibility (viewport.activeViewport)) catch true
			-- guarda a vista para devolver exatamente como estava
			local vtm = try (viewport.getTM()) catch undefined
			local vfov = try (viewport.getFOV()) catch undefined
			local vfd = try (viewport.getFocalDistance()) catch undefined
			local ehCam = (try (viewport.getCamera()) catch undefined) != undefined
			try
			(
				with undo off
				(
					escondidos = for o in objects where not o.isHidden and not o.isSelected collect o
					for o in escondidos do o.isHidden = true
				)
				try (viewport.setGridVisibility (viewport.activeViewport) false) catch()
				-- em vista de camera nao enquadra (mexeria na camera)
				if not ehCam do max zoomext sel
				completeRedraw()
				local grande = gw.getViewportDib()
				local mini = bitmap 192 120 color:black
				copy grande mini
				mini.filename = cpPrevFile i
				save mini
				close mini
			) catch()
			if not ehCam do
			(
				if vtm != undefined do try (viewport.setTM vtm) catch()
				if vfov != undefined do try (viewport.setFOV vfov) catch()
				if vfd != undefined do try (viewport.setFocalDistance vfd) catch()
			)
			with undo off (for o in escondidos where isValidNode o do o.isHidden = false)
			try (viewport.setGridVisibility (viewport.activeViewport) grade) catch()
			completeRedraw()
		),

		fn cpCopy i old:false prev:true =
		(
			local isOk = false
			if selection.count == 0 then messageBox (tx "noSel") title:"Pcn Tools"
			else
			(
				-- ano deste Max (27000 = 2025) e o mais antigo que ele consegue salvar (3 versoes para tras)
				local esteAno = ((maxVersion())[1] / 1000) + 1998
				local anoSalvo = esteAno
				if old then
				(
					local alvo = esteAno - 3
					local ok2 = try (saveNodes (selection as array) (cpFile i) quiet:true saveAsVersion:alvo; true) catch false
					if ok2 then anoSalvo = alvo else saveNodes (selection as array) (cpFile i) quiet:true
				)
				else saveNodes (selection as array) (cpFile i) quiet:true
				local lt = getLocalTime()
				local dd = formattedPrint lt[4] format:"02d"
				local mm = formattedPrint lt[2] format:"02d"
				local hm = (formattedPrint lt[5] format:"02d") + ":" + (formattedPrint lt[6] format:"02d")
				local sec = "slot" + (i as string)
				setINISetting (cpIni()) sec "count" (selection.count as string)
				setINISetting (cpIni()) sec "dayMonth" (dd + "/" + mm)
				setINISetting (cpIni()) sec "monthDay" (mm + "/" + dd)
				setINISetting (cpIni()) sec "time" hm
				setINISetting (cpIni()) sec "from" (if maxFileName == "" then "Untitled" else (getFilenameFile maxFileName))
				setINISetting (cpIni()) sec "ver" (((anoSalvo - 1998) * 1000) as string)
				setINISetting (cpIni()) sec "year" (anoSalvo as string)
				setINISetting (cpIni()) sec "empty" "0"
				setINISetting (cpIni()) sec "stamp" ((timeStamp()) as string)
				setINISetting (cpIni()) sec "noPrev" (if prev then "0" else "1")
				if prev do cpPreview i
				isOk = true
			)
			isOk
		),

		fn cpInfo i =
		(
			local sec = "slot" + (i as string)
			local n = getINISetting (cpIni()) sec "count"
			if n == "" or (getINISetting (cpIni()) sec "empty") == "1" or not (doesFileExist (cpFile i)) then tx "cpEmpty"
			else
			(
				local d = getINISetting (cpIni()) sec (if lang == "US" then "monthDay" else "dayMonth")
				local y = getINISetting (cpIni()) sec "year"
				n + " obj · " + d + " " + (getINISetting (cpIni()) sec "time") + (if y != "" then (" · " + y) else "") + " · " + (getINISetting (cpIni()) sec "from")
			)
		),

		fn cpPaste i =
		(
			local sec = "slot" + (i as string)
			local f = cpFile i
			local v = (getINISetting (cpIni()) sec "ver") as integer
			if (getINISetting (cpIni()) sec "empty") == "1" or not (doesFileExist f) then false
			else if v != undefined and v > (maxVersion())[1] then (messageBox (tx "cpNewer") title:"Pcn Tools"; false)
			else
			(
				-- materiais com o mesmo nome usam o da cena (nao duplica material a cada colagem)
				clearSelection()
				mergeMAXFile f #select #autoRenameDups #useSceneMtlDups #neverReparent quiet:true
			)
		),

		-- limpar so marca os slots como vazios: nenhum arquivo e apagado (a proxima copia sobrescreve)
		fn cpClear = for i = 1 to 10 do setINISetting (cpIni()) ("slot" + (i as string)) "empty" "1",

		-- ---------- relink ----------
		-- todos os arquivos da cena (texturas, proxies, IES, HDRI...) pelo Asset Tracking do Max: vale para qualquer render
		fn rlMissing =
		(
			ATSOps.Refresh()
			local fs = #()
			ATSOps.GetFiles &fs
			local cena = toLower (maxFilePath + maxFileName)
			for f in fs where f != "" and (toLower f) != cena and (mapPaths.getFullFilePath f) == "" collect f
		),

		-- devolve #(relinkados, total faltando, lista dos nao achados, cancelado)
		fn rlRelink root =
		(
			local miss = rlMissing()
			local names = #()
			for f in miss do appendIfUnique names (toLower (filenameFromPath f))
			local found = for n in names collect ""
			local left = names.count
			local cancel = false

			if left > 0 do
			(
				local dirC = dotNetClass "System.IO.Directory"
				local fileC = dotNetClass "System.IO.File"
				local rp = (dotNetClass "System.IO.FileAttributes").ReparsePoint
				local stack = #(root)
				local cnt = 0
				progressStart (tx "rlSearch")
				-- percorre todas as subpastas, sem limite de nivel; pastas sem permissao sao puladas
				while stack.count > 0 and left > 0 and not cancel do
				(
					local d = stack[stack.count]
					deleteItem stack stack.count
					local files = try (dirC.GetFiles d) catch #()
					for f in files while left > 0 do
					(
						local k = findItem names (toLower (filenameFromPath f))
						if k > 0 and found[k] == "" do (found[k] = f; left -= 1)
					)
					local subs = try (dirC.GetDirectories d) catch #()
					for x in subs do
					(
						-- atalhos de pasta (junctions) ficam de fora para nao andar em circulo
						local isLink = try ((fileC.GetAttributes x).HasFlag rp) catch true
						if not isLink do append stack x
					)
					cnt += 1
					if (mod cnt 40) == 0 do
					(
						progressUpdate (mod (cnt / 40) 100)
						if getProgressCancel() do cancel = true
					)
				)
				progressEnd()
			)

			local n = 0
			local naoAchados = #()
			for f in miss do
			(
				local k = findItem names (toLower (filenameFromPath f))
				if k > 0 and found[k] != "" then
				(
					try
					(
						ATSOps.ClearSelection()
						ATSOps.SelectFiles #(f)
						ATSOps.SetPathOnSelection (getFilenamePath found[k])
						n += 1
					) catch (append naoAchados f)
				)
				else append naoAchados f
			)
			ATSOps.ClearSelection()
			ATSOps.Refresh()
			#(n, miss.count, naoAchados, cancel)
		),

		-- ---------- juntar arquivos ----------
		-- copia tudo o que a cena usa para a pasta e relinka para la; nao apaga nada
		-- nome repetido de pastas diferentes vai para uma subpasta (_2, _3...) para nao sobrescrever
		-- devolve #(copiados, faltando)
		fn collectFiles dest =
		(
			makeDir dest all:true
			ATSOps.Refresh()
			local fs = #()
			ATSOps.GetFiles &fs
			local cena = toLower (maxFilePath + maxFileName)
			local usados = #()      -- nomes ja usados nesta pasta (minusculo)
			local origens = #()     -- de onde veio cada um
			local n = 0
			local faltando = #()
			local pares = #()       -- #(caminho novo, pasta original) para poder desfazer o relink
			local fileC = dotNetClass "System.IO.File"
			for f in fs where f != "" and (toLower f) != cena do
			(
				local src = mapPaths.getFullFilePath f
				if src == "" then append faltando f
				else if (toLower (getFilenamePath src)) != (toLower (dest + "\\")) do
				(
					local nm = filenameFromPath src
					local pasta = dest
					local k = 1
					local pronto = false
					-- mesmo nome de outro arquivo (outra pasta ou tamanho diferente): vai para _2, _3...
					while not pronto do
					(
						local d2 = pasta + "\\" + nm
						local i = findItem usados (toLower d2)
						local conflito = if i > 0 then ((toLower origens[i]) != (toLower src)) \
						                 else ((doesFileExist d2) and (getFileSize d2) != (getFileSize src))
						if conflito then (k += 1; pasta = dest + "\\_" + (k as string)) else pronto = true
					)
					local dst = pasta + "\\" + nm
					makeDir pasta all:true
					local isOk = true
					if not (doesFileExist dst) do isOk = try (fileC.Copy src dst; true) catch false
					if isOk then
					(
						append usados (toLower dst)
						append origens src
						try
						(
							ATSOps.ClearSelection()
							ATSOps.SelectFiles #(f)
							ATSOps.SetPathOnSelection pasta
							append pares #(dst, getFilenamePath src)
							n += 1
						) catch (append faltando f)
					)
					else append faltando f
				)
			)
			ATSOps.ClearSelection()
			ATSOps.Refresh()
			#(n, faltando, pares)
		),

		-- devolve a cena aberta para os arquivos originais
		fn restorePaths pares =
		(
			for p in pares do try
			(
				ATSOps.ClearSelection()
				ATSOps.SelectFiles #(p[1])
				ATSOps.SetPathOnSelection p[2]
			) catch()
			ATSOps.ClearSelection()
			ATSOps.Refresh()
		),

		-- ---------- textura na viewport ----------
		fn txSetSize sz =
		(
			if NitrousGraphicsManager.isEnabled() do
			(
				NitrousGraphicsManager.SetTextureSizeLimit sz true
				iniSet "txSize" (sz as string)
			)
		),

		-- liga/desliga "Show Shaded Material in Viewport" (entra nos sub-materiais)
		fn txShow mtl st =
		(
			if mtl != undefined do
			(
				local n = getNumSubMtls mtl
				if n > 0 then (for i = 1 to n do txShow (getSubMtl mtl i) st)
				else try (mtl.showInViewport = st) catch()
			)
		),

		-- depois de mudar o tamanho, desliga e liga de novo os mapas que estavam visiveis (senao o Nitrous nao atualiza)
		fn txRefresh =
		(
			for m in sceneMaterials do
			(
				local vis = try (m.showInViewport) catch false
				if vis do (txShow m false; txShow m true)
			)
			redrawViews()
		),

		-- ---------- limpar cena ----------
		fn clEmptyLayers =
		(
			local res = #()
			local atual = LayerManager.current.name
			for i = 0 to LayerManager.count - 1 do
			(
				local l = LayerManager.getLayer i
				if l != undefined and l.name != "0" and l.name != atual do
				(
					local ns = #()
					l.nodes &ns
					local filhos = try (l.getNumChildren()) catch 0
					if ns.count == 0 and filhos == 0 do append res l.name
				)
			)
			res
		),
		fn clEmptyGroups = for o in objects where isGroupHead o and o.children.count == 0 collect o,
		fn clIsEmpty o =
		(
			local b = classOf o.baseObject
			if isGroupHead o then false
			else if b == Editable_Poly or b == Editable_mesh then ((try ((getPolygonCount o)[1]) catch 1) == 0)
			else if b == SplineShape or b == line then ((try (numSplines o) catch 1) == 0)
			else false
		),
		fn clEmptyObjs = for o in objects where (clIsEmpty o) collect o,

		-- so objetos "comuns": malha, spline e primitivas. Particulas, Forest, RailClone e outros plugins
		-- podem ter caixa zero no frame atual e mesmo assim gerar geometria no render: esses nunca entram
		fn clIsZero o tol =
		(
			local b = classOf o.baseObject
			local comum = (b == Editable_Poly or b == Editable_mesh or b == SplineShape or b == line or \
			               b == Box or b == Plane or b == Cylinder or b == Sphere or b == GeoSphere)
			if isGroupHead o or not comum then false
			else
			(
				local bb = nodeGetBoundingBox o o.transform
				(distance bb[1] bb[2]) < tol
			)
		),
		fn clZeroObjs =
		(
			local tol = units.decodeValue "1mm"
			for o in objects where (clIsZero o tol) collect o
		),

		-- duplicados: mesma classe, mesma caixa (tolerancia 1 mm) e mesma quantidade de faces e vertices
		-- o primeiro de cada grupo fica de fora da selecao; os outros (as copias) sao selecionados
		fn clDuplicates =
		(
			local tol = units.decodeValue "1mm"
			fn rnd v t = ((floor (v / t + 0.5)) as integer) as string
			local lista = #()
			for o in objects where not (isGroupHead o) and (isWireTarget o false) do
			(
				local bb = nodeGetBoundingBox o (matrix3 1)
				local pc = try (getPolygonCount o) catch #(0, 0)
				local k = ((classOf o.baseObject) as string) + "|" + (pc[1] as string) + "|" + (pc[2] as string)
				for v in #(bb[1].x, bb[1].y, bb[1].z, bb[2].x, bb[2].y, bb[2].z) do k += "|" + (rnd v tol)
				append lista #(k, o)
			)
			fn cmpK a b = stricmp a[1] b[1]
			qsort lista cmpK
			local dups = #()
			for i = 2 to lista.count where lista[i][1] == lista[i - 1][1] do append dups lista[i][2]
			dups
		),

		-- ---------- tooltips (EN / PT / ES) ----------
		ttKeys = #("imp_tt", \
		           "folder_tt", \
		           "paste_tt", \
		           "clean_tt", \
		           "sub_tt", \
		           "lines_tt", \
		           "group_tt", \
		           "cleanSel_tt", \
		           "rl_tt", \
		           "gSel_tt", \
		           "gUse_tt", \
		           "gFromObj_tt", \
		           "cpSlots_tt", \
		           "cpOpen_tt", \
		           "cpClear_tt", \
		           "cpOld_tt", \
		           "cpPrev_tt", \
		           "cpCopy_tt", \
		           "cpPaste_tt", \
		           "txSizeTip_tt", \
		           "txSelTip_tt", \
		           "txAllTip_tt", \
		           "wName_tt", \
		           "wLayer_tt", \
		           "wMat_tt", \
		           "wRand_tt", \
		           "wSel_tt", \
		           "wNum_tt", \
		           "wLines_tt", \
		           "wShort_tt", \
		           "matNo_tt", \
		           "matLines_tt", \
		           "matDel_tt", \
		           "clAn_tt", \
		           "clLay_tt", \
		           "clGrp_tt", \
		           "clEmp_tt", \
		           "clZero_tt", \
		           "clGo_tt", \
		           "clDup_tt", \
		           "mSlotsTip_tt", \
		           "mClearTip_tt", \
		           "mStackTip_tt", \
		           "mCopyTip_tt", \
		           "mNameTip_tt", \
		           "mPasteTip_tt", \
		           "mUniqueTip_tt", \
		           "msScopeTip_tt", \
		           "msListTip_tt", \
		           "msRefTip_tt", \
		           "msOnOffTip_tt", \
		           "msVpTip_tt", \
		           "msDelTip_tt", \
		           "msSelTip_tt", \
		           "sAllTip_tt", \
		           "sInvTip_tt", \
		           "sInvHTip_tt", \
		           "sNoneTip_tt", \
		           "hSelTip_tt", \
		           "hUnselTip_tt", \
		           "uSelTip_tt", \
		           "uAllTip_tt", \
		           "pvBaseTip_tt", \
		           "pvCenterTip_tt", \
		           "colMapsTip_tt", \
		           "colOtherTip_tt", \
		           "colMaxTip_tt", "cpRefresh_tt", "gRef_tt"),
		ttEn = #("Choose one or more files (DWG, DXF, SKP, RVT, FBX, MAX, OBJ, 3DS, STL). The 3ds Max import window opens for the first file; the others use the same options.", \
		           "Imports every supported file found in a folder, one after another.", \
		           "Copy the drawing in your CAD (Ctrl+C in AutoCAD, ZWCAD, DraftSight...) and click here to paste it into Max, already cleaned. Also works with a DWG/DXF file copied in Windows Explorer.", \
		           "Cleans what was just imported: explodes CAD blocks (instances are kept), keeps each line's original color (white becomes light gray, black becomes dark gray) and puts everything on a new layer 000_Project01, 02...", \
		           "Keeps the CAD layers (walls, dimensions, furniture...) as sublayers inside 000_ProjectNN, so you can still hide them one by one.", \
		           "SketchUp files only: deletes the edge lines that come with the model, so you don't have to delete them by hand.", \
		           "Puts each imported file in its own group, named after the file.", \
		           "Applies the same cleanup to the selected objects (for CAD you already imported some other way).", \
		           "Pick a folder: every missing texture, proxy, IES or HDRI of the scene is searched in it and in all its subfolders, and relinked automatically. Esc cancels.", \
		           "Selects in the scene the grid marked in the list.", \
		           "Starts working on the grid marked in the list (Homegrid goes back to the default grid).", \
		           "Creates a grid at the pivot of the selected object, rotated in Z like it, and makes it active. Great for rotated buildings: make a box along a wall and click here.", \
		           "Fewer / more copy slots.", \
		           "Opens the folder where the copies are saved (Windows temp folder, shared by all Max windows and versions).", \
		           "Marks all slots as empty. No file is deleted; the next copy overwrites it.", \
		           "Saves the copy in the oldest version this Max can write (3 versions back), so an older Max can paste it.", \
		           "Takes a small picture of the copied objects for the slot. Turn off in very heavy scenes to copy faster.", \
		           "Copies the selected objects to this slot. Then click Paste in this or another Max window.", \
		           "Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones).", \
		           "Size of the textures shown in the viewport. Use 2048/4096 to model over PDFs and images; 128 keeps the scene light.", \
		           "Shows / hides the map of the materials of the selected objects in the viewport.", \
		           "Shows / hides the maps of all scene materials in the viewport.", \
		           "Objects with the same name get the same color (the same name always gives the same color, in any scene).", \
		           "One color per layer.", \
		           "One color per material (objects without material are not changed).", \
		           "A random color for each object.", \
		           "Only changes the selected objects. Keep it on to avoid recoloring the whole scene by accident.", \
		           "Chair001, Chair_02 and Chair.3 count as the same name.", \
		           "Also recolors lines. Off by default to keep the CAD colors. A line with Sweep counts as geometry; Enable in Renderer alone does not. Don't be a noob - use Sweep, not Enable in Renderer. ;)", \
		           "Uses only 16 very distinct colors instead of the wide palette.", \
		           "Selects visible objects that have no material (cameras, lights and helpers are ignored).", \
		           "Ignores lines when looking for objects without material. A line with Sweep counts as geometry; Enable in Renderer alone does not. Don't be a noob - use Sweep, not Enable in Renderer. ;)", \
		           "Removes the material of the selected objects (useful for materials that come from Revit). Ctrl+Z undoes it.", \
		           "Only counts what can be cleaned and shows the numbers. Nothing is deleted.", \
		           "Layers with nothing inside (layer 0 and the current layer are never deleted).", \
		           "Groups whose objects were already deleted.", \
		           "Meshes with 0 faces and lines with 0 splines (common after importing DWG).", \
		           "Meshes, lines and basic primitives smaller than 1 mm. Particles, Forest, RailClone and other plugins are never touched.", \
		           "1st click analyzes and shows the numbers; 2nd click deletes what is checked. Objects come back with Ctrl+Z (deleted layers do not).", \
		           "Selects copies sitting in the same place as another object (same box within 1 mm and same number of faces). The original is left out. Check and delete them yourself.", \
		           "Fewer / more modifier slots.", \
		           "Empties all slots.", \
		           "Copy copies all modifiers of the object instead of only one.", \
		           "Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack.", \
		           "Type here to rename the modifier (it changes in every instance).", \
		           "Pastes as an INSTANCE on the selected objects: change one, all change.", \
		           "Pastes an independent copy (not linked to the others).", \
		           "Where Enable, Disable and Delete act: on all objects of the scene or only on the selected ones.", \
		           "Modifiers used in the scene and how many objects use each one.", \
		           "Reads the scene again to update the list.", \
		           "Turns the chosen modifier on / off.", \
		           "Turns the modifier off only in the viewport; it still works in the render (great for heavy TurboSmooth).", \
		           "Deletes every occurrence of the chosen modifier. Ctrl+Z undoes it.", \
		           "Selects, in the whole scene, every object that uses the chosen modifier.", \
		           "Selects all visible, unfrozen objects.", \
		           "Inverts the selection (visible objects only).", \
		           "Inverts the selection including hidden and frozen objects. Then use Unhide selected to find lost objects.", \
		           "Deselects everything.", \
		           "Hides the selected objects.", \
		           "Hides everything that is not selected.", \
		           "Unhides the selected objects and also their layers (that's why right-click Unhide sometimes doesn't work).", \
		           "Unhides all objects and their layers.", \
		           "Pivot at the center of the base of each selected object.", \
		           "Pivot at the center of each selected object.", \
		           "Copies every file the scene uses into a 'maps' folder next to the saved .max.", \
		           "Choose a folder: copies every file the scene uses into folder\\maps, ready to zip and send.", \
		           "Also saves a copy of the .max in the chosen folder, already pointing to the copied files. Your open scene stays the same.", "Shows the copies made in other Max windows.", "Updates the list. Use it after importing or deleting grids."),
		ttPt = #("Escolha um ou mais arquivos (DWG, DXF, SKP, RVT, FBX, MAX, OBJ, 3DS, STL). A janela de importação do 3ds Max abre no primeiro; os outros usam as mesmas opções.", \
		           "Importa todos os arquivos compatíveis de uma pasta, um depois do outro.", \
		           "Copie o desenho no seu CAD (Ctrl+C no AutoCAD, ZWCAD, DraftSight...) e clique aqui para colar no Max, já limpo. Funciona também com um DWG/DXF copiado no Windows Explorer.", \
		           "Limpa o que acabou de entrar: desfaz os blocos do CAD (mantendo as instâncias), mantém a cor original de cada linha (branco vira cinza claro, preto vira cinza escuro) e coloca tudo num layer novo 000_Project01, 02...", \
		           "Mantém os layers do CAD (paredes, cotas, mobiliário...) como sublayers dentro do 000_ProjectNN, para você continuar escondendo um por um.", \
		           "Só para SketchUp: apaga as linhas de aresta que vêm junto com o modelo, para você não ter que apagar na mão.", \
		           "Coloca cada arquivo importado num grupo próprio, com o nome do arquivo.", \
		           "Aplica a mesma limpeza nos objetos selecionados (para CAD que você já importou de outro jeito).", \
		           "Escolha uma pasta: cada textura, proxy, IES ou HDRI faltando na cena é procurado nela e em todas as subpastas, e relinkado sozinho. Esc cancela.", \
		           "Seleciona na cena a grid marcada na lista.", \
		           "Passa a trabalhar na grid marcada na lista (Homegrid volta para a grid padrão).", \
		           "Cria uma grid no pivô do objeto selecionado, girada em Z igual a ele, e já ativa. Ótimo para prédio torto: faça uma box pela parede e clique aqui.", \
		           "Menos / mais slots de cópia.", \
		           "Abre a pasta onde as cópias ficam salvas (pasta temp do Windows, a mesma para todas as janelas e versões do Max).", \
		           "Marca todos os slots como vazios. Nenhum arquivo é apagado; a próxima cópia sobrescreve.", \
		           "Salva a cópia na versão mais antiga que este Max consegue gravar (3 versões para trás), para um Max mais antigo conseguir colar.", \
		           "Tira uma foto pequena dos objetos copiados para o slot. Desligue em cenas muito pesadas para copiar mais rápido.", \
		           "Copia os objetos selecionados para este slot. Depois clique em Paste nesta ou em outra janela do Max.", \
		           "Cola os objetos deste slot na cena atual (nome repetido ganha número; material com o mesmo nome usa o da cena).", \
		           "Tamanho das texturas mostradas na viewport. Use 2048/4096 para modelar em cima de PDF e imagem; 128 deixa a cena leve.", \
		           "Mostra / esconde na viewport o mapa dos materiais dos objetos selecionados.", \
		           "Mostra / esconde na viewport os mapas de todos os materiais da cena.", \
		           "Objetos com o mesmo nome ganham a mesma cor (o mesmo nome dá sempre a mesma cor, em qualquer cena).", \
		           "Uma cor por layer.", \
		           "Uma cor por material (objetos sem material não mudam).", \
		           "Uma cor aleatória para cada objeto.", \
		           "Só muda os objetos selecionados. Deixe ligado para não pintar a cena inteira sem querer.", \
		           "Cadeira001, Cadeira_02 e Cadeira.3 contam como o mesmo nome.", \
		           "Também pinta as linhas. Desligado por padrão para manter as cores do CAD. Linha com Sweep conta como geometria; só com Enable in Renderer, não. Não seja amador - use Sweep, não Enable in Renderer. ;)", \
		           "Usa só 16 cores bem diferentes entre si, em vez da paleta ampla.", \
		           "Seleciona os objetos visíveis que estão sem material (câmeras, luzes e helpers são ignorados).", \
		           "Ignora as linhas ao procurar objetos sem material. Linha com Sweep conta como geometria; só com Enable in Renderer, não. Não seja amador - use Sweep, não Enable in Renderer. ;)", \
		           "Tira o material dos objetos selecionados (útil para material que vem do Revit). Ctrl+Z desfaz.", \
		           "Só conta o que pode ser limpo e mostra os números. Nada é apagado.", \
		           "Layers sem nada dentro (o layer 0 e o layer atual nunca são apagados).", \
		           "Grupos cujos objetos já foram apagados.", \
		           "Malhas com 0 faces e linhas com 0 splines (comum depois de importar DWG).", \
		           "Malhas, linhas e primitivas básicas menores que 1 mm. Partículas, Forest, RailClone e outros plugins nunca são tocados.", \
		           "1º clique analisa e mostra os números; 2º clique apaga o que está marcado. Objetos voltam com Ctrl+Z (layers apagados não).", \
		           "Seleciona cópias que estão no mesmo lugar de outro objeto (mesma caixa com tolerância de 1 mm e mesmo número de faces). O original fica de fora. Confira e apague você mesmo.", \
		           "Menos / mais slots de modificador.", \
		           "Esvazia todos os slots.", \
		           "O Copiar pega todos os modificadores do objeto, em vez de um só.", \
		           "Copia o modificador do topo do objeto selecionado. Com o painel Modify aberto, copia o modificador clicado na pilha.", \
		           "Digite aqui para renomear o modificador (muda em todas as instâncias).", \
		           "Cola como INSTÂNCIA nos objetos selecionados: mudou um, mudam todos.", \
		           "Cola uma cópia independente (sem ligação com os outros).", \
		           "Onde Ligar, Desligar e Apagar vão agir: em todos os objetos da cena ou só nos selecionados.", \
		           "Modifiers usados na cena e quantos objetos usam cada um.", \
		           "Lê a cena de novo para atualizar a lista.", \
		           "Liga / desliga o modifier escolhido.", \
		           "Desliga o modifier só na viewport; no render ele continua valendo (ótimo para TurboSmooth pesado).", \
		           "Apaga todas as ocorrências do modifier escolhido. Ctrl+Z desfaz.", \
		           "Seleciona, na cena inteira, todos os objetos que usam o modifier escolhido.", \
		           "Seleciona todos os objetos visíveis e não congelados.", \
		           "Inverte a seleção (só objetos visíveis).", \
		           "Inverte a seleção incluindo escondidos e congelados. Depois use Mostrar selecionados para achar objetos perdidos.", \
		           "Tira a seleção de tudo.", \
		           "Esconde os objetos selecionados.", \
		           "Esconde tudo o que não está selecionado.", \
		           "Mostra os objetos selecionados e também os layers deles (é por isso que o Unhide do botão direito às vezes não funciona).", \
		           "Mostra todos os objetos e os layers deles.", \
		           "Pivô no centro da base de cada objeto selecionado.", \
		           "Pivô no centro de cada objeto selecionado.", \
		           "Copia todos os arquivos que a cena usa para uma pasta 'maps' ao lado do .max salvo.", \
		           "Escolha uma pasta: copia todos os arquivos que a cena usa para pasta\\maps, pronta para zipar e enviar.", \
		           "Salva também uma cópia do .max na pasta escolhida, já apontando para os arquivos copiados. A sua cena aberta continua a mesma.", "Mostra as cópias feitas em outras janelas do Max.", "Atualiza a lista. Use depois de importar ou apagar grids."),
		ttEs = #("Elija uno o más archivos (DWG, DXF, SKP, RVT, FBX, MAX, OBJ, 3DS, STL). La ventana de importación de 3ds Max se abre en el primero; los demás usan las mismas opciones.", \
		           "Importa todos los archivos compatibles de una carpeta, uno tras otro.", \
		           "Copie el dibujo en su CAD (Ctrl+C en AutoCAD, ZWCAD, DraftSight...) y haga clic aquí para pegarlo en Max, ya limpio. También funciona con un DWG/DXF copiado en el Explorador de Windows.", \
		           "Limpia lo que acaba de entrar: deshace los bloques del CAD (manteniendo las instancias), mantiene el color original de cada línea (blanco pasa a gris claro, negro a gris oscuro) y pone todo en una capa nueva 000_Project01, 02...", \
		           "Mantiene las capas del CAD (muros, cotas, mobiliario...) como subcapas dentro de 000_ProjectNN, para seguir ocultándolas una por una.", \
		           "Solo para SketchUp: borra las líneas de arista que vienen con el modelo, para no tener que borrarlas a mano.", \
		           "Pone cada archivo importado en su propio grupo, con el nombre del archivo.", \
		           "Aplica la misma limpieza a los objetos seleccionados (para CAD que ya importó de otra forma).", \
		           "Elija una carpeta: cada textura, proxy, IES o HDRI que falte en la escena se busca en ella y en todas sus subcarpetas, y se revincula solo. Esc cancela.", \
		           "Selecciona en la escena la rejilla marcada en la lista.", \
		           "Empieza a trabajar en la rejilla marcada en la lista (Homegrid vuelve a la rejilla por defecto).", \
		           "Crea una rejilla en el pivote del objeto seleccionado, girada en Z como él, y la activa. Ideal para edificios girados: haga una caja a lo largo de un muro y haga clic aquí.", \
		           "Menos / más ranuras de copia.", \
		           "Abre la carpeta donde se guardan las copias (carpeta temp de Windows, la misma para todas las ventanas y versiones de Max).", \
		           "Marca todas las ranuras como vacías. No se borra ningún archivo; la próxima copia lo sobrescribe.", \
		           "Guarda la copia en la versión más antigua que este Max puede escribir (3 versiones atrás), para que un Max más antiguo pueda pegarla.", \
		           "Toma una pequeña imagen de los objetos copiados para la ranura. Desactívelo en escenas muy pesadas para copiar más rápido.", \
		           "Copia los objetos seleccionados a esta ranura. Luego haga clic en Paste en esta u otra ventana de Max.", \
		           "Pega los objetos de esta ranura en la escena actual (los nombres repetidos reciben un número; los materiales con el mismo nombre usan los de la escena).", \
		           "Tamaño de las texturas mostradas en el visor. Use 2048/4096 para modelar sobre PDF e imágenes; 128 mantiene la escena ligera.", \
		           "Muestra / oculta en el visor el mapa de los materiales de los objetos seleccionados.", \
		           "Muestra / oculta en el visor los mapas de todos los materiales de la escena.", \
		           "Los objetos con el mismo nombre reciben el mismo color (el mismo nombre da siempre el mismo color, en cualquier escena).", \
		           "Un color por capa.", \
		           "Un color por material (los objetos sin material no cambian).", \
		           "Un color aleatorio para cada objeto.", \
		           "Solo cambia los objetos seleccionados. Déjelo activado para no recolorear toda la escena por accidente.", \
		           "Silla001, Silla_02 y Silla.3 cuentan como el mismo nombre.", \
		           "También colorea las líneas. Desactivado por defecto para mantener los colores del CAD. Una línea con Sweep cuenta como geometría; solo con Enable in Renderer, no. No seas novato - usa Sweep, no Enable in Renderer. ;)", \
		           "Usa solo 16 colores muy distintos en lugar de la paleta amplia.", \
		           "Selecciona los objetos visibles sin material (se ignoran cámaras, luces y helpers).", \
		           "Ignora las líneas al buscar objetos sin material. Una línea con Sweep cuenta como geometría; solo con Enable in Renderer, no. No seas novato - usa Sweep, no Enable in Renderer. ;)", \
		           "Quita el material de los objetos seleccionados (útil para materiales que vienen de Revit). Ctrl+Z lo deshace.", \
		           "Solo cuenta lo que se puede limpiar y muestra los números. No se borra nada.", \
		           "Capas vacías (la capa 0 y la capa actual nunca se borran).", \
		           "Grupos cuyos objetos ya fueron borrados.", \
		           "Mallas con 0 caras y líneas con 0 splines (común después de importar DWG).", \
		           "Mallas, líneas y primitivas básicas menores de 1 mm. Partículas, Forest, RailClone y otros plugins nunca se tocan.", \
		           "1er clic analiza y muestra los números; 2º clic borra lo marcado. Los objetos vuelven con Ctrl+Z (las capas borradas no).", \
		           "Selecciona copias que están en el mismo lugar que otro objeto (misma caja con tolerancia de 1 mm y mismo número de caras). El original queda fuera. Revíselas y bórrelas usted mismo.", \
		           "Menos / más ranuras de modificador.", \
		           "Vacía todas las ranuras.", \
		           "Copiar toma todos los modificadores del objeto en lugar de uno solo.", \
		           "Copia el modificador superior del objeto seleccionado. Con el panel Modify abierto, copia el modificador pulsado en la pila.", \
		           "Escriba aquí para renombrar el modificador (cambia en todas las instancias).", \
		           "Pega como INSTANCIA en los objetos seleccionados: cambia uno, cambian todos.", \
		           "Pega una copia independiente (sin vínculo con las demás).", \
		           "Dónde actúan Activar, Desactivar y Borrar: en todos los objetos de la escena o solo en los seleccionados.", \
		           "Modificadores usados en la escena y cuántos objetos usan cada uno.", \
		           "Vuelve a leer la escena para actualizar la lista.", \
		           "Activa / desactiva el modificador elegido.", \
		           "Desactiva el modificador solo en el visor; en el render sigue funcionando (ideal para TurboSmooth pesado).", \
		           "Borra todas las apariciones del modificador elegido. Ctrl+Z lo deshace.", \
		           "Selecciona, en toda la escena, todos los objetos que usan el modificador elegido.", \
		           "Selecciona todos los objetos visibles y no congelados.", \
		           "Invierte la selección (solo objetos visibles).", \
		           "Invierte la selección incluyendo ocultos y congelados. Luego use Mostrar seleccionados para encontrar objetos perdidos.", \
		           "Deselecciona todo.", \
		           "Oculta los objetos seleccionados.", \
		           "Oculta todo lo que no está seleccionado.", \
		           "Muestra los objetos seleccionados y también sus capas (por eso el Unhide del clic derecho a veces no funciona).", \
		           "Muestra todos los objetos y sus capas.", \
		           "Pivote en el centro de la base de cada objeto seleccionado.", \
		           "Pivote en el centro de cada objeto seleccionado.", \
		           "Copia todos los archivos que usa la escena a una carpeta 'maps' junto al .max guardado.", \
		           "Elija una carpeta: copia todos los archivos que usa la escena a carpeta\\maps, lista para comprimir y enviar.", \
		           "Guarda también una copia del .max en la carpeta elegida, apuntando a los archivos copiados. Su escena abierta sigue igual.", "Muestra las copias hechas en otras ventanas de Max.", "Actualiza la lista. Úsalo después de importar o borrar grids."),
		ttIt = #("Scegli uno o più file (DWG, DXF, SKP, RVT, FBX, MAX, OBJ, 3DS, STL). La finestra di importazione di 3ds Max si apre per il primo file; gli altri usano le stesse opzioni.", \
		       "Importa tutti i file compatibili di una cartella, uno dopo l'altro.", \
		       "Copia il disegno nel tuo CAD (Ctrl+C in AutoCAD, ZWCAD, DraftSight...) e clicca qui per incollarlo in Max, già pulito. Funziona anche con un DWG/DXF copiato in Esplora risorse.", \
		       "Pulisce ciò che è appena entrato: esplode i blocchi del CAD (mantenendo le istanze), mantiene il colore originale di ogni linea (il bianco diventa grigio chiaro, il nero grigio scuro) e mette tutto in un nuovo layer 000_Project01, 02...", \
		       "Mantiene i layer del CAD (muri, quote, arredi...) come sottolayer dentro 000_ProjectNN, così puoi ancora nasconderli uno per uno.", \
		       "Solo per SketchUp: elimina le linee degli spigoli che arrivano con il modello, così non devi cancellarle a mano.", \
		       "Mette ogni file importato in un gruppo proprio, con il nome del file.", \
		       "Applica la stessa pulizia agli oggetti selezionati (per CAD già importati in un altro modo).", \
		       "Scegli una cartella: ogni texture, proxy, IES o HDRI mancante viene cercato lì e in tutte le sottocartelle, e ricollegato da solo. Esc annulla.", \
		       "Seleziona nella scena la griglia segnata nella lista.", \
		       "Inizia a lavorare sulla griglia segnata nella lista (Homegrid torna alla griglia predefinita).", \
		       "Crea una griglia sul pivot dell'oggetto selezionato, ruotata in Z come lui, e la attiva. Ottimo per edifici ruotati: fai un box lungo un muro e clicca qui.", \
		       "Meno / più slot di copia.", \
		       "Apre la cartella dove vengono salvate le copie (cartella temp di Windows, la stessa per tutte le finestre e versioni di Max).", \
		       "Segna tutti gli slot come vuoti. Nessun file viene eliminato; la copia successiva lo sovrascrive.", \
		       "Salva la copia nella versione più vecchia che questo Max può scrivere (3 versioni indietro), così un Max più vecchio può incollarla.", \
		       "Scatta una piccola immagine degli oggetti copiati per lo slot. Disattivalo in scene molto pesanti per copiare più velocemente.", \
		       "Copia gli oggetti selezionati in questo slot. Poi clicca Incolla in questa o in un'altra finestra di Max.", \
		       "Incolla gli oggetti di questo slot nella scena corrente (i nomi ripetuti ricevono un numero; i materiali con lo stesso nome usano quelli della scena).", \
		       "Dimensione delle texture mostrate nel viewport. Usa 2048/4096 per modellare su PDF e immagini; 128 mantiene la scena leggera.", \
		       "Mostra / nasconde nel viewport la mappa dei materiali degli oggetti selezionati.", \
		       "Mostra / nasconde nel viewport le mappe di tutti i materiali della scena.", \
		       "Gli oggetti con lo stesso nome ricevono lo stesso colore (lo stesso nome dà sempre lo stesso colore, in qualsiasi scena).", \
		       "Un colore per layer.", \
		       "Un colore per materiale (gli oggetti senza materiale non cambiano).", \
		       "Un colore casuale per ogni oggetto.", \
		       "Cambia solo gli oggetti selezionati. Lascialo attivo per non ricolorare tutta la scena per sbaglio.", \
		       "Sedia001, Sedia_02 e Sedia.3 contano come lo stesso nome.", \
		       "Colora anche le linee. Disattivato di default per mantenere i colori del CAD. Una linea con Sweep conta come geometria; solo con Enable in Renderer, no. Non fare il principiante - usa Sweep, non Enable in Renderer. ;)", \
		       "Usa solo 16 colori molto diversi invece della palette ampia.", \
		       "Seleziona gli oggetti visibili senza materiale (camere, luci e helper vengono ignorati).", \
		       "Ignora le linee quando cerca oggetti senza materiale. Una linea con Sweep conta come geometria; solo con Enable in Renderer, no. Non fare il principiante - usa Sweep, non Enable in Renderer. ;)", \
		       "Rimuove il materiale degli oggetti selezionati (utile per i materiali che arrivano da Revit). Ctrl+Z lo annulla.", \
		       "Conta solo ciò che si può pulire e mostra i numeri. Non viene eliminato nulla.", \
		       "Layer senza nulla dentro (il layer 0 e il layer corrente non vengono mai eliminati).", \
		       "Gruppi i cui oggetti sono già stati eliminati.", \
		       "Mesh con 0 facce e linee con 0 spline (comune dopo l'importazione di DWG).", \
		       "Mesh, linee e primitive di base più piccole di 1 mm. Particelle, Forest, RailClone e altri plugin non vengono mai toccati.", \
		       "Il 1° clic analizza e mostra i numeri; il 2° clic elimina ciò che è selezionato. Gli oggetti tornano con Ctrl+Z (i layer eliminati no).", \
		       "Seleziona le copie che si trovano nello stesso punto di un altro oggetto (stesso box con tolleranza di 1 mm e stesso numero di facce). L'originale resta fuori. Controlla ed eliminale tu.", \
		       "Meno / più slot di modificatori.", \
		       "Svuota tutti gli slot.", \
		       "Copia prende tutti i modificatori dell'oggetto invece di uno solo.", \
		       "Copia il modificatore in cima all'oggetto selezionato. Con il pannello Modify aperto, copia il modificatore cliccato nello stack.", \
		       "Scrivi qui per rinominare il modificatore (cambia in tutte le istanze).", \
		       "Incolla come ISTANZA sugli oggetti selezionati: cambi uno, cambiano tutti.", \
		       "Incolla una copia indipendente (non collegata alle altre).", \
		       "Dove agiscono Attiva, Disattiva ed Elimina: su tutti gli oggetti della scena o solo sui selezionati.", \
		       "Modificatori usati nella scena e quanti oggetti usano ciascuno.", \
		       "Rilegge la scena per aggiornare la lista.", \
		       "Attiva / disattiva il modificatore scelto.", \
		       "Disattiva il modificatore solo nel viewport; nel render continua a funzionare (ottimo per TurboSmooth pesanti).", \
		       "Elimina ogni occorrenza del modificatore scelto. Ctrl+Z lo annulla.", \
		       "Seleziona, in tutta la scena, ogni oggetto che usa il modificatore scelto.", \
		       "Seleziona tutti gli oggetti visibili e non congelati.", \
		       "Inverte la selezione (solo oggetti visibili).", \
		       "Inverte la selezione includendo oggetti nascosti e congelati. Poi usa Mostra selezionati per trovare oggetti persi.", \
		       "Deseleziona tutto.", \
		       "Nasconde gli oggetti selezionati.", \
		       "Nasconde tutto ciò che non è selezionato.", \
		       "Mostra gli oggetti selezionati e anche i loro layer (ecco perché l'Unhide del clic destro a volte non funziona).", \
		       "Mostra tutti gli oggetti e i loro layer.", \
		       "Pivot al centro della base di ogni oggetto selezionato.", \
		       "Pivot al centro di ogni oggetto selezionato.", \
		       "Copia tutti i file usati dalla scena in una cartella 'maps' accanto al .max salvato.", \
		       "Scegli una cartella: copia tutti i file usati dalla scena in cartella\\maps, pronta da comprimere e inviare.", \
		       "Salva anche una copia del .max nella cartella scelta, che punta già ai file copiati. La scena aperta resta uguale.", "Mostra le copie fatte in altre finestre di Max.", "Aggiorna l'elenco. Usalo dopo aver importato o eliminato griglie."),
		ttRu = #("Выберите один или несколько файлов (DWG, DXF, SKP, RVT, FBX, MAX, OBJ, 3DS, STL). Окно импорта 3ds Max открывается для первого файла; остальные используют те же настройки.", \
		       "Импортирует все поддерживаемые файлы из папки, один за другим.", \
		       "Скопируйте чертеж в CAD (Ctrl+C в AutoCAD, ZWCAD, DraftSight...) и нажмите здесь, чтобы вставить его в Max уже очищенным. Работает и с DWG/DXF, скопированным в Проводнике Windows.", \
		       "Очищает только что импортированное: разбивает блоки CAD (инстансы сохраняются), сохраняет исходный цвет каждой линии (белый становится светло-серым, черный — темно-серым) и кладет все в новый слой 000_Project01, 02...", \
		       "Сохраняет слои CAD (стены, размеры, мебель...) как подслои внутри 000_ProjectNN, чтобы их можно было скрывать по одному.", \
		       "Только для SketchUp: удаляет линии ребер, которые приходят с моделью, чтобы не удалять их вручную.", \
		       "Помещает каждый импортированный файл в отдельную группу с именем файла.", \
		       "Применяет ту же очистку к выделенным объектам (для CAD, импортированного другим способом).", \
		       "Выберите папку: каждая отсутствующая текстура, прокси, IES или HDRI ищется в ней и во всех подпапках и перелинковывается автоматически. Esc — отмена.", \
		       "Выделяет в сцене сетку, отмеченную в списке.", \
		       "Начинает работу на сетке, отмеченной в списке (Homegrid возвращает стандартную сетку).", \
		       "Создает сетку в опорной точке выделенного объекта, повернутую по Z как он, и делает ее активной. Отлично для повернутых зданий: сделайте бокс вдоль стены и нажмите здесь.", \
		       "Меньше / больше слотов копирования.", \
		       "Открывает папку, где хранятся копии (временная папка Windows, общая для всех окон и версий Max).", \
		       "Помечает все слоты как пустые. Файлы не удаляются; следующая копия их перезапишет.", \
		       "Сохраняет копию в самой старой версии, которую может записать этот Max (на 3 версии назад), чтобы более старый Max мог ее вставить.", \
		       "Делает маленькую картинку скопированных объектов для слота. Отключите в очень тяжелых сценах, чтобы копировать быстрее.", \
		       "Копирует выделенные объекты в этот слот. Затем нажмите Вставить в этом или другом окне Max.", \
		       "Вставляет объекты этого слота в текущую сцену (повторяющиеся имена получают номер; материалы с тем же именем берутся из сцены).", \
		       "Размер текстур во вьюпорте. Используйте 2048/4096 для моделирования по PDF и изображениям; 128 сохраняет сцену легкой.", \
		       "Показывает / скрывает во вьюпорте карту материалов выделенных объектов.", \
		       "Показывает / скрывает во вьюпорте карты всех материалов сцены.", \
		       "Объекты с одинаковым именем получают одинаковый цвет (одно и то же имя всегда дает один цвет, в любой сцене).", \
		       "Один цвет на слой.", \
		       "Один цвет на материал (объекты без материала не меняются).", \
		       "Случайный цвет для каждого объекта.", \
		       "Меняет только выделенные объекты. Оставьте включенным, чтобы случайно не перекрасить всю сцену.", \
		       "Стул001, Стул_02 и Стул.3 считаются одним именем.", \
		       "Также красит линии. По умолчанию выключено, чтобы сохранить цвета CAD. Линия со Sweep считается геометрией; только с Enable in Renderer — нет. Не будь новичком - используй Sweep, а не Enable in Renderer. ;)", \
		       "Использует только 16 сильно различающихся цветов вместо широкой палитры.", \
		       "Выделяет видимые объекты без материала (камеры, источники света и хелперы игнорируются).", \
		       "Игнорирует линии при поиске объектов без материала. Линия со Sweep считается геометрией; только с Enable in Renderer — нет. Не будь новичком - используй Sweep, а не Enable in Renderer. ;)", \
		       "Убирает материал с выделенных объектов (удобно для материалов, пришедших из Revit). Ctrl+Z отменяет.", \
		       "Только считает, что можно очистить, и показывает цифры. Ничего не удаляется.", \
		       "Слои без содержимого (слой 0 и текущий слой никогда не удаляются).", \
		       "Группы, объекты которых уже удалены.", \
		       "Меши с 0 граней и линии с 0 сплайнов (часто после импорта DWG).", \
		       "Меши, линии и базовые примитивы меньше 1 мм. Частицы, Forest, RailClone и другие плагины никогда не затрагиваются.", \
		       "1-й щелчок анализирует и показывает цифры; 2-й удаляет отмеченное. Объекты возвращаются по Ctrl+Z (удаленные слои — нет).", \
		       "Выделяет копии, стоящие на том же месте, что и другой объект (тот же габарит с допуском 1 мм и то же число граней). Оригинал не выделяется. Проверьте и удалите сами.", \
		       "Меньше / больше слотов модификаторов.", \
		       "Очищает все слоты.", \
		       "Копировать берет все модификаторы объекта вместо одного.", \
		       "Копирует верхний модификатор выделенного объекта. При открытой панели Modify копирует модификатор, выбранный в стеке.", \
		       "Введите здесь, чтобы переименовать модификатор (меняется во всех инстансах).", \
		       "Вставляет как ИНСТАНС на выделенные объекты: изменили один — меняются все.", \
		       "Вставляет независимую копию (без связи с остальными).", \
		       "Где действуют Включить, Выключить и Удалить: на всех объектах сцены или только на выделенных.", \
		       "Модификаторы, используемые в сцене, и сколько объектов использует каждый.", \
		       "Перечитывает сцену, чтобы обновить список.", \
		       "Включает / выключает выбранный модификатор.", \
		       "Выключает модификатор только во вьюпорте; в рендере он продолжает работать (отлично для тяжелого TurboSmooth).", \
		       "Удаляет все вхождения выбранного модификатора. Ctrl+Z отменяет.", \
		       "Выделяет во всей сцене все объекты, использующие выбранный модификатор.", \
		       "Выделяет все видимые незамороженные объекты.", \
		       "Инвертирует выделение (только видимые объекты).", \
		       "Инвертирует выделение, включая скрытые и замороженные объекты. Затем используйте Показать выделенные, чтобы найти потерянные объекты.", \
		       "Снимает выделение со всего.", \
		       "Скрывает выделенные объекты.", \
		       "Скрывает все, что не выделено.", \
		       "Показывает выделенные объекты и их слои (вот почему Unhide по правому клику иногда не работает).", \
		       "Показывает все объекты и их слои.", \
		       "Опорная точка в центре основания каждого выделенного объекта.", \
		       "Опорная точка в центре каждого выделенного объекта.", \
		       "Копирует все файлы сцены в папку 'maps' рядом с сохраненным .max.", \
		       "Выберите папку: копирует все файлы сцены в папка\\maps, готовую для архивации и отправки.", \
		       "Также сохраняет копию .max в выбранной папке, уже указывающую на скопированные файлы. Открытая сцена остается прежней.", "Показывает копии, сделанные в других окнах Max.", "Обновляет список. Используйте после импорта или удаления сеток."),

		-- tooltips em uma linha so: dentro do painel o Max mostra apenas a primeira linha quando ha quebra
		-- (testado no 2025 e 2027). Limite do Max: ~255 caracteres; todos os textos ficam abaixo disso.
		fn wrap t = t,

		fn tt k =
		(
			local i = findItem ttKeys k
			local r = ""
			if i != 0 do
			(
				r = case lang of
				(
					"BR": ttPt[i]
					"ES": ttEs[i]
					"IT": ttIt[i]
					"RU": ttRu[i]
					default: ttEn[i]
				)
			)
			wrap r
		),

		fn ttx k =
		(
			local r = tx k
			wrap r
		),

		fn fitFloater =
		(
			try
			(
				local altTot = 40
				for r in #(PcnTools_Lang, PcnTools_Imp, PcnTools_Grid, PcnTools_Cp, PcnTools_Rl, PcnTools_Tx, PcnTools_Wire, PcnTools_ModSel, PcnTools_Mat, PcnTools_Cl, PcnTools_Col, PcnTools_Mods, PcnTools_Sel, PcnTools_Pv, PcnTools_About) do altTot += r.height + 26
				local sc = 1.0
				try (sc = GetUIScaleFactor()) catch()
				if sc == undefined or sc < 1.0 do sc = 1.0
				-- no maximo 900 de altura (num monitor Full HD fica no tamanho certo; o resto rola)
				local alto = 900
				try (alto = amin #(900, amax #(400, sysInfo.desktopSize.y - 120))) catch()
				PcnTools_Flt.size = [(302 * sc) as integer, (amin alto (altTot * sc)) as integer]
			) catch()
		),

		fn maxOwner =
		(
			local w = dotNetObject "System.Windows.Forms.NativeWindow"
			w.AssignHandle (dotNetObject "System.IntPtr" (windows.getMAXHWND()))
			w
		),

		fn pickFiles =
		(
			local files = #()
			local dlg = dotNetObject "System.Windows.Forms.OpenFileDialog"
			dlg.Multiselect = true
			dlg.Title = tx "pick"
			dlg.Filter = "MAX / DWG / DXF / SKP / RVT / FBX / OBJ / 3DS / STL|*.max;*.dwg;*.dxf;*.skp;*.rvt;*.fbx;*.obj;*.3ds;*.stl|3ds Max (*.max)|*.max|DWG / DXF|*.dwg;*.dxf|SketchUp (*.skp)|*.skp|Revit (*.rvt)|*.rvt|FBX (*.fbx)|*.fbx|OBJ / 3DS / STL|*.obj;*.3ds;*.stl|*.*|*.*"
			local d = iniGet "lastDir"
			if d != "" and doesFileExist d do dlg.InitialDirectory = d
			local w = maxOwner()
			local res = dlg.ShowDialog w
			w.ReleaseHandle()
			if res == (dotNetClass "System.Windows.Forms.DialogResult").OK do
			(
				files = for f in dlg.FileNames collect f
				if files.count > 0 do iniSet "lastDir" (getFilenamePath files[1])
			)
			files
		),

		fn pickFolderFiles =
		(
			local files = #()
			local d0 = iniGet "lastDir"
			local d = if d0 != "" and doesFileExist d0 then (getSavePath caption:(tx "pickFolder") initialDir:d0) else (getSavePath caption:(tx "pickFolder"))
			if d != undefined do
			(
				iniSet "lastDir" d
				for ex1 in exts do join files (getFiles (d + "\\*" + ex1))
				sort files
				if files.count == 0 do messageBox (tx "noFiles") title:"Pcn Tools"
			)
			files
		)
	)

	PcnTools = PcnToolsS()
	PcnTools.loadLang()

	-- funcoes globais: as janelas (rollouts) usam estas funcoes depois que o arquivo termina de carregar
	global PcnTools_uiScale, PcnTools_bmpScale, PcnTools_uiBg
	-- escala da tela (125%, 150%...)
	fn PcnTools_uiScale =
	(
		local sc = 1.0
		try (sc = GetUIScaleFactor()) catch()
		if sc == undefined or sc < 1.0 do sc = 1.0
		sc
	)
	-- no Max 2025 em diante o imgTag aumenta a imagem pela escala da tela e corta o que sobra;
	-- por isso as imagens sao feitas menores na mesma proporcao (no Max antigo ficam no tamanho normal)
	fn PcnTools_bmpScale =
	(
		local f = 1.0
		if (maxVersion())[1] >= 27000 do f = 1.0 / (PcnTools_uiScale())
		f
	)

	-- ---------- icones dos botoes (PNG embutido em base64; nenhum arquivo extra) ----------
	global PcnTools_IconB64 = ""
	PcnTools_IconB64 += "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"
	PcnTools_IconB64 += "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"
	PcnTools_IconB64 += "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"
	PcnTools_IconB64 += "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"
	PcnTools_IconB64 += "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"
	PcnTools_IconB64 += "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"
	PcnTools_IconB64 += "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"
	PcnTools_IconB64 += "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"
	PcnTools_IconB64 += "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"
	PcnTools_IconB64 += "PjT8U/s/OAA6O30ZgfDIZ9Om5ha3dHbOkjpdX1SQcx4zK1811617orcqTyczk3WJ5IwUBH1BQxr68fce7HrvJxb+B6iAeDyAqeNCItqnsbXzssHO0BVrhzfsZaoy00YWTs5MwWd3vRtee/s7qpZguw0/oCj0T+1/Z1OYmRITreGBodEkzWI51DSNaQAlSiBLN0IzNtDmgvXVnyoNL38jAgN+fP3YWnHQ1aWwJ9uss9X9Hvmqem3gJzb+B7iCsYs05ivX31LNujz9tWXPhAeb+rTj7ys3CkpmKL6OwTrd1rnv6nmr9Z/Y+B8wAMbhAWTV5s2WjJ4e+SK9f6AjK/nj8KBfDDT3ImduPgCCf2D04vsOuWnNTyz8D7ABYniA0tJSozKS307lc+aEa2tr5f0lN3824h34hZpg+Shrvykd4ZHQRn/f6JL7DrlpzU9Lwf8ftPg8gMs++lPqv1P+/af2v6/9fyoeACL4j/NmAAAAAElFTkSuQmCC"
	global PcnTools_IconNames = #("allVisible", "analyze", "broom", "byLayer", "byMat", "byName", "clear", "collectMaps", "collectOther", "delMat", "disable", "duplicates", "enable", "folderImport", "gridFromObj", "hideAll", "hideSel", "hideSelected", "hideUnselected", "import", "invert", "invertHidden", "noMat", "offViewport", "openFolder", "paste", "pivotBase", "pivotCenter", "random", "refresh", "relink", "selAll", "selGrid", "selNone", "selectObjs", "showAll", "showSel", "trash", "unhideAll", "unhideSel", "useGrid")
	global PcnTools_IconCache = #()
	global PcnTools_IconAtlas = undefined
	global PcnTools_icon
	-- cor de fundo REAL do painel: le os pixels da margem esquerda da janela na tela (a cor que o Max informa
	-- nem sempre e a mesma que ele pinta). Fica a cor que mais aparece; se falhar, usa a cor do tema.
	global PcnTools_PanelBg = undefined
	global PcnTools_sampleBg
	fn PcnTools_sampleBg flt =
	(
		local res = undefined
		try
		(
			local p = flt.pos
			local w = 6
			local h = 240
			local bm = dotNetObject "System.Drawing.Bitmap" w h
			local g = (dotNetClass "System.Drawing.Graphics").FromImage bm
			g.CopyFromScreen ((p.x + 3) as integer) ((p.y + 60) as integer) 0 0 (dotNetObject "System.Drawing.Size" w h)
			g.Dispose()
			local cores = #()
			local conta = #()
			for y = 0 to h - 1 by 3 do for x = 0 to w - 1 do
			(
				local c = bm.GetPixel x y
				-- so cinzas (fundo de painel), nada colorido
				if (abs (c.R - c.G)) < 8 and (abs (c.G - c.B)) < 8 do
				(
					local k = c.R * 65536 + c.G * 256 + c.B
					local i = findItem cores k
					if i == 0 then (append cores k; append conta 1) else conta[i] += 1
				)
			)
			bm.Dispose()
			if cores.count > 0 do
			(
				local mx = amax conta
				local k = cores[findItem conta mx]
				res = color (k / 65536) (mod (k / 256) 256) (mod k 256)
			)
		) catch ()
		res
	)

	-- devolve o icone pronto (bitmap do Max, no tamanho certo para a escala da tela e com o fundo do painel)
	fn PcnTools_icon nm =
	(
		local i = findItem PcnTools_IconNames nm
		if i == 0 then undefined
		else
		(
			if PcnTools_IconCache.count < i or PcnTools_IconCache[i] == undefined do
			(
				local f = PcnTools_bmpScale()
				local sz = ((20 * f) + 0.5) as integer
				-- fundo = cor do painel (ja compensando o escurecimento do imgTag no Max 2025+)
				local bg = PcnTools_gainCor (PcnTools_uiBg())
				local d = (getDir #temp) + "\\Pcn_Tools\\"
				makeDir d all:true
				local arq = d + "ice_" + nm + "_" + (sz as string) + "_" + ((bg.r as integer) as string) + "_" + ((bg.g as integer) as string) + "_" + ((bg.b as integer) as string) + ".png"
				if not (doesFileExist arq) do
				(
					if PcnTools_IconAtlas == undefined do
					(
						local bytes = (dotNetClass "System.Convert").FromBase64String PcnTools_IconB64
						if classOf bytes == Array do bytes = dotNet.ValueToDotNetObject bytes (dotNetClass "System.Byte[]")
						local ms = dotNetObject "System.IO.MemoryStream" bytes
						PcnTools_IconAtlas = dotNetObject "System.Drawing.Bitmap" ms
					)
					-- desenho de "botaozinho": fundo do painel, botao arredondado com degrade e borda, icone no meio
					local dst = dotNetObject "System.Drawing.Bitmap" sz sz
					local g = (dotNetClass "System.Drawing.Graphics").FromImage dst
					local corC = dotNetClass "System.Drawing.Color"
					fn netC c = (dotNetClass "System.Drawing.Color").FromArgb 255 (c.r as integer) (c.g as integer) (c.b as integer)
					g.Clear (netC bg)
					g.SmoothingMode = (dotNetClass "System.Drawing.Drawing2D.SmoothingMode").AntiAlias
					local r = 3.0 * (sz / 20.0)
					local w = (sz - 1) as float
					local gp = dotNetObject "System.Drawing.Drawing2D.GraphicsPath"
					gp.AddArc 0.5 0.5 (r * 2) (r * 2) 180 90
					gp.AddArc (w - r * 2 - 0.5) 0.5 (r * 2) (r * 2) 270 90
					gp.AddArc (w - r * 2 - 0.5) (w - r * 2 - 0.5) (r * 2) (r * 2) 0 90
					gp.AddArc 0.5 (w - r * 2 - 0.5) (r * 2) (r * 2) 90 90
					gp.CloseFigure()
					-- minimalista: so um botao liso arredondado, da mesma cor dos botoes do Max (sem borda nem brilho)
					local cFace = PcnTools_gainCor (color 100 100 100)
					local br = dotNetObject "System.Drawing.SolidBrush" (netC cFace)
					g.FillPath br gp
					br.Dispose()
					gp.Dispose()
					-- icone: em 100% vai pixel por pixel (16 px desenhados ja no tamanho final = nitido);
					-- em outras escalas e redimensionado
					local m = (2.0 * sz / 20.0 + 0.5) as integer
					local isz = sz - m * 2
					if isz == 16 then
					(
						g.InterpolationMode = (dotNetClass "System.Drawing.Drawing2D.InterpolationMode").NearestNeighbor
						g.PixelOffsetMode = (dotNetClass "System.Drawing.Drawing2D.PixelOffsetMode").Half
					)
					else
					(
						g.InterpolationMode = (dotNetClass "System.Drawing.Drawing2D.InterpolationMode").HighQualityBicubic
						g.PixelOffsetMode = (dotNetClass "System.Drawing.Drawing2D.PixelOffsetMode").HighQuality
					)
					local col = mod (i - 1) 8
					local lin = (i - 1) / 8
					local un = (dotNetClass "System.Drawing.GraphicsUnit").Pixel
					local ia = PcnTools_gainAttr()
					local rc = dotNetObject "System.Drawing.Rectangle" m m isz isz
					if ia == undefined then
						g.DrawImage PcnTools_IconAtlas rc ((col * 16) as integer) ((lin * 16) as integer) 16 16 un
					else
						g.DrawImage PcnTools_IconAtlas rc ((col * 16) as integer) ((lin * 16) as integer) 16 16 un ia
					g.Dispose()
					local fmt = (dotNetClass "System.Drawing.Imaging.ImageFormat").Png
					dst.Save arq fmt
					dst.Dispose()
				)
				local b0 = openBitmap arq
				local b = copy b0
				close b0
				while PcnTools_IconCache.count < i do append PcnTools_IconCache undefined
				PcnTools_IconCache[i] = b
			)
			PcnTools_IconCache[i]
		)
	)

	-- ---------- bandeiras (desenhadas pelo proprio script, sem arquivos extras) ----------
	global PcnTools_FlagUS, PcnTools_FlagBR, PcnTools_FlagES, PcnTools_FlagIT, PcnTools_FlagRU
	fn PcnTools_flagPx kind x y w h =
	(
		local c
		if x == 0 or y == 0 or x == w - 1 or y == h - 1 then c = color 60 60 60
		else case kind of
		(
			"US":
			(
				if x < (w * 0.42) and y < (h * 7 / 13) then
					c = (if (mod x 4) == 2 and (mod y 3) == 1 then (color 255 255 255) else (color 40 50 120))
				else
					c = (if (mod ((y * 13) / h) 2) == 0 then (color 190 30 45) else (color 255 255 255))
			)
			"BR":
			(
				local cx = (w - 1) / 2.0
				local cy = (h - 1) / 2.0
				local dx = x - cx
				local dy = y - cy
				if (dx * dx + dy * dy) <= ((h * 0.24) * (h * 0.24)) then c = color 20 50 140
				else if ((abs dx) / (w * 0.43) + (abs dy) / (h * 0.40)) <= 1.0 then c = color 255 215 0
				else c = color 0 150 60
			)
			"IT":
				c = (if x < (w / 3) then (color 0 140 69) else if x < (w * 2 / 3) then (color 245 245 245) else (color 205 33 42))
			"RU":
				c = (if y < (h / 3) then (color 245 245 245) else if y < (h * 2 / 3) then (color 0 57 166) else (color 213 43 30))
			default:
				c = (if y < (h / 4) or y >= (h * 3 / 4) then (color 200 15 30) else (color 255 196 0))
		)
		c
	)
	-- cor do fundo dos paineis. No Max 2025+ (interface Qt) o painel e pintado 13 tons mais claro que a cor
	-- "Background" do tema (medido: tema escuro = 68 no tema, 81 na tela)
	fn PcnTools_uiBg =
	(
		local c = color 68 68 68
		try (local p = colorMan.getColor #background; c = color (p.x * 255) (p.y * 255) (p.z * 255)) catch()
		if (maxVersion())[1] >= 27000 do c = color (amin #(255, c.r + 13)) (amin #(255, c.g + 13)) (amin #(255, c.b + 13))
		c
	)
	-- No Max 2025+ o imgTag mostra as imagens ~15% mais escuras (medido: 81 vira 69 na tela).
	-- Por isso as imagens sao geradas mais claras na mesma proporcao, para aparecerem com a cor certa.
	global PcnTools_imgGain, PcnTools_gainCor, PcnTools_gainAttr
	fn PcnTools_imgGain = if (maxVersion())[1] >= 27000 then (81.0 / 69.0) else 1.0
	fn PcnTools_gainCor c =
	(
		local k = PcnTools_imgGain()
		color (amin #(255, c.r * k)) (amin #(255, c.g * k)) (amin #(255, c.b * k))
	)
	-- atributos de desenho (.NET) que clareiam a imagem pelo mesmo fator; undefined quando nao precisa
	fn PcnTools_gainAttr =
	(
		local k = PcnTools_imgGain()
		if k == 1.0 then undefined
		else
		(
			local cm = dotNetObject "System.Drawing.Imaging.ColorMatrix"
			cm.Matrix00 = k
			cm.Matrix11 = k
			cm.Matrix22 = k
			local ia = dotNetObject "System.Drawing.Imaging.ImageAttributes"
			ia.SetColorMatrix cm
			ia
		)
	)
	-- cada bandeira ocupa o quadro inteiro (sem fundo cinza): normal (um pouco apagada) e selecionada (cor cheia + moldura azul)
	fn PcnTools_makeFlag kind sel =
	(
		local f = PcnTools_bmpScale()
		local W = ((36 * f) + 0.5) as integer
		local H = ((24 * f) + 0.5) as integer
		local azul = color 80 160 255
		local escuro = color 45 45 45
		local b = bitmap W H color:black
		for y = 0 to H - 1 do
		(
			local linha = for x = 0 to W - 1 collect
			(
				local borda = x < 2 or y < 2 or x > W - 3 or y > H - 3
				if sel and borda then azul
				else
				(
					local c = PcnTools_flagPx kind x y W H
					if sel then c else (c * 0.6 + escuro * 0.4)
				)
			)
			linha = for c in linha collect PcnTools_gainCor c
			setPixels b [0, y] linha
		)
		b
	)
	PcnTools_FlagUS = #(PcnTools_makeFlag "US" false, PcnTools_makeFlag "US" true)
	PcnTools_FlagBR = #(PcnTools_makeFlag "BR" false, PcnTools_makeFlag "BR" true)
	PcnTools_FlagES = #(PcnTools_makeFlag "ES" false, PcnTools_makeFlag "ES" true)
	PcnTools_FlagIT = #(PcnTools_makeFlag "IT" false, PcnTools_makeFlag "IT" true)
	PcnTools_FlagRU = #(PcnTools_makeFlag "RU" false, PcnTools_makeFlag "RU" true)

	-- ---------- cubo do Pivot (imagem PNG embutida em base64; nenhum arquivo extra) ----------
	global PcnTools_CubeB64 = ""
	PcnTools_CubeB64 += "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"
	PcnTools_CubeB64 += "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r5eUuI/SzTu1gXCkB4citwT3MVGoVv+z3eV3Ljoooz/9qR47G/NObSAcacJBJja/9V+UYsfIoPGW+KkNhCNNOLghVM9PHGyowu9ciw72Km7cLftApzYQjhThICGpbr+LQW6+CS32KV9jjIyLGY5gpzYQjjThIMKiq/0d8euqWIPOCj/g3DXUyaLDn2CGVE741AbCkSocivEWF9z1Ioe9BLku211+ZtEBIpDNTiybUsFPbSAc6cIBdAy7gnHX60Ca/A97mnQrca3ihl2MRjjSgwMwkFpnBwcHPUlyLzz4LzpccxU31KkNhCNtOGg3A6rVfrswca/ihjy1gXCkDodifkszm3RRVnFH7H7tohUF4VgEHMHGyEKt4sL79vV63XlmUAl9agPhyAEchA+oc4RYxZXhPI80HDbq5HiTpSijRSsKwpEOHGRXNvgqLgS3R4LAgwmXdTogAoryc59TG5itLAccZKkp4CquLJ0KKn3kHg6J8JfkfL+lKMypDYRjieAItIorS29VjT5yT165h/v9LV9FIX9SUmIHBOFIE455q7g9UpLna8YyDJyoAjr+aCuKy2nQTakSeo7lgmPmKq50pDoe"
	PcnTools_CubeB64 += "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"
	PcnTools_CubeB64 += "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"
	PcnTools_CubeB64 += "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"

	-- ---------- idioma ----------
	-- icones dos botoes: montados logo depois que a janela aparece, com a cor real do fundo
	-- (se algo falhar, o painel continua funcionando sem eles)
	global PcnTools_setIcons
	fn PcnTools_setIcons =
	(
		PcnTools_IconCache = #()
		try (PcnTools_Imp.icImp.bitmap = PcnTools_icon "import") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Imp.icFolder.bitmap = PcnTools_icon "folderImport") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Imp.icPaste.bitmap = PcnTools_icon "paste") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Imp.icClean.bitmap = PcnTools_icon "broom") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Rl.icRl.bitmap = PcnTools_icon "relink") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Grid.icSelG.bitmap = PcnTools_icon "selGrid") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Grid.icUseG.bitmap = PcnTools_icon "useGrid") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Grid.icFromObj.bitmap = PcnTools_icon "gridFromObj") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Grid.icRefG.bitmap = PcnTools_icon "refresh") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Cp.icOpen.bitmap = PcnTools_icon "openFolder") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Cp.icClear.bitmap = PcnTools_icon "clear") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Cp.icRefresh.bitmap = PcnTools_icon "refresh") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Tx.icShowSel.bitmap = PcnTools_icon "showSel") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Tx.icHideSel.bitmap = PcnTools_icon "hideSel") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Tx.icShowAll.bitmap = PcnTools_icon "showAll") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Tx.icHideAll.bitmap = PcnTools_icon "hideAll") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Wire.icName.bitmap = PcnTools_icon "byName") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Wire.icLayer.bitmap = PcnTools_icon "byLayer") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Wire.icMatW.bitmap = PcnTools_icon "byMat") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Wire.icRand.bitmap = PcnTools_icon "random") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Mat.icNoMat.bitmap = PcnTools_icon "noMat") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Mat.icDelMat.bitmap = PcnTools_icon "delMat") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Cl.icAn.bitmap = PcnTools_icon "analyze") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Cl.icGo.bitmap = PcnTools_icon "broom") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Cl.icDup.bitmap = PcnTools_icon "duplicates") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_ModSel.icRef.bitmap = PcnTools_icon "refresh") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_ModSel.icOn.bitmap = PcnTools_icon "enable") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_ModSel.icOff.bitmap = PcnTools_icon "disable") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_ModSel.icOffVp.bitmap = PcnTools_icon "offViewport") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_ModSel.icDel.bitmap = PcnTools_icon "trash") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_ModSel.icSelObj.bitmap = PcnTools_icon "selectObjs") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Sel.icAll.bitmap = PcnTools_icon "selAll") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Sel.icInv.bitmap = PcnTools_icon "invert") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Sel.icInvH.bitmap = PcnTools_icon "invertHidden") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Sel.icNone.bitmap = PcnTools_icon "selNone") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Sel.icHSel.bitmap = PcnTools_icon "hideSelected") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Sel.icHUns.bitmap = PcnTools_icon "hideUnselected") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Sel.icUSel.bitmap = PcnTools_icon "unhideSel") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Sel.icUAll.bitmap = PcnTools_icon "unhideAll") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Sel.icVis.bitmap = PcnTools_icon "allVisible") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Pv.icBase.bitmap = PcnTools_icon "pivotBase") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Pv.icCenter.bitmap = PcnTools_icon "pivotCenter") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Col.icMaps.bitmap = PcnTools_icon "collectMaps") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
		try (PcnTools_Col.icOther.bitmap = PcnTools_icon "collectOther") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
	)

	rollout PcnTools_Lang "Pcn Tools" width:290
	(
		-- tooltips das bandeiras: dedicatorias (traduzidas para o idioma escolhido; iniciais em ingles)
		timer tmrIcons interval:500 active:true
		imgTag cbUS "" bitmap:PcnTools_FlagUS[1] width:44 height:30 style:#bmp_center tooltip:"English - so everyone around the world can understand." across:5
		imgTag cbBR "" bitmap:PcnTools_FlagBR[1] width:44 height:30 style:#bmp_center tooltip:"Thanks to my Brazilian friends who tested and helped with this project: Igor Mattioli, Felipe Junqueira, Lucas Krueger and Vinicius Nogueira. And to Nereu Felzke and Juliano Salazar, who have helped me since my start in 3D."
		imgTag cbES "" bitmap:PcnTools_FlagES[1] width:44 height:30 style:#bmp_center tooltip:"For my friends in Latin America."
		imgTag cbIT "" bitmap:PcnTools_FlagIT[1] width:44 height:30 style:#bmp_center tooltip:"In honor of my friend Francesco Gaiba."
		imgTag cbRU "" bitmap:PcnTools_FlagRU[1] width:44 height:30 style:#bmp_center tooltip:"In honor of my friend Andrey Tikhoshkov."

		fn mark =
		(
			cbUS.bitmap = PcnTools_FlagUS[if PcnTools.lang == "US" then 2 else 1]
			cbBR.bitmap = PcnTools_FlagBR[if PcnTools.lang == "BR" then 2 else 1]
			cbES.bitmap = PcnTools_FlagES[if PcnTools.lang == "ES" then 2 else 1]
			cbIT.bitmap = PcnTools_FlagIT[if PcnTools.lang == "IT" then 2 else 1]
			cbRU.bitmap = PcnTools_FlagRU[if PcnTools.lang == "RU" then 2 else 1]
			-- dedicatorias no idioma escolhido
			try (cbUS.tooltip = PcnTools.ttx "dUS") catch()
			try (cbBR.tooltip = PcnTools.ttx "dBR") catch()
			try (cbES.tooltip = PcnTools.ttx "dES") catch()
			try (cbIT.tooltip = PcnTools.ttx "dIT") catch()
			try (cbRU.tooltip = PcnTools.ttx "dRU") catch()
		)

		on tmrIcons tick do
		(
			tmrIcons.active = false
			try (PcnTools_setIcons()) catch (format "Pcn Tools (icons): %\n" (getCurrentException()))
		)
		on cbUS click do PcnTools.setLang "US"
		on cbBR click do PcnTools.setLang "BR"
		on cbES click do PcnTools.setLang "ES"
		on cbIT click do PcnTools.setLang "IT"
		on cbRU click do PcnTools.setLang "RU"
	)

	-- ---------- Project Importer ----------
	rollout PcnTools_Imp "Project Importer" width:290
	(
		imgTag icImp "" pos:[10,9] width:22 height:22 style:#bmp_center
		button btnImp "Import project (MAX, DWG, SKP, RVT, FBX...)" pos:[34,4] width:246 height:32 tooltip:"Choose one or more files (DWG, DXF, SKP, RVT, FBX, MAX, OBJ, 3DS, STL). The 3ds Max import window opens for the first file; the others use the same options."
		imgTag icFolder "" pos:[10,41] width:22 height:22 style:#bmp_center
		button btnFolder "Import all files in a folder..." pos:[34,40] width:246 height:24 tooltip:"Imports every supported file found in a folder, one after another."
		imgTag icPaste "" pos:[10,69] width:22 height:22 style:#bmp_center
		button btnPaste "Paste from CAD (Ctrl+C in your CAD first)" pos:[34,68] width:246 height:24 tooltip:"Copy the drawing in your CAD (Ctrl+C in AutoCAD, ZWCAD, DraftSight...) and click here to paste it into Max, already cleaned. Also works with a DWG/DXF file copied in Windows Explorer."
		checkbox chkClean "Clean after import" pos:[12,98] width:266 checked:true tooltip:"Cleans what was just imported: explodes CAD blocks (instances are kept), keeps each line's original color (white becomes light gray, black becomes dark gray) and puts everything on a new layer 000_Project01, 02..."
		checkbox chkSub "Keep CAD layers as sublayers" pos:[12,117] width:266 checked:true tooltip:"Keeps the CAD layers (walls, dimensions, furniture...) as sublayers inside 000_ProjectNN, so you can still hide them one by one."
		checkbox chkLines "Delete lines (SKP)" pos:[12,136] width:266 checked:true tooltip:"SketchUp files only: deletes the edge lines that come with the model, so you don't have to delete them by hand."
		checkbox chkGroup "One group per file" pos:[12,155] width:266 checked:false tooltip:"Puts each imported file in its own group, named after the file."
		imgTag icClean "" pos:[10,179] width:22 height:22 style:#bmp_center
		button btnClean "Clean selection" pos:[34,178] width:246 height:24 tooltip:"Applies the same cleanup to the selected objects (for CAD you already imported some other way)."
		label lbInfo "" pos:[10,206] width:270

		fn applyLang =
		(
			try (btnImp.tooltip = PcnTools.tt "imp_tt") catch()
			try (btnFolder.tooltip = PcnTools.tt "folder_tt") catch()
			try (btnPaste.tooltip = PcnTools.tt "paste_tt") catch()
			try (chkClean.tooltip = PcnTools.tt "clean_tt") catch()
			try (chkSub.tooltip = PcnTools.tt "sub_tt") catch()
			try (chkLines.tooltip = PcnTools.tt "lines_tt") catch()
			try (chkGroup.tooltip = PcnTools.tt "group_tt") catch()
			try (btnClean.tooltip = PcnTools.tt "cleanSel_tt") catch()
			try (PcnTools_Imp.title = "Project Importer") catch()
			btnImp.text = PcnTools.tx "imp"
			btnFolder.text = PcnTools.tx "folder"
			btnPaste.text = PcnTools.tx "paste"
			chkClean.text = PcnTools.tx "clean"
			chkSub.text = PcnTools.tx "sub"
			chkLines.text = PcnTools.tx "lines"
			chkGroup.text = PcnTools.tx "group"
			btnClean.text = PcnTools.tx "cleanSel"
			lbInfo.text = ""
		)

		fn report r =
		(
			if r[5] and r[1] == 0 then lbInfo.text = PcnTools.tx "canceled"
			else
			(
				lbInfo.text = (PcnTools.tx "done") + " " + (r[1] as string) + " " + (PcnTools.tx "files") + ", " + \
				              (r[2] as string) + " " + (PcnTools.tx "objs") + (if r[3] != "" then (" > " + r[3]) else "")
			)
			if r[4].count > 0 do
			(
				local msg = (PcnTools.tx "fail") + "\n"
				local temDwg = false
				for f in r[4] do
				(
					local v = ""
					if (toLower (getFilenameType f)) == ".dwg" do
					(
						temDwg = true
						try
						(
							local fs = fopen f "rb"
							local cod = ""
							for k = 1 to 6 do cod += bit.intAsChar (readByte fs #unsigned)
							fclose fs
							local tab = #(#("AC1032", "AutoCAD 2018+"), #("AC1027", "AutoCAD 2013"), #("AC1024", "AutoCAD 2010"), #("AC1021", "AutoCAD 2007"), #("AC1018", "AutoCAD 2004"), #("AC1015", "AutoCAD 2000"))
							v = "  (DWG " + cod + ")"
							for t in tab where t[1] == cod do v = "  (DWG " + t[2] + ")"
						) catch ()
					)
					msg += "  " + (filenameFromPath f) + v + "\n"
				)
				if temDwg do msg += "\n" + (PcnTools.tx "dwgTip") + "\n"
				msg += "\n" + (PcnTools.tx "failSkp")
				messageBox msg title:"Pcn Tools"
			)
		)

		fn run files =
		(
			if files.count > 0 do
				report (PcnTools.importFiles files chkClean.checked chkSub.checked chkLines.checked chkGroup.checked)
		)

		on chkClean changed s do chkSub.enabled = s

		on btnImp pressed do run (PcnTools.pickFiles())
		on btnFolder pressed do run (PcnTools.pickFolderFiles())

		on btnPaste pressed do
		(
			local f = PcnTools.clipToFile()
			if f == "" then messageBox (PcnTools.tx "noClip") title:"Pcn Tools"
			else
			(
				-- 1a vez: mostra a janela do importador uma unica vez, com a instrucao; depois sempre sem janela
				local primeira = (PcnTools.iniGet "pasteSetup") != "1"
				if primeira do messageBox (PcnTools.tx "pasteSetup") title:"Pcn Tools"
				local r = PcnTools.importFiles #(f) chkClean.checked chkSub.checked chkLines.checked chkGroup.checked noDialog:(not primeira)
				if primeira and r[1] > 0 do PcnTools.iniSet "pasteSetup" "1"
				if r[1] == 0 and not r[5] then messageBox (PcnTools.tx "clipFail") title:"Pcn Tools"
				else report r
			)
		)

		on btnClean pressed do
		(
			local sel = getCurrentSelection()
			if sel.count == 0 then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else
			(
				local r
				with redraw off (undo "Pcn Tools" on (r = PcnTools.cleanObjs sel chkSub.checked))
				lbInfo.text = (PcnTools.tx "done") + " " + (r[1] as string) + " " + (PcnTools.tx "objs") + \
				              (if r[2] != "" then (" > " + r[2]) else "")
			)
		)
	)

	-- ---------- Grids de trabalho ----------
	-- lista: Homegrid sempre no topo; 1 clique seleciona a grid, 2 cliques passam a usar a grid
	-- a lista cresce sozinha (sem barra de rolagem)
	rollout PcnTools_Grid "Work Grids" width:290
	(
		local grids = #()
		local rowH = 15

		listbox lbGrids "" pos:[10,4] width:270 height:3 tooltip:"Mark a grid in the list, then use the buttons below. 2 clicks also make it the active grid."
		imgTag icSelG "" pos:[10,57] width:22 height:22 style:#bmp_center
		button btnSelG "Select grid" pos:[31,56] width:113 height:24 tooltip:"Selects in the scene the grid marked in the list."
		imgTag icUseG "" pos:[148,57] width:22 height:22 style:#bmp_center
		button btnUseG "Use as grid" pos:[169,56] width:111 height:24 tooltip:"Starts working on the grid marked in the list (Homegrid goes back to the default grid)."
		imgTag icFromObj "" pos:[10,86] width:22 height:22 style:#bmp_center
		button btnFromObj "Grid from selection" pos:[31,84] width:158 height:26 tooltip:"Creates a grid at the pivot of the selected object, rotated in Z like it, and makes it active. Great for rotated buildings: make a box along a wall and click here."
		imgTag icRefG "" pos:[193,86] width:22 height:22 style:#bmp_center
		button btnRefG "Refresh" pos:[214,84] width:66 height:26 tooltip:"Updates the list. Use it after importing or deleting grids."

		fn byName a b = stricmp a.name b.name

		fn layoutList =
		(
			local n = amax #(3, lbGrids.items.count)
			local h = n * rowH + 6
			try (lbGrids.height = h) catch()
			local y1 = 4 + h + 4
			local y2 = y1 + 24 + 6
			btnSelG.pos = [31, y1]
			icSelG.pos = [10, y1 + 1]
			btnUseG.pos = [169, y1]
			icUseG.pos = [148, y1 + 1]
			btnFromObj.pos = [31, y2]
			icFromObj.pos = [10, y2 + 2]
			btnRefG.pos = [214, y2]
			icRefG.pos = [193, y2 + 2]
			PcnTools_Grid.height = 4 + h + 4 + 24 + 6 + 26 + 6
			PcnTools.fitFloater()
		)

		-- grid selecionada na viewport = marcada na lista (assim e so clicar em "Usar como grid")
		fn syncFromSelection =
		(
			local g = undefined
			for o in selection while g == undefined where classOf o == grid do g = o
			if g != undefined do
			(
				local k = findItem grids g
				if k > 0 do lbGrids.selection = k + 1
			)
		)

		fn refreshList =
		(
			grids = for o in objects where classOf o == grid collect o
			qsort grids byName
			lbGrids.items = #("Homegrid") + (for g in grids collect g.name)
			local k = if activeGrid == undefined then 0 else findItem grids activeGrid
			lbGrids.selection = k + 1
			layoutList()
			syncFromSelection()
		)

		fn applyLang =
		(
			try (btnSelG.tooltip = PcnTools.tt "gSel_tt") catch()
			try (btnUseG.tooltip = PcnTools.tt "gUse_tt") catch()
			try (btnFromObj.tooltip = PcnTools.tt "gFromObj_tt") catch()
			try (btnRefG.tooltip = PcnTools.tt "gRef_tt") catch()
			try (PcnTools_Grid.title = (PcnTools.tx "grids")) catch()
			btnSelG.text = PcnTools.tx "gSel"
			btnUseG.text = PcnTools.tx "gUse"
			btnFromObj.text = PcnTools.tx "gFromObj"
			btnRefG.text = PcnTools.tx "cpRefresh"
			try (lbGrids.tooltip = PcnTools.ttx "gTip") catch()
		)

		-- usar a grid marcada na lista (Homegrid = volta para a grid padrao)
		fn useMarked =
		(
			local i = lbGrids.selection
			if i == 1 then (activeGrid = undefined; toolMode.coordsys #view)
			else if i > 1 and isValidNode grids[i - 1] do (activeGrid = grids[i - 1]; toolMode.coordsys #grid)
			refreshList()
		)

		-- clicar na lista so marca; os botoes fazem a acao
		on btnSelG pressed do
		(
			local i = lbGrids.selection
			if i > 1 then
			(
				if isValidNode grids[i - 1] then undo "Pcn Tools" on (select grids[i - 1])
				else refreshList()
			)
		)
		on btnUseG pressed do useMarked()
		on btnRefG pressed do refreshList()
		-- atalho: 2 cliques na lista = usar como grid
		on lbGrids doubleClicked i do useMarked()

		-- grid na posicao do objeto selecionado (pivo), girada so em Z igual ao objeto; ja fica ativa
		on btnFromObj pressed do
		(
			if selection.count == 0 then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else
			(
				local o = selection[1]
				local xdir = o.transform.row1
				xdir = [xdir.x, xdir.y, 0]
				if (length xdir) < 0.0001 do xdir = [1, 0, 0]
				local ex = normalize xdir
				local ez = [0, 0, 1]
				local ey = cross ez ex
				local bb = nodeGetBoundingBox o o.transform
				local tam = amax #((distance bb[1] bb[2]) * 1.5, units.decodeValue "10m")
				undo "Pcn Tools" on
				(
					local g = grid length:tam width:tam
					g.name = uniqueName "Grid_"
					g.transform = matrix3 ex ey ez o.pos
					(PcnTools.getLayer "000_Grids").addNode g
					activeGrid = g
					toolMode.coordsys #grid
				)
				refreshList()
			)
		)

		-- a lista se atualiza ao abrir/mesclar/resetar a cena e com os botoes do painel;
		-- grids importadas, apagadas ou renomeadas por fora: botao Refresh.
		-- (nada de aviso a cada objeto criado: com milhares de objetos isso travava a importacao)
		on PcnTools_Grid open do
		(
			refreshList()
			callbacks.removeScripts id:#PcnToolsGrids
			for ev in #(#filePostOpen, #systemPostReset, #systemPostNew, #filePostMerge) do
				callbacks.addScript ev "try (PcnTools_Grid.refreshList()) catch()" id:#PcnToolsGrids
			callbacks.addScript #selectionSetChanged "try (PcnTools_Grid.syncFromSelection()) catch()" id:#PcnToolsGrids
		)
		on PcnTools_Grid close do callbacks.removeScripts id:#PcnToolsGrids
	)

	-- ---------- Inicio: Copiar entre Max ----------
	rollout PcnTools_Cp "Copy Between Max" width:290 height:204
	(
		local maxSlots = 10
		local nSlots = 1

		button btnLess "<" pos:[8,4] width:26 height:22 tooltip:"Fewer / more copy slots."
		label lbCount "1" pos:[38,8] width:24
		button btnMore ">" pos:[62,4] width:26 height:22 tooltip:"Fewer / more copy slots."
		imgTag icOpen "" pos:[95,4] width:22 height:22 style:#bmp_center
		button btnOpen "Open folder" pos:[117,4] width:165 height:22 tooltip:"Opens the folder where the copies are saved (Windows temp folder, shared by all Max windows and versions)."
		imgTag icClear "" pos:[8,30] width:22 height:22 style:#bmp_center
		button btnClear "Clear" pos:[29,30] width:114 height:22 tooltip:"Marks all slots as empty. No file is deleted; the next copy overwrites it."
		imgTag icRefresh "" pos:[147,30] width:22 height:22 style:#bmp_center
		button btnRefresh "Refresh" pos:[168,30] width:114 height:22 tooltip:"Shows the copies made in other Max windows."
		checkbox chkOld "Different Max versions (save as oldest possible)" pos:[8,58] width:274 checked:false tooltip:"Saves the copy in the oldest version this Max can write (3 versions back), so an older Max can paste it."
		checkbox chkPrev "Preview thumbnail" pos:[8,78] width:274 checked:true tooltip:"Takes a small picture of the copied objects for the slot. Turn off in very heavy scenes to copy faster."
		button bc1 "Copy 1" pos:[8,138] width:62 height:24 tooltip:"Copies the selected objects to this slot. Then click Paste in this or another Max window."
		imgTag im1 "" pos:[74,102] width:150 height:94 style:#bmp_center
		button bp1 "Paste" pos:[228,138] width:54 height:24 tooltip:"Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones)."
		button bc2 "Copy 2" pos:[8,238] width:62 height:24 tooltip:"Copies the selected objects to this slot. Then click Paste in this or another Max window."
		imgTag im2 "" pos:[74,202] width:150 height:94 style:#bmp_center
		button bp2 "Paste" pos:[228,238] width:54 height:24 tooltip:"Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones)."
		button bc3 "Copy 3" pos:[8,338] width:62 height:24 tooltip:"Copies the selected objects to this slot. Then click Paste in this or another Max window."
		imgTag im3 "" pos:[74,302] width:150 height:94 style:#bmp_center
		button bp3 "Paste" pos:[228,338] width:54 height:24 tooltip:"Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones)."
		button bc4 "Copy 4" pos:[8,438] width:62 height:24 tooltip:"Copies the selected objects to this slot. Then click Paste in this or another Max window."
		imgTag im4 "" pos:[74,402] width:150 height:94 style:#bmp_center
		button bp4 "Paste" pos:[228,438] width:54 height:24 tooltip:"Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones)."
		button bc5 "Copy 5" pos:[8,538] width:62 height:24 tooltip:"Copies the selected objects to this slot. Then click Paste in this or another Max window."
		imgTag im5 "" pos:[74,502] width:150 height:94 style:#bmp_center
		button bp5 "Paste" pos:[228,538] width:54 height:24 tooltip:"Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones)."
		button bc6 "Copy 6" pos:[8,638] width:62 height:24 tooltip:"Copies the selected objects to this slot. Then click Paste in this or another Max window."
		imgTag im6 "" pos:[74,602] width:150 height:94 style:#bmp_center
		button bp6 "Paste" pos:[228,638] width:54 height:24 tooltip:"Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones)."
		button bc7 "Copy 7" pos:[8,738] width:62 height:24 tooltip:"Copies the selected objects to this slot. Then click Paste in this or another Max window."
		imgTag im7 "" pos:[74,702] width:150 height:94 style:#bmp_center
		button bp7 "Paste" pos:[228,738] width:54 height:24 tooltip:"Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones)."
		button bc8 "Copy 8" pos:[8,838] width:62 height:24 tooltip:"Copies the selected objects to this slot. Then click Paste in this or another Max window."
		imgTag im8 "" pos:[74,802] width:150 height:94 style:#bmp_center
		button bp8 "Paste" pos:[228,838] width:54 height:24 tooltip:"Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones)."
		button bc9 "Copy 9" pos:[8,938] width:62 height:24 tooltip:"Copies the selected objects to this slot. Then click Paste in this or another Max window."
		imgTag im9 "" pos:[74,902] width:150 height:94 style:#bmp_center
		button bp9 "Paste" pos:[228,938] width:54 height:24 tooltip:"Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones)."
		button bc10 "Copy 10" pos:[8,1038] width:62 height:24 tooltip:"Copies the selected objects to this slot. Then click Paste in this or another Max window."
		imgTag im10 "" pos:[74,1002] width:150 height:94 style:#bmp_center
		button bp10 "Paste" pos:[228,1038] width:54 height:24 tooltip:"Pastes the objects of this slot into the current scene (duplicate names get a number; materials with the same name use the scene ones)."
		-- outra janela do Max pode copiar a qualquer momento: a lista se atualiza sozinha
		timer tmr interval:3000 active:true

		local stamps = for i = 1 to 10 collect ""
		-- tamanho da miniatura: calculado quando a janela abre (aqui fora so valores fixos)
		local tw = 144
		local th = 88
		local vazio = undefined

		fn ctrls = #(#(bc1, bc2, bc3, bc4, bc5, bc6, bc7, bc8, bc9, bc10), #(), #(bp1, bp2, bp3, bp4, bp5, bp6, bp7, bp8, bp9, bp10), #(im1, im2, im3, im4, im5, im6, im7, im8, im9, im10))

		fn refreshInfo =
		(
			local c = ctrls()
			for i = 1 to nSlots do
			(
				-- a miniatura so e recarregada quando o slot muda
				local sec = "slot" + (i as string)
				local st = (getINISetting (PcnTools.cpIni()) sec "stamp") + (getINISetting (PcnTools.cpIni()) sec "empty")
				if st != stamps[i] do
				(
					stamps[i] = st
					local f = PcnTools.cpPrevFile i
					local temPrev = (getINISetting (PcnTools.cpIni()) sec "empty") != "1" and (getINISetting (PcnTools.cpIni()) sec "noPrev") != "1" and doesFileExist f
					-- copia na memoria e fecha o arquivo (assim a proxima copia pode sobrescrever a miniatura)
					local bm = vazio
					if temPrev do try
					(
						local b0 = openBitmap f
						bm = bitmap tw th
						copy b0 bm
						close b0
					) catch (bm = vazio)
					c[4][i].bitmap = bm
				)
			)
		)

		fn setCount n =
		(
			nSlots = amax #(1, amin #(maxSlots, n))
			PcnTools.iniSet "cpSlots" (nSlots as string)
			local c = ctrls()
			for i = 1 to maxSlots do
			(
				local vis = i <= nSlots
				c[1][i].visible = vis
				c[3][i].visible = vis
				c[4][i].visible = vis
			)
			lbCount.text = nSlots as string
			PcnTools_Cp.height = 102 + nSlots * 100 + 2
			refreshInfo()
			PcnTools.fitFloater()
		)

		fn applyLang =
		(
			try (btnLess.tooltip = PcnTools.tt "cpSlots_tt") catch()
			try (btnMore.tooltip = PcnTools.tt "cpSlots_tt") catch()
			try (btnOpen.tooltip = PcnTools.tt "cpOpen_tt") catch()
			try (btnClear.tooltip = PcnTools.tt "cpClear_tt") catch()
			try (btnRefresh.tooltip = PcnTools.tt "cpRefresh_tt") catch()
			try (chkOld.tooltip = PcnTools.tt "cpOld_tt") catch()
			try (chkPrev.tooltip = PcnTools.tt "cpPrev_tt") catch()
			for ctl in #(bc1, bc2, bc3, bc4, bc5, bc6, bc7, bc8, bc9, bc10) do try (ctl.tooltip = PcnTools.tt "cpCopy_tt") catch()
			for ctl in #(bp1, bp2, bp3, bp4, bp5, bp6, bp7, bp8, bp9, bp10) do try (ctl.tooltip = PcnTools.tt "cpPaste_tt") catch()
			try (PcnTools_Cp.title = (PcnTools.tx "cp")) catch()
			btnOpen.text = PcnTools.tx "cpOpen"
			btnClear.text = PcnTools.tx "mClear"
			btnRefresh.text = PcnTools.tx "cpRefresh"
			chkOld.text = PcnTools.tx "cpOld"
			chkPrev.text = PcnTools.tx "cpPrev"
			local c = ctrls()
			for i = 1 to maxSlots do
			(
				c[1][i].text = (PcnTools.tx "mCopy") + " " + (i as string)
				c[3][i].text = PcnTools.tx "mPaste"
			)
			refreshInfo()
		)

		on btnRefresh pressed do refreshInfo()
		on bc1 pressed do (if PcnTools.cpCopy 1 old:chkOld.checked prev:chkPrev.checked do refreshInfo())
		on bp1 pressed do (PcnTools.cpPaste 1; refreshInfo())
		on bc2 pressed do (if PcnTools.cpCopy 2 old:chkOld.checked prev:chkPrev.checked do refreshInfo())
		on bp2 pressed do (PcnTools.cpPaste 2; refreshInfo())
		on bc3 pressed do (if PcnTools.cpCopy 3 old:chkOld.checked prev:chkPrev.checked do refreshInfo())
		on bp3 pressed do (PcnTools.cpPaste 3; refreshInfo())
		on bc4 pressed do (if PcnTools.cpCopy 4 old:chkOld.checked prev:chkPrev.checked do refreshInfo())
		on bp4 pressed do (PcnTools.cpPaste 4; refreshInfo())
		on bc5 pressed do (if PcnTools.cpCopy 5 old:chkOld.checked prev:chkPrev.checked do refreshInfo())
		on bp5 pressed do (PcnTools.cpPaste 5; refreshInfo())
		on bc6 pressed do (if PcnTools.cpCopy 6 old:chkOld.checked prev:chkPrev.checked do refreshInfo())
		on bp6 pressed do (PcnTools.cpPaste 6; refreshInfo())
		on bc7 pressed do (if PcnTools.cpCopy 7 old:chkOld.checked prev:chkPrev.checked do refreshInfo())
		on bp7 pressed do (PcnTools.cpPaste 7; refreshInfo())
		on bc8 pressed do (if PcnTools.cpCopy 8 old:chkOld.checked prev:chkPrev.checked do refreshInfo())
		on bp8 pressed do (PcnTools.cpPaste 8; refreshInfo())
		on bc9 pressed do (if PcnTools.cpCopy 9 old:chkOld.checked prev:chkPrev.checked do refreshInfo())
		on bp9 pressed do (PcnTools.cpPaste 9; refreshInfo())
		on bc10 pressed do (if PcnTools.cpCopy 10 old:chkOld.checked prev:chkPrev.checked do refreshInfo())
		on bp10 pressed do (PcnTools.cpPaste 10; refreshInfo())
		on chkOld changed st do PcnTools.iniSet "cpOld" (if st then "1" else "0")
		on PcnTools_Cp open do
		(
			local f = PcnTools_bmpScale()
			tw = ((144 * f) + 0.5) as integer
			th = ((88 * f) + 0.5) as integer
			vazio = bitmap tw th color:(color 60 60 60)
			chkOld.checked = (PcnTools.iniGet "cpOld") == "1"
			chkPrev.checked = true
		)
		on btnLess pressed do setCount (nSlots - 1)
		on btnMore pressed do setCount (nSlots + 1)
		on btnOpen pressed do shellLaunch "explorer.exe" (PcnTools.cpDir())
		on btnClear pressed do (PcnTools.cpClear(); refreshInfo())
		on tmr tick do (if PcnTools_Cp.open do try (refreshInfo()) catch())
	)

	-- ---------- Inicio: Relink ----------
	rollout PcnTools_Rl "Relink Files" width:290
	(
		imgTag icRl "" pos:[10,7] width:22 height:22 style:#bmp_center
		button btnRl "Choose a folder and relink..." pos:[34,4] width:246 height:28 tooltip:"Pick a folder: every missing texture, proxy, IES or HDRI of the scene is searched in it and in all its subfolders, and relinked automatically. Esc cancels."
		label lbRl "" pos:[10,36] width:270

		fn applyLang =
		(
			try (btnRl.tooltip = PcnTools.tt "rl_tt") catch()
			try (PcnTools_Rl.title = (PcnTools.tx "rl")) catch()
			btnRl.text = PcnTools.tx "rlBtn"
			lbRl.text = ""
		)

		on btnRl pressed do
		(
			if (PcnTools.rlMissing()).count == 0 then lbRl.text = PcnTools.tx "rlNone"
			else
			(
				local d0 = PcnTools.iniGet "relinkDir"
				local d = if d0 != "" and doesFileExist d0 then (getSavePath caption:(PcnTools.tx "pickFolder") initialDir:d0) else (getSavePath caption:(PcnTools.tx "pickFolder"))
				if d != undefined do
				(
					PcnTools.iniSet "relinkDir" d
					local r = PcnTools.rlRelink d
					lbRl.text = (PcnTools.tx "rlDone") + " " + (r[1] as string) + " " + (PcnTools.tx "rlOf") + " " + (r[2] as string)
					if r[4] do lbRl.text += "  (" + (PcnTools.tx "rlCanceled") + ")"
					if r[3].count > 0 do
					(
						-- lista completa no Listener; na janela, as 20 primeiras
						format "Pcn Tools - %\n" (PcnTools.tx "rlMiss")
						for f in r[3] do format "  %\n" f
						local msg = (PcnTools.tx "rlMiss") + "\n"
						for i = 1 to (amin #(20, r[3].count)) do msg += "  " + (filenameFromPath r[3][i]) + "\n"
						if r[3].count > 20 do msg += "  ... (+" + ((r[3].count - 20) as string) + ")  > MAXScript Listener"
						messageBox msg title:"Pcn Tools"
					)
				)
			)
		)
	)

	-- ---------- Inicio: Textura na viewport ----------
	-- para modelar em cima de PDF/imagem: aumenta a resolucao das texturas na viewport
	-- ao salvar, volta para 128 (arquivo salvo com 4096 fica pesado de abrir)
	global PcnTools_TxBack
	rollout PcnTools_Tx "Viewport Textures" width:290
	(
		label lbSize "Size:" pos:[8,8] width:60
		button b128 "128" pos:[64,4] width:42 height:22 tooltip:"Size of the textures shown in the viewport. Use 2048/4096 to model over PDFs and images; 128 keeps the scene light."
		button b512 "512" pos:[108,4] width:42 height:22 tooltip:"Size of the textures shown in the viewport. Use 2048/4096 to model over PDFs and images; 128 keeps the scene light."
		button b1024 "1024" pos:[152,4] width:42 height:22 tooltip:"Size of the textures shown in the viewport. Use 2048/4096 to model over PDFs and images; 128 keeps the scene light."
		button b2048 "2048" pos:[196,4] width:42 height:22 tooltip:"Size of the textures shown in the viewport. Use 2048/4096 to model over PDFs and images; 128 keeps the scene light."
		button b4096 "4096" pos:[240,4] width:42 height:22 tooltip:"Size of the textures shown in the viewport. Use 2048/4096 to model over PDFs and images; 128 keeps the scene light."
		checkbox chkBack "Back to 128 when saving the file" pos:[8,32] width:274 checked:true tooltip:"Recommended. A scene saved with viewport textures at 2048/4096 gets heavy: it takes long to save and open, and it can even give errors or crash."
		imgTag icShowSel "" pos:[8,54] width:22 height:22 style:#bmp_center
		button btnShowSel "Show (selected)" pos:[29,54] width:114 height:22 tooltip:"Shows / hides the map of the materials of the selected objects in the viewport."
		imgTag icHideSel "" pos:[147,54] width:22 height:22 style:#bmp_center
		button btnHideSel "Hide (selected)" pos:[168,54] width:114 height:22 tooltip:"Shows / hides the map of the materials of the selected objects in the viewport."
		imgTag icShowAll "" pos:[8,78] width:22 height:22 style:#bmp_center
		button btnShowAll "Show (all)" pos:[29,78] width:114 height:22 tooltip:"Shows / hides the maps of all scene materials in the viewport."
		imgTag icHideAll "" pos:[147,78] width:22 height:22 style:#bmp_center
		button btnHideAll "Hide (all)" pos:[168,78] width:114 height:22 tooltip:"Shows / hides the maps of all scene materials in the viewport."

		fn applyLang =
		(
			for ctl in #(b128, b512, b1024, b2048, b4096) do try (ctl.tooltip = PcnTools.tt "txSizeTip_tt") catch()
			try (btnShowSel.tooltip = PcnTools.tt "txSelTip_tt") catch()
			try (btnHideSel.tooltip = PcnTools.tt "txSelTip_tt") catch()
			try (btnShowAll.tooltip = PcnTools.tt "txAllTip_tt") catch()
			try (btnHideAll.tooltip = PcnTools.tt "txAllTip_tt") catch()
			try (PcnTools_Tx.title = (PcnTools.tx "tx")) catch()
			lbSize.text = PcnTools.tx "txSize"
			chkBack.text = PcnTools.tx "txBack"
			try (chkBack.tooltip = PcnTools.ttx "txBackTip") catch()
			btnShowSel.text = PcnTools.tx "txShowSel"
			btnHideSel.text = PcnTools.tx "txHideSel"
			btnShowAll.text = PcnTools.tx "txShowAll"
			btnHideAll.text = PcnTools.tx "txHideAll"
		)

		-- o aviso de salvar fica ativo enquanto o Max estiver aberto (mesmo com o painel fechado)
		fn setBack st =
		(
			PcnTools_TxBack = st
			PcnTools.iniSet "txBack" (if st then "1" else "0")
			callbacks.removeScripts id:#PcnToolsTx
			if st do callbacks.addScript #filePreSave "try (if PcnTools_TxBack == true and NitrousGraphicsManager.isEnabled() do NitrousGraphicsManager.SetTextureSizeLimit 128 true) catch()" id:#PcnToolsTx
		)

		fn size sz =
		(
			if not (NitrousGraphicsManager.isEnabled()) then messageBox (PcnTools.tx "txNoNitrous") title:"Pcn Tools"
			else (PcnTools.txSetSize sz; PcnTools.txRefresh())
		)

		fn showSel st =
		(
			if selection.count == 0 then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else
			(
				local ms = #()
				for o in selection where o.material != undefined do appendIfUnique ms o.material
				for m in ms do PcnTools.txShow m st
				redrawViews()
			)
		)

		on b128 pressed do size 128
		on b512 pressed do size 512
		on b1024 pressed do size 1024
		on b2048 pressed do size 2048
		on b4096 pressed do size 4096
		on chkBack changed st do setBack st
		on btnShowSel pressed do showSel true
		on btnHideSel pressed do showSel false
		on btnShowAll pressed do (for m in sceneMaterials do PcnTools.txShow m true; redrawViews())
		on btnHideAll pressed do (for m in sceneMaterials do PcnTools.txShow m false; redrawViews())
		on PcnTools_Tx open do
		(
			chkBack.checked = (PcnTools.iniGet "txBack") != "0"
			setBack chkBack.checked
		)
	)

	-- ---------- Fim: Wire colors ----------
	rollout PcnTools_Wire "Wire Colors" width:290
	(
		imgTag icName "" pos:[10,6] width:22 height:22 style:#bmp_center
		button btnName "By name" pos:[31,4] width:113 height:26 tooltip:"Objects with the same name get the same color (the same name always gives the same color, in any scene)."
		imgTag icLayer "" pos:[148,6] width:22 height:22 style:#bmp_center
		button btnLayer "By layer" pos:[169,4] width:111 height:26 tooltip:"One color per layer."
		imgTag icMatW "" pos:[10,36] width:22 height:22 style:#bmp_center
		button btnMat "By material" pos:[31,34] width:113 height:26 tooltip:"One color per material (objects without material are not changed)."
		imgTag icRand "" pos:[148,36] width:22 height:22 style:#bmp_center
		button btnRand "Random" pos:[169,34] width:111 height:26 tooltip:"A random color for each object."
		checkbox chkSel "Selected only" pos:[12,66] width:266 checked:true tooltip:"Only changes the selected objects. Keep it on to avoid recoloring the whole scene by accident."
		checkbox chkNum "Ignore number at the end (Chair001 = Chair)" pos:[12,85] width:266 checked:false tooltip:"Chair001, Chair_02 and Chair.3 count as the same name."
		checkbox chkLines "Also color lines (CAD)" pos:[12,104] width:266 checked:false tooltip:"Also recolors lines. Off by default to keep the CAD colors. A line with Sweep counts as geometry; Enable in Renderer alone does not. Don't be a noob - use Sweep, not Enable in Renderer. ;)"
		checkbox chkShort "Short palette (16 colors)" pos:[12,123] width:266 checked:false tooltip:"Uses only 16 very distinct colors instead of the wide palette."
		label lbWire "" pos:[10,144] width:270

		fn applyLang =
		(
			try (btnName.tooltip = PcnTools.tt "wName_tt") catch()
			try (btnLayer.tooltip = PcnTools.tt "wLayer_tt") catch()
			try (btnMat.tooltip = PcnTools.tt "wMat_tt") catch()
			try (btnRand.tooltip = PcnTools.tt "wRand_tt") catch()
			try (chkSel.tooltip = PcnTools.tt "wSel_tt") catch()
			try (chkNum.tooltip = PcnTools.tt "wNum_tt") catch()
			try (chkLines.tooltip = PcnTools.tt "wLines_tt") catch()
			try (chkShort.tooltip = PcnTools.tt "wShort_tt") catch()
			try (PcnTools_Wire.title = "Wire Colors") catch()
			btnName.text = PcnTools.tx "wName"
			btnLayer.text = PcnTools.tx "wLayer"
			btnMat.text = PcnTools.tx "wMat"
			btnRand.text = PcnTools.tx "wRand"
			chkSel.text = PcnTools.tx "wSel"
			chkNum.text = PcnTools.tx "wNum"
			chkLines.text = PcnTools.tx "wLines"
			chkShort.text = PcnTools.tx "wShort"
			lbWire.text = ""
		)

		fn run mode =
		(
			if chkSel.checked and selection.count == 0 then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else
			(
			local n = PcnTools.wireColor mode chkSel.checked chkLines.checked chkNum.checked chkShort.checked
			lbWire.text = (PcnTools.tx "done") + " " + (n as string) + " " + (PcnTools.tx "objs")
			)
		)

		on btnName pressed do run #name
		on btnLayer pressed do run #layer
		on btnMat pressed do run #material
		on btnRand pressed do run #random
	)

	-- ---------- Fim: Selecionar modifiers ----------
	rollout PcnTools_ModSel "Select Modifiers" width:290
	(
		local classes = #()

		-- mesma ordem do rModifierControl: onde aplicar > lista > controles > selecionar
		radiobuttons rdScope "" pos:[50,4] labels:#("All objects", "Selected") default:2 columns:2 tooltip:"Where Enable, Disable and Delete act: on all objects of the scene or only on the selected ones."
		dropdownlist ddMods "" pos:[10,26] width:270 tooltip:"Modifiers used in the scene and how many objects use each one."
		imgTag icRef "" pos:[10,54] width:22 height:22 style:#bmp_center
		button btnRef "Refresh list" pos:[34,54] width:246 height:22 tooltip:"Reads the scene again to update the list."
		imgTag icOn "" pos:[10,83] width:22 height:22 style:#bmp_center
		button btnOn "Enable" pos:[31,82] width:113 height:24 tooltip:"Turns the chosen modifier on / off."
		imgTag icOff "" pos:[148,83] width:22 height:22 style:#bmp_center
		button btnOff "Disable" pos:[169,82] width:111 height:24 tooltip:"Turns the chosen modifier on / off."
		imgTag icOffVp "" pos:[10,111] width:22 height:22 style:#bmp_center
		button btnOffVp "Off in viewport only" pos:[34,110] width:246 height:24 tooltip:"Turns the modifier off only in the viewport; it still works in the render (great for heavy TurboSmooth)."
		imgTag icDel "" pos:[10,139] width:22 height:22 style:#bmp_center
		button btnDel "Delete" pos:[34,138] width:246 height:24 tooltip:"Deletes every occurrence of the chosen modifier. Ctrl+Z undoes it."
		imgTag icSelObj "" pos:[10,172] width:22 height:22 style:#bmp_center
		button btnSelObj "Select objects with this modifier" pos:[34,170] width:246 height:26 tooltip:"Selects, in the whole scene, every object that uses the chosen modifier."
		label lbMs "" pos:[10,200] width:270

		fn refreshList =
		(
			local keep = if ddMods.selection > 0 and ddMods.selection <= classes.count then classes[ddMods.selection] else undefined
			local r = PcnTools.modTypes()
			classes = r[1]
			ddMods.items = for i = 1 to classes.count collect ((classes[i] as string) + "  (" + (r[2][i] as string) + ")")
			local k = if keep == undefined then 0 else findItem classes keep
			ddMods.selection = if k > 0 then k else (if classes.count > 0 then 1 else 0)
			if classes.count == 0 do lbMs.text = PcnTools.tx "msNone"
		)

		fn applyLang =
		(
			try (rdScope.tooltip = PcnTools.tt "msScopeTip_tt") catch()
			try (ddMods.tooltip = PcnTools.tt "msListTip_tt") catch()
			try (btnRef.tooltip = PcnTools.tt "msRefTip_tt") catch()
			try (btnOn.tooltip = PcnTools.tt "msOnOffTip_tt") catch()
			try (btnOff.tooltip = PcnTools.tt "msOnOffTip_tt") catch()
			try (btnOffVp.tooltip = PcnTools.tt "msVpTip_tt") catch()
			try (btnDel.tooltip = PcnTools.tt "msDelTip_tt") catch()
			try (btnSelObj.tooltip = PcnTools.tt "msSelTip_tt") catch()
			try (PcnTools_ModSel.title = (PcnTools.tx "ms")) catch()
			btnSelObj.text = PcnTools.tx "msSel"
			btnRef.text = PcnTools.tx "msRef"
			try (rdScope.labels = #(PcnTools.tx "msAllObj", PcnTools.tx "msSelObj")) catch()
			btnOn.text = PcnTools.tx "msOn"
			btnOff.text = PcnTools.tx "msOff"
			btnOffVp.text = PcnTools.tx "msOffVp"
			btnDel.text = PcnTools.tx "msDel"
			lbMs.text = ""
		)

		fn current = if ddMods.selection > 0 and ddMods.selection <= classes.count then classes[ddMods.selection] else undefined

		fn run act =
		(
			local c = current()
			if c == undefined then lbMs.text = PcnTools.tx "msNone"
			else if rdScope.state == 2 and selection.count == 0 then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else
			(
				local n = PcnTools.modAction c act (rdScope.state == 2)
				refreshList()
				lbMs.text = (PcnTools.tx "done") + " " + (n as string) + " " + (PcnTools.tx "objs")
			)
		)

		-- selecionar procura na cena inteira
		on btnSelObj pressed do
		(
			local c = current()
			if c != undefined do
			(
				local objs = for o in objects where o.modifiers.count > 0 and (for m in o.modifiers where classOf m == c collect m).count > 0 collect o
				select objs
				lbMs.text = (PcnTools.tx "done") + " " + (objs.count as string) + " " + (PcnTools.tx "objs")
			)
		)
		on btnRef pressed do refreshList()
		on btnOn pressed do run #on
		on btnOff pressed do run #off
		on btnOffVp pressed do run #offvp
		on btnDel pressed do run #delete
		on PcnTools_ModSel open do refreshList()
		on PcnTools_ModSel rolledUp st do if st do refreshList()
	)

	-- ---------- Fim: Materiais ----------
	rollout PcnTools_Mat "Materials" width:290
	(
		imgTag icNoMat "" pos:[10,6] width:22 height:22 style:#bmp_center
		button btnNoMat "Select objects without material" pos:[34,4] width:246 height:26 tooltip:"Selects visible objects that have no material (cameras, lights and helpers are ignored)."
		checkbox chkLines "Ignore lines" pos:[12,34] width:266 checked:true tooltip:"Ignores lines when looking for objects without material. A line with Sweep counts as geometry; Enable in Renderer alone does not. Don't be a noob - use Sweep, not Enable in Renderer. ;)"
		imgTag icDelMat "" pos:[10,58] width:22 height:22 style:#bmp_center
		button btnDelMat "Remove material from selected" pos:[34,56] width:246 height:26 tooltip:"Removes the material of the selected objects (useful for materials that come from Revit). Ctrl+Z undoes it."
		label lbMat "" pos:[10,86] width:270

		fn applyLang =
		(
			try (btnNoMat.tooltip = PcnTools.tt "matNo_tt") catch()
			try (chkLines.tooltip = PcnTools.tt "matLines_tt") catch()
			try (btnDelMat.tooltip = PcnTools.tt "matDel_tt") catch()
			try (PcnTools_Mat.title = (PcnTools.tx "mat")) catch()
			btnNoMat.text = PcnTools.tx "matNo"
			chkLines.text = PcnTools.tx "matLines"
			btnDelMat.text = PcnTools.tx "matDel"
			lbMat.text = ""
		)

		-- so o que vai para o render: geometria (e linha com Sweep ou renderizavel); nunca camera, luz, helper
		-- objetos escondidos ficam de fora (o Max nao seleciona escondidos)
		on btnNoMat pressed do
		(
			local objs = for o in objects where not o.isHidden and o.material == undefined and \
			             (PcnTools.isWireTarget o (not chkLines.checked)) collect o
			undo "Pcn Tools" on (select objs)
			lbMat.text = if objs.count == 0 then (PcnTools.tx "matAll") \
			             else ((PcnTools.tx "done") + " " + (objs.count as string) + " " + (PcnTools.tx "objs"))
		)

		on btnDelMat pressed do
		(
			if selection.count == 0 then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else
			(
				local n = 0
				undo "Pcn Tools" on
				(
					for o in (selection as array) where o.material != undefined do (o.material = undefined; n += 1)
				)
				lbMat.text = (PcnTools.tx "done") + " " + (n as string) + " " + (PcnTools.tx "objs")
			)
		)
	)

	-- ---------- Fim: Limpar cena ----------
	-- primeiro Analisar (so conta), depois Limpar marcados. Helpers e materiais nunca sao tocados
	rollout PcnTools_Cl "Clean Scene" width:290
	(
		-- seguranca: nunca limpa sem a pessoa ter visto a contagem. O 1o clique em Limpar analisa; o 2o limpa
		-- (quem ja sabe o que faz da 2 cliques seguidos)
		local analisado = false

		imgTag icAn "" pos:[10,6] width:22 height:22 style:#bmp_center
		button btnAn "Analyze" pos:[34,4] width:246 height:26 tooltip:"Only counts what can be cleaned and shows the numbers. Nothing is deleted."
		checkbox chkLay "Empty layers" pos:[12,34] width:266 checked:true tooltip:"Layers with nothing inside (layer 0 and the current layer are never deleted)."
		checkbox chkGrp "Empty groups" pos:[12,53] width:266 checked:true tooltip:"Groups whose objects were already deleted."
		checkbox chkEmp "Empty objects (0 faces / 0 splines)" pos:[12,72] width:266 checked:true tooltip:"Meshes with 0 faces and lines with 0 splines (common after importing DWG)."
		checkbox chkZero "Zero-size objects" pos:[12,91] width:266 checked:true tooltip:"Meshes, lines and basic primitives smaller than 1 mm. Particles, Forest, RailClone and other plugins are never touched."
		imgTag icGo "" pos:[10,116] width:22 height:22 style:#bmp_center
		button btnGo "Clean checked" pos:[34,114] width:246 height:26 tooltip:"1st click analyzes and shows the numbers; 2nd click deletes what is checked. Objects come back with Ctrl+Z (deleted layers do not)."
		imgTag icDup "" pos:[10,148] width:22 height:22 style:#bmp_center
		button btnDup "Select duplicates (same place)" pos:[34,146] width:246 height:26 tooltip:"Selects copies sitting in the same place as another object (same box within 1 mm and same number of faces). The original is left out. Check and delete them yourself."
		label lbCl "" pos:[10,176] width:270

		fn applyLang =
		(
			try (btnAn.tooltip = PcnTools.tt "clAn_tt") catch()
			try (chkLay.tooltip = PcnTools.tt "clLay_tt") catch()
			try (chkGrp.tooltip = PcnTools.tt "clGrp_tt") catch()
			try (chkEmp.tooltip = PcnTools.tt "clEmp_tt") catch()
			try (chkZero.tooltip = PcnTools.tt "clZero_tt") catch()
			try (btnGo.tooltip = PcnTools.tt "clGo_tt") catch()
			try (btnDup.tooltip = PcnTools.tt "clDup_tt") catch()
			try (PcnTools_Cl.title = (PcnTools.tx "cl")) catch()
			btnAn.text = PcnTools.tx "clAn"
			chkLay.text = PcnTools.tx "clLay"
			chkGrp.text = PcnTools.tx "clGrp"
			chkEmp.text = PcnTools.tx "clEmp"
			chkZero.text = PcnTools.tx "clZero"
			btnGo.text = PcnTools.tx "clGo"
			btnDup.text = PcnTools.tx "clDup"
			lbCl.text = ""
		)

		fn analisar =
		(
			chkLay.text = (PcnTools.tx "clLay") + "  (" + ((PcnTools.clEmptyLayers()).count as string) + ")"
			chkGrp.text = (PcnTools.tx "clGrp") + "  (" + ((PcnTools.clEmptyGroups()).count as string) + ")"
			chkEmp.text = (PcnTools.tx "clEmp") + "  (" + ((PcnTools.clEmptyObjs()).count as string) + ")"
			chkZero.text = (PcnTools.tx "clZero") + "  (" + ((PcnTools.clZeroObjs()).count as string) + ")"
			analisado = true
			lbCl.text = PcnTools.tx "clConfirm"
		)

		on btnAn pressed do analisar()

		on btnGo pressed do
		(
			if not analisado then analisar()
			else
			(
			analisado = false
			local n = 0
			undo "Pcn Tools" on
			(
				local del = #()
				if chkGrp.checked do join del (PcnTools.clEmptyGroups())
				if chkEmp.checked do join del (PcnTools.clEmptyObjs())
				if chkZero.checked do join del (PcnTools.clZeroObjs())
				del = makeUniqueArray (for o in del where isValidNode o collect o)
				n += del.count
				if del.count > 0 do delete del
			)
			-- layers vazios depois dos objetos (o que esvaziou agora tambem sai)
			if chkLay.checked do for nm in (PcnTools.clEmptyLayers()) do
				if (LayerManager.deleteLayerByName nm) do n += 1
			lbCl.text = if n == 0 then (PcnTools.tx "clNothing") else ((PcnTools.tx "done") + " " + (n as string))
			applyLang()
			lbCl.text = if n == 0 then (PcnTools.tx "clNothing") else ((PcnTools.tx "done") + " " + (n as string))
			)
		)

		-- so seleciona: voce confere e apaga se quiser
		on btnDup pressed do
		(
			local d = PcnTools.clDuplicates()
			undo "Pcn Tools" on (select d)
			lbCl.text = if d.count == 0 then (PcnTools.tx "clDupNone") else ((PcnTools.tx "done") + " " + (d.count as string) + " " + (PcnTools.tx "objs"))
		)
	)

	-- ---------- Fim: Juntar arquivos ----------
	rollout PcnTools_Col "Scene Collector" width:290
	(
		imgTag icMaps "" pos:[10,6] width:22 height:22 style:#bmp_center
		button btnMaps "Collect into \\maps next to the .max" pos:[34,4] width:246 height:26 tooltip:"Copies every file the scene uses into a 'maps' folder next to the saved .max."
		imgTag icOther "" pos:[10,36] width:22 height:22 style:#bmp_center
		button btnOther "Collect into another folder..." pos:[34,34] width:246 height:26 tooltip:"Choose a folder: copies every file the scene uses into folder\\maps, ready to zip and send."
		checkbox chkMax "Also save a copy of the .max there" pos:[12,64] width:266 checked:true tooltip:"Also saves a copy of the .max in the chosen folder, already pointing to the copied files. Your open scene stays the same."
		checkbox chkRel "Relink this scene to the new folder (organize my PC)" pos:[12,83] width:266 checked:false tooltip:"On: your open scene starts using the copied files. Off: your scene keeps the original files; only the copied .max points to the new folder (best for sending to someone)."
		label lbCol "" pos:[10,104] width:270

		fn applyLang =
		(
			try (btnMaps.tooltip = PcnTools.tt "colMapsTip_tt") catch()
			try (btnOther.tooltip = PcnTools.tt "colOtherTip_tt") catch()
			try (chkMax.tooltip = PcnTools.tt "colMaxTip_tt") catch()
			try (PcnTools_Col.title = (PcnTools.tx "col")) catch()
			btnMaps.text = PcnTools.tx "colMaps"
			btnOther.text = PcnTools.tx "colOther"
			chkMax.text = PcnTools.tx "colMax"
			chkRel.text = PcnTools.tx "colRel"
			try (chkRel.tooltip = PcnTools.ttx "colRelTip") catch()
			lbCol.text = ""
		)

		fn report r =
		(
			lbCol.text = (r[1] as string) + " " + (PcnTools.tx "colCopied")
			if r[2].count > 0 do
			(
				format "Pcn Tools - %\n" (PcnTools.tx "colMissing")
				for f in r[2] do format "  %\n" f
				local msg = (PcnTools.tx "colMissing") + "\n"
				for i = 1 to (amin #(20, r[2].count)) do msg += "  " + (filenameFromPath r[2][i]) + "\n"
				if r[2].count > 20 do msg += "  ... (+" + ((r[2].count - 20) as string) + ")  > MAXScript Listener"
				messageBox msg title:"Pcn Tools"
			)
		)

		on btnMaps pressed do
		(
			if maxFilePath == "" then messageBox (PcnTools.tx "colSave") title:"Pcn Tools"
			else
			(
				local r = PcnTools.collectFiles (maxFilePath + "maps")
				if not chkRel.checked do PcnTools.restorePaths r[3]
				report r
			)
		)

		on btnOther pressed do
		(
			local d0 = PcnTools.iniGet "collectDir"
			local d = if d0 != "" and doesFileExist d0 then (getSavePath caption:(PcnTools.tx "pickFolder") initialDir:d0) else (getSavePath caption:(PcnTools.tx "pickFolder"))
			if d != undefined do
			(
				PcnTools.iniSet "collectDir" d
				local r = PcnTools.collectFiles (d + "\\maps")
				report r
				-- copia do .max ja apontando para a pasta nova (a cena aberta continua sendo a mesma)
				if chkMax.checked do
				(
					local nm = if maxFileName == "" then "Untitled.max" else maxFileName
					local dst = d + "\\" + nm
					if doesFileExist dst do dst = d + "\\" + (getFilenameFile nm) + "_" + ((timeStamp()) as string) + ".max"
					try (saveMaxFile dst clearNeedSaveFlag:false useNewFile:false quiet:true) catch()
				)
				-- desligado: a sua cena volta para os arquivos originais (so o .max copiado usa a pasta nova)
				if not chkRel.checked do PcnTools.restorePaths r[3]
			)
		)
	)

	-- ---------- Copiar modificadores ----------
	-- objetivo: instanciar modificadores (um Sweep so em varias linhas: muda um, muda todos)
	-- cada slot guarda o modificador original (ou a pilha inteira); a memoria fica enquanto o Max estiver aberto
	if PcnTools_ModClip == undefined or PcnTools_ModClip.count != 20 do PcnTools_ModClip = for i = 1 to 20 collect #()

	rollout PcnTools_Mods "Copy Modifiers" width:290
	(
		local maxSlots = 20
		local nSlots = 5
		local cBtns = #()
		local eNames = #()
		local pBtns = #()
		local uBtns = #()

		button btnLess "<" pos:[8,4] width:26 height:22 tooltip:"Fewer / more modifier slots."
		label lbCount "5" pos:[38,8] width:24
		button btnMore ">" pos:[62,4] width:26 height:22 tooltip:"Fewer / more modifier slots."
		button btnClear "Clear" pos:[202,4] width:80 height:22 tooltip:"Empties all slots."
		checkbox chkStack "Copy the whole stack" pos:[8,32] width:272 checked:false tooltip:"Copy copies all modifiers of the object instead of only one."
		label lbMods "" pos:[8,52] width:272
		button bC1 "Copy" pos:[8,72] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN1 "" pos:[60,73] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP1 "Paste" pos:[188,72] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU1 "Unique" pos:[236,72] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC2 "Copy" pos:[8,98] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN2 "" pos:[60,99] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP2 "Paste" pos:[188,98] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU2 "Unique" pos:[236,98] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC3 "Copy" pos:[8,124] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN3 "" pos:[60,125] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP3 "Paste" pos:[188,124] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU3 "Unique" pos:[236,124] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC4 "Copy" pos:[8,150] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN4 "" pos:[60,151] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP4 "Paste" pos:[188,150] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU4 "Unique" pos:[236,150] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC5 "Copy" pos:[8,176] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN5 "" pos:[60,177] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP5 "Paste" pos:[188,176] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU5 "Unique" pos:[236,176] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC6 "Copy" pos:[8,202] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN6 "" pos:[60,203] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP6 "Paste" pos:[188,202] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU6 "Unique" pos:[236,202] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC7 "Copy" pos:[8,228] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN7 "" pos:[60,229] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP7 "Paste" pos:[188,228] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU7 "Unique" pos:[236,228] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC8 "Copy" pos:[8,254] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN8 "" pos:[60,255] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP8 "Paste" pos:[188,254] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU8 "Unique" pos:[236,254] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC9 "Copy" pos:[8,280] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN9 "" pos:[60,281] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP9 "Paste" pos:[188,280] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU9 "Unique" pos:[236,280] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC10 "Copy" pos:[8,306] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN10 "" pos:[60,307] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP10 "Paste" pos:[188,306] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU10 "Unique" pos:[236,306] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC11 "Copy" pos:[8,332] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN11 "" pos:[60,333] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP11 "Paste" pos:[188,332] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU11 "Unique" pos:[236,332] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC12 "Copy" pos:[8,358] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN12 "" pos:[60,359] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP12 "Paste" pos:[188,358] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU12 "Unique" pos:[236,358] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC13 "Copy" pos:[8,384] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN13 "" pos:[60,385] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP13 "Paste" pos:[188,384] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU13 "Unique" pos:[236,384] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC14 "Copy" pos:[8,410] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN14 "" pos:[60,411] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP14 "Paste" pos:[188,410] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU14 "Unique" pos:[236,410] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC15 "Copy" pos:[8,436] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN15 "" pos:[60,437] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP15 "Paste" pos:[188,436] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU15 "Unique" pos:[236,436] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC16 "Copy" pos:[8,462] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN16 "" pos:[60,463] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP16 "Paste" pos:[188,462] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU16 "Unique" pos:[236,462] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC17 "Copy" pos:[8,488] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN17 "" pos:[60,489] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP17 "Paste" pos:[188,488] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU17 "Unique" pos:[236,488] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC18 "Copy" pos:[8,514] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN18 "" pos:[60,515] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP18 "Paste" pos:[188,514] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU18 "Unique" pos:[236,514] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC19 "Copy" pos:[8,540] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN19 "" pos:[60,541] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP19 "Paste" pos:[188,540] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU19 "Unique" pos:[236,540] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."
		button bC20 "Copy" pos:[8,566] width:52 height:22 tooltip:"Copies the top modifier of the selected object. With the Modify panel open, copies the modifier clicked in the stack."
		edittext eN20 "" pos:[60,567] width:124 height:20 tooltip:"Type here to rename the modifier (it changes in every instance)."
		button bP20 "Paste" pos:[188,566] width:46 height:22 tooltip:"Pastes as an INSTANCE on the selected objects: change one, all change."
		button bU20 "Unique" pos:[236,566] width:46 height:22 tooltip:"Pastes an independent copy (not linked to the others)."

		fn initArrays =
		(
			cBtns = #(bC1,bC2,bC3,bC4,bC5,bC6,bC7,bC8,bC9,bC10,bC11,bC12,bC13,bC14,bC15,bC16,bC17,bC18,bC19,bC20)
			eNames = #(eN1,eN2,eN3,eN4,eN5,eN6,eN7,eN8,eN9,eN10,eN11,eN12,eN13,eN14,eN15,eN16,eN17,eN18,eN19,eN20)
			pBtns = #(bP1,bP2,bP3,bP4,bP5,bP6,bP7,bP8,bP9,bP10,bP11,bP12,bP13,bP14,bP15,bP16,bP17,bP18,bP19,bP20)
			uBtns = #(bU1,bU2,bU3,bU4,bU5,bU6,bU7,bU8,bU9,bU10,bU11,bU12,bU13,bU14,bU15,bU16,bU17,bU18,bU19,bU20)
		)

		fn slotText i =
		(
			local mods = PcnTools_ModClip[i]
			local t = ""
			for k = 1 to mods.count do t += (if k > 1 then " + " else "") + mods[k].name
			t
		)

		fn refreshRows =
		(
			if cBtns.count == 0 do initArrays()
			for i = 1 to maxSlots do
			(
				local vis = i <= nSlots
				cBtns[i].visible = vis
				eNames[i].visible = vis
				pBtns[i].visible = vis
				uBtns[i].visible = vis
				eNames[i].text = slotText i
				-- pilha inteira: o nome nao e editavel (seriam varios modificadores)
				try (eNames[i].readOnly = (PcnTools_ModClip[i].count > 1)) catch()
			)
			lbCount.text = nSlots as string
		)

		fn setCount n =
		(
			nSlots = amax #(1, amin #(maxSlots, n))
			PcnTools.iniSet "modSlots" (nSlots as string)
			refreshRows()
			PcnTools_Mods.height = 72 + nSlots * 26 + 6
			PcnTools.fitFloater()
		)

		fn applyLang =
		(
			try (btnLess.tooltip = PcnTools.tt "mSlotsTip_tt") catch()
			try (btnMore.tooltip = PcnTools.tt "mSlotsTip_tt") catch()
			try (btnClear.tooltip = PcnTools.tt "mClearTip_tt") catch()
			try (chkStack.tooltip = PcnTools.tt "mStackTip_tt") catch()
			for ctl in #(bC1, bC2, bC3, bC4, bC5, bC6, bC7, bC8, bC9, bC10, bC11, bC12, bC13, bC14, bC15, bC16, bC17, bC18, bC19, bC20) do try (ctl.tooltip = PcnTools.tt "mCopyTip_tt") catch()
			for ctl in #(eN1, eN2, eN3, eN4, eN5, eN6, eN7, eN8, eN9, eN10, eN11, eN12, eN13, eN14, eN15, eN16, eN17, eN18, eN19, eN20) do try (ctl.tooltip = PcnTools.tt "mNameTip_tt") catch()
			for ctl in #(bP1, bP2, bP3, bP4, bP5, bP6, bP7, bP8, bP9, bP10, bP11, bP12, bP13, bP14, bP15, bP16, bP17, bP18, bP19, bP20) do try (ctl.tooltip = PcnTools.tt "mPasteTip_tt") catch()
			for ctl in #(bU1, bU2, bU3, bU4, bU5, bU6, bU7, bU8, bU9, bU10, bU11, bU12, bU13, bU14, bU15, bU16, bU17, bU18, bU19, bU20) do try (ctl.tooltip = PcnTools.tt "mUniqueTip_tt") catch()
			if cBtns.count == 0 do initArrays()
			try (PcnTools_Mods.title = PcnTools.tx "mods") catch()
			btnClear.text = PcnTools.tx "mClear"
			btnRefresh.text = PcnTools.tx "cpRefresh"
			chkStack.text = PcnTools.tx "mStack"
			for i = 1 to maxSlots do
			(
				cBtns[i].text = PcnTools.tx "mCopy"
				pBtns[i].text = PcnTools.tx "mPaste"
				uBtns[i].text = PcnTools.tx "mUnique"
			)
			lbMods.text = ""
		)

		-- com o Modify aberto e um modificador clicado na pilha: copia esse
		-- senao: copia o do topo da pilha (nao precisa abrir o Modify)
		fn copySlot i =
		(
			local o = if selection.count > 0 then selection[1] else undefined
			if o == undefined then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else if o.modifiers.count == 0 then messageBox (PcnTools.tx "mNoMod") title:"Pcn Tools"
			else
			(
				if chkStack.checked then PcnTools_ModClip[i] = for m in o.modifiers collect m
				else
				(
					local m = o.modifiers[1]
					if getCommandPanelTaskMode() == #modify and selection.count == 1 do
					(
						local cur = try (modPanel.getCurrentObject()) catch undefined
						if cur != undefined and superClassOf cur == modifier do m = cur
					)
					PcnTools_ModClip[i] = #(m)
				)
				refreshRows()
				lbMods.text = (PcnTools.tx "mHave") + " " + (slotText i)
			)
		)

		-- inst = true: Colar (instancia, todos ligados) / false: Unico (copia independente)
		fn pasteSlot i inst =
		(
			local mods = PcnTools_ModClip[i]
			if mods.count == 0 then lbMods.text = PcnTools.tx "mEmpty"
			else if selection.count == 0 then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else
			(
				local nOk = 0
				local skip = 0
				undo "Pcn Tools" on
				(
					for o in (selection as array) do
					(
						local added = false
						-- de baixo para cima, para manter a ordem original da pilha
						for k = mods.count to 1 by -1 do
						(
							local m = mods[k]
							if validModifier o m do
							(
								addModifier o (if inst then m else (copy m))
								added = true
							)
						)
						if added then nOk += 1 else skip += 1
					)
				)
				lbMods.text = (PcnTools.tx "done") + " " + (nOk as string) + " " + (PcnTools.tx "objs") + \
				              (if skip > 0 then (", " + (skip as string) + " " + (PcnTools.tx "mSkip")) else "")
			)
		)

		-- renomear no slot muda o nome do modificador de verdade (e de todas as instancias)
		fn renameSlot i t =
		(
			local mods = PcnTools_ModClip[i]
			if mods.count == 1 and t != "" do try (mods[1].name = t) catch()
		)

		on btnLess pressed do setCount (nSlots - 1)
		on btnMore pressed do setCount (nSlots + 1)
		on btnClear pressed do
		(
			PcnTools_ModClip = for i = 1 to maxSlots collect #()
			refreshRows()
			lbMods.text = ""
		)

		on bC1 pressed do copySlot 1
		on bP1 pressed do pasteSlot 1 true
		on bU1 pressed do pasteSlot 1 false
		on eN1 changed t do renameSlot 1 t
		on bC2 pressed do copySlot 2
		on bP2 pressed do pasteSlot 2 true
		on bU2 pressed do pasteSlot 2 false
		on eN2 changed t do renameSlot 2 t
		on bC3 pressed do copySlot 3
		on bP3 pressed do pasteSlot 3 true
		on bU3 pressed do pasteSlot 3 false
		on eN3 changed t do renameSlot 3 t
		on bC4 pressed do copySlot 4
		on bP4 pressed do pasteSlot 4 true
		on bU4 pressed do pasteSlot 4 false
		on eN4 changed t do renameSlot 4 t
		on bC5 pressed do copySlot 5
		on bP5 pressed do pasteSlot 5 true
		on bU5 pressed do pasteSlot 5 false
		on eN5 changed t do renameSlot 5 t
		on bC6 pressed do copySlot 6
		on bP6 pressed do pasteSlot 6 true
		on bU6 pressed do pasteSlot 6 false
		on eN6 changed t do renameSlot 6 t
		on bC7 pressed do copySlot 7
		on bP7 pressed do pasteSlot 7 true
		on bU7 pressed do pasteSlot 7 false
		on eN7 changed t do renameSlot 7 t
		on bC8 pressed do copySlot 8
		on bP8 pressed do pasteSlot 8 true
		on bU8 pressed do pasteSlot 8 false
		on eN8 changed t do renameSlot 8 t
		on bC9 pressed do copySlot 9
		on bP9 pressed do pasteSlot 9 true
		on bU9 pressed do pasteSlot 9 false
		on eN9 changed t do renameSlot 9 t
		on bC10 pressed do copySlot 10
		on bP10 pressed do pasteSlot 10 true
		on bU10 pressed do pasteSlot 10 false
		on eN10 changed t do renameSlot 10 t
		on bC11 pressed do copySlot 11
		on bP11 pressed do pasteSlot 11 true
		on bU11 pressed do pasteSlot 11 false
		on eN11 changed t do renameSlot 11 t
		on bC12 pressed do copySlot 12
		on bP12 pressed do pasteSlot 12 true
		on bU12 pressed do pasteSlot 12 false
		on eN12 changed t do renameSlot 12 t
		on bC13 pressed do copySlot 13
		on bP13 pressed do pasteSlot 13 true
		on bU13 pressed do pasteSlot 13 false
		on eN13 changed t do renameSlot 13 t
		on bC14 pressed do copySlot 14
		on bP14 pressed do pasteSlot 14 true
		on bU14 pressed do pasteSlot 14 false
		on eN14 changed t do renameSlot 14 t
		on bC15 pressed do copySlot 15
		on bP15 pressed do pasteSlot 15 true
		on bU15 pressed do pasteSlot 15 false
		on eN15 changed t do renameSlot 15 t
		on bC16 pressed do copySlot 16
		on bP16 pressed do pasteSlot 16 true
		on bU16 pressed do pasteSlot 16 false
		on eN16 changed t do renameSlot 16 t
		on bC17 pressed do copySlot 17
		on bP17 pressed do pasteSlot 17 true
		on bU17 pressed do pasteSlot 17 false
		on eN17 changed t do renameSlot 17 t
		on bC18 pressed do copySlot 18
		on bP18 pressed do pasteSlot 18 true
		on bU18 pressed do pasteSlot 18 false
		on eN18 changed t do renameSlot 18 t
		on bC19 pressed do copySlot 19
		on bP19 pressed do pasteSlot 19 true
		on bU19 pressed do pasteSlot 19 false
		on eN19 changed t do renameSlot 19 t
		on bC20 pressed do copySlot 20
		on bP20 pressed do pasteSlot 20 true
		on bU20 pressed do pasteSlot 20 false
		on eN20 changed t do renameSlot 20 t
	)

	-- ---------- Selecao e esconder ----------
	rollout PcnTools_Sel "Selection and Hide" width:290
	(
		imgTag icAll "" pos:[10,5] width:22 height:22 style:#bmp_center
		button btnAll "Select all" pos:[31,4] width:113 height:24 tooltip:"Selects all visible, unfrozen objects."
		imgTag icInv "" pos:[148,5] width:22 height:22 style:#bmp_center
		button btnInv "Invert" pos:[169,4] width:111 height:24 tooltip:"Inverts the selection (visible objects only)."
		imgTag icInvH "" pos:[10,33] width:22 height:22 style:#bmp_center
		button btnInvH "Invert + hidden" pos:[31,32] width:113 height:24 tooltip:"Inverts the selection including hidden and frozen objects. Then use Unhide selected to find lost objects."
		imgTag icNone "" pos:[148,33] width:22 height:22 style:#bmp_center
		button btnNone "Select none" pos:[169,32] width:111 height:24 tooltip:"Deselects everything."
		imgTag icHSel "" pos:[10,67] width:22 height:22 style:#bmp_center
		button btnHSel "Hide selected" pos:[31,66] width:113 height:24 tooltip:"Hides the selected objects."
		imgTag icHUns "" pos:[148,67] width:22 height:22 style:#bmp_center
		button btnHUns "Hide unselected" pos:[169,66] width:111 height:24 tooltip:"Hides everything that is not selected."
		imgTag icUSel "" pos:[10,95] width:22 height:22 style:#bmp_center
		button btnUSel "Unhide selected" pos:[31,94] width:113 height:24 tooltip:"Unhides the selected objects and also their layers (that's why right-click Unhide sometimes doesn't work)."
		imgTag icUAll "" pos:[148,95] width:22 height:22 style:#bmp_center
		button btnUAll "Unhide all" pos:[169,94] width:111 height:24 tooltip:"Unhides all objects and their layers."
		imgTag icVis "" pos:[10,128] width:22 height:22 style:#bmp_center
		button btnVis "Everything visible" pos:[34,126] width:246 height:26 tooltip:"Unhides all objects, all layers and all categories (Display panel > Hide by Category)."

		fn applyLang =
		(
			try (btnAll.tooltip = PcnTools.tt "sAllTip_tt") catch()
			try (btnInv.tooltip = PcnTools.tt "sInvTip_tt") catch()
			try (btnInvH.tooltip = PcnTools.tt "sInvHTip_tt") catch()
			try (btnNone.tooltip = PcnTools.tt "sNoneTip_tt") catch()
			try (btnHSel.tooltip = PcnTools.tt "hSelTip_tt") catch()
			try (btnHUns.tooltip = PcnTools.tt "hUnselTip_tt") catch()
			try (btnUSel.tooltip = PcnTools.tt "uSelTip_tt") catch()
			try (btnUAll.tooltip = PcnTools.tt "uAllTip_tt") catch()
			try (PcnTools_Sel.title = PcnTools.tx "sel") catch()
			btnAll.text = PcnTools.tx "sAll"
			btnInv.text = PcnTools.tx "sInv"
			btnInvH.text = PcnTools.tx "sInvH"
			btnNone.text = PcnTools.tx "sNone"
			btnHSel.text = PcnTools.tx "hSel"
			btnHUns.text = PcnTools.tx "hUnsel"
			btnUSel.text = PcnTools.tx "uSel"
			btnUAll.text = PcnTools.tx "uAll"
			btnVis.text = PcnTools.tx "vAll"
			try (btnVis.tooltip = PcnTools.ttx "vTip") catch()
		)

		-- mostra o objeto e tambem o layer dele (e os layers acima): e por isso que o "Unhide" do botao direito as vezes nao funciona
		fn unhideNode o =
		(
			o.isHidden = false
			local l = o.layer
			while l != undefined do
			(
				l.isHidden = false
				l = try (l.getParent()) catch undefined
			)
		)

		-- tudo com Ctrl+Z
		on btnAll pressed do undo "Pcn Tools" on (select (for o in objects where not o.isHidden and not o.isFrozen collect o))
		on btnInv pressed do undo "Pcn Tools" on (select (for o in objects where not o.isSelected and not o.isHidden and not o.isFrozen collect o))
		-- inclui escondidos e congelados (para depois usar "Mostrar selecionados", por exemplo)
		on btnInvH pressed do undo "Pcn Tools" on (select (for o in objects where not o.isSelected collect o))
		on btnNone pressed do undo "Pcn Tools" on (clearSelection())

		on btnHSel pressed do
		(
			if selection.count == 0 then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else undo "Pcn Tools" on (for o in (selection as array) do o.isHidden = true)
		)
		on btnHUns pressed do undo "Pcn Tools" on (for o in objects where not o.isSelected do o.isHidden = true)
		on btnUSel pressed do
		(
			if selection.count == 0 then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else undo "Pcn Tools" on (for o in (selection as array) do unhideNode o)
		)
		on btnUAll pressed do undo "Pcn Tools" on (for o in objects do unhideNode o)

		-- o "tem coisa sumida na cena": objetos, layers e categorias escondidas no painel Display
		on btnVis pressed do
		(
			undo "Pcn Tools" on
			(
				for o in objects do unhideNode o
				for i = 0 to LayerManager.count - 1 do (local l = LayerManager.getLayer i; if l != undefined do l.isHidden = false)
			)
			try (hideByCategory.none()) catch()
			redrawViews()
		)
	)

	-- ---------- Pivo ----------
	-- cubo em 3D desenhado pelo script (sem arquivos de imagem); 27 pontos: cantos, meio das arestas, centro das faces e centro
	-- frente (Y-) em destaque, fundo (Y+) mais apagado; clique no ponto = pivo ali
	rollout PcnTools_Pv "Pivot" width:290 height:228
	(
		local W = 270
		local H = 190
		-- vista em 3/4 (camera na frente-direita, olhando um pouco de cima); a mesma da imagem embutida
		local S = 104.0
		local cx = 135.0
		local cy = 92.0
		local kA = 0.819152
		local kB = 0.573576
		local kC = -0.242404
		local kD = 0.346189
		local kE = 0.906308
		local pts = #()
		local base = undefined
		local hot = 0
		local escolhido = 0
		local corFundo = color 68 68 68
		local useNet = false
		local netBase = undefined
		local sc = 1.0
		local bf = 1.0
		local hotCache = #()

		imgTag imgCube "" pos:[7,1] width:276 height:196 style:#bmp_center tooltip:"Click a point of the cube to move the pivot there."
		-- os dois mais usados, sem precisar clicar no cubo
		imgTag icBase "" pos:[10,200] width:22 height:22 style:#bmp_center
		button btnBase "Base pivot" pos:[31,198] width:113 height:26 tooltip:"Pivot at the center of the base of each selected object."
		imgTag icCenter "" pos:[148,200] width:22 height:22 style:#bmp_center
		button btnCenter "Center pivot" pos:[169,198] width:111 height:26 tooltip:"Pivot at the center of each selected object."

		fn proj x y z =
		(
			local u = x - 0.5
			local v = y - 0.5
			local w = z - 0.5
			[cx + S * (u * kA + v * kB), cy - S * (u * kC + v * kD + w * kE)]
		)
		fn rnd v = (floor (v + 0.5)) as integer

		fn px b p c =
		(
			local x = rnd p.x
			local y = rnd p.y
			if x >= 0 and y >= 0 and x < W and y < H do setPixels b [x, y] #(c)
		)

		fn linha b a z c =
		(
			local d = z - a
			local n = amax #(1, (ceil (amax #(abs d.x, abs d.y))) as integer)
			for i = 0 to n do px b (a + d * (i as float / n)) c
		)

		fn ponto b p r c =
		(
			for dy = -r to r do for dx = -r to r where (dx * dx + dy * dy) <= (r * r) do px b (p + [dx, dy]) c
		)

		fn anel b p r c =
		(
			for dy = -r to r do for dx = -r to r do
			(
				local q = dx * dx + dy * dy
				if q <= (r * r) and q >= ((r - 2) * (r - 2)) do px b (p + [dx, dy]) c
			)
		)

		fn makePts =
		(
			pts = #()
			for x in #(0.0, 0.5, 1.0) do for y in #(0.0, 0.5, 1.0) do for z in #(0.0, 0.5, 1.0) do append pts #(proj x y z, x, y, z)
		)

		-- reserva: desenho simples, se o .NET nao conseguir montar a imagem
		fn buildBaseSimples =
		(
			base = bitmap W H color:corFundo
			local fraco = color 110 115 125
			local forte = color 220 225 232
			local cs = #([0,0,0],[1,0,0],[0,1,0],[1,1,0],[0,0,1],[1,0,1],[0,1,1],[1,1,1])
			for i = 1 to 8 do for j = i + 1 to 8 do
			(
				local a = cs[i]
				local b = cs[j]
				local dif = 0
				if a.x != b.x do dif += 1
				if a.y != b.y do dif += 1
				if a.z != b.z do dif += 1
				if dif == 1 do
				(
					local escondida = (a == [0,1,0] or b == [0,1,0])
					linha base (proj a.x a.y a.z) (proj b.x b.y b.z) (if escondida then fraco else forte)
				)
			)
			for p in pts do
			(
				local vis = p[2] == 1.0 or p[3] == 0.0 or p[4] == 1.0
				ponto base p[1] (if vis then 4 else 3) (if vis then (color 240 243 248) else (color 140 146 156))
			)
		)

		fn netCor c = (dotNetClass "System.Drawing.Color").FromArgb 255 (c.r as integer) (c.g as integer) (c.b as integer)

		fn netParaMax nb nome =
		(
			local d = (getDir #temp) + "\\Pcn_Tools\\"
			makeDir d all:true
			local f = d + nome
			local fmt = (dotNetClass "System.Drawing.Imaging.ImageFormat").Png
			nb.Save f fmt
			local b0 = openBitmap f
			local b = copy b0
			close b0
			b
		)

		-- imagem bonita: PNG embutido, redimensionado para a escala da tela (125%, 150%...)
		fn buildBaseNet =
		(
			local bytes = (dotNetClass "System.Convert").FromBase64String PcnTools_CubeB64
			if classOf bytes == Array do bytes = dotNet.ValueToDotNetObject bytes (dotNetClass "System.Byte[]")
			local ms = dotNetObject "System.IO.MemoryStream" bytes
			local src = dotNetObject "System.Drawing.Bitmap" ms
			local bw = rnd (W * bf)
			local bh = rnd (H * bf)
			netBase = dotNetObject "System.Drawing.Bitmap" bw bh
			local g = (dotNetClass "System.Drawing.Graphics").FromImage netBase
			g.Clear (netCor (PcnTools_gainCor corFundo))
			g.InterpolationMode = (dotNetClass "System.Drawing.Drawing2D.InterpolationMode").HighQualityBicubic
			local ia = PcnTools_gainAttr()
			if ia == undefined then g.DrawImage src (dotNetObject "System.Drawing.Rectangle" 0 0 bw bh)
			else g.DrawImage src (dotNetObject "System.Drawing.Rectangle" 0 0 bw bh) 0 0 src.Width src.Height (dotNetClass "System.Drawing.GraphicsUnit").Pixel ia
			g.Dispose()
			src.Dispose()
			ms.Dispose()
			base = netParaMax netBase ("pv_base2_" + (bw as string) + "_" + (corFundo.r as integer) as string + ".png")
		)

		-- ponto aceso (azul, com brilho); feito na primeira vez e guardado
		fn hotBmp i =
		(
			if hotCache[i] == undefined do
			(
				local nb = dotNetObject "System.Drawing.Bitmap" netBase
				local g = (dotNetClass "System.Drawing.Graphics").FromImage nb
				g.SmoothingMode = (dotNetClass "System.Drawing.Drawing2D.SmoothingMode").AntiAlias
				local corC = dotNetClass "System.Drawing.Color"
				local p = pts[i][1] * bf
				local r1 = 13.0 * bf
				local r2 = 8.5 * bf
				local r3 = 4.5 * bf
				local br1 = dotNetObject "System.Drawing.SolidBrush" (corC.FromArgb 80 255 210 60)
				g.FillEllipse br1 (p.x - r1) (p.y - r1) (r1 * 2) (r1 * 2)
				local pen = dotNetObject "System.Drawing.Pen" (corC.FromArgb 255 255 210 60) (2.0 * bf)
				g.DrawEllipse pen (p.x - r2) (p.y - r2) (r2 * 2) (r2 * 2)
				local br2 = dotNetObject "System.Drawing.SolidBrush" (corC.FromArgb 255 255 210 60)
				g.FillEllipse br2 (p.x - r3) (p.y - r3) (r3 * 2) (r3 * 2)
				g.Dispose()
				hotCache[i] = netParaMax nb ("pv_hot_" + (i as string) + "_" + (nb.Width as string) + ".png")
				nb.Dispose()
			)
			hotCache[i]
		)

		fn nearest p =
		(
			local best = 0
			local bd = 14.0
			for i = 1 to pts.count do
			(
				local d = distance p pts[i][1]
				if d < bd do (bd = d; best = i)
			)
			best
		)

		-- sem o mouse em cima, fica aceso o ultimo ponto usado (assim funciona mesmo onde o Max nao avisa o movimento do mouse)
		fn showHot i =
		(
			if i == 0 do i = escolhido
			if i != hot do
			(
				hot = i
				if i == 0 then imgCube.bitmap = base
				else if useNet then
				(
					local b = undefined
					try (b = hotBmp i) catch (format "Pcn Tools (cube hover): %\n" (getCurrentException()))
					if b == undefined do
					(
						-- reserva: anel simples desenhado direto no bitmap do Max
						b = copy base
						anel b (pts[i][1] * bf) 9 (color 255 210 60)
						ponto b (pts[i][1] * bf) 4 (color 255 210 60)
					)
					imgCube.bitmap = b
				)
				else
				(
					local b = copy base
					anel b pts[i][1] 9 (color 255 210 60)
					ponto b pts[i][1] 4 (color 255 210 60)
					imgCube.bitmap = b
				)
			)
		)

		fn applyLang =
		(
			try (btnBase.tooltip = PcnTools.tt "pvBaseTip_tt") catch()
			try (btnCenter.tooltip = PcnTools.tt "pvCenterTip_tt") catch()
			try (PcnTools_Pv.title = PcnTools.tx "pv") catch()
			try (imgCube.tooltip = PcnTools.ttx "pvTip") catch()
			btnBase.text = PcnTools.tx "pvBase"
			btnCenter.text = PcnTools.tx "pvCenter"
		)

		-- cada objeto selecionado usa a propria caixa, no sistema dele (funciona com objeto girado)
		fn setPivot fx fy fz =
		(
			if selection.count == 0 then messageBox (PcnTools.tx "noSel") title:"Pcn Tools"
			else undo "Pcn Tools" on
			(
				for o in (selection as array) do
				(
					local bb = nodeGetBoundingBox o o.transform
					local a = bb[1]
					local b = bb[2]
					local pLocal = [a.x + (b.x - a.x) * fx, a.y + (b.y - a.y) * fy, a.z + (b.z - a.z) * fz]
					o.pivot = pLocal * o.transform
				)
			)
		)

		fn acharPonto fx fy fz =
		(
			local r = 0
			for i = 1 to pts.count where pts[i][2] == fx and pts[i][3] == fy and pts[i][4] == fz do r = i
			r
		)

		fn escolher i =
		(
			if selection.count == 0 do return ok
			escolhido = i
			hot = -1
			showHot i
		)

		on btnBase pressed do (setPivot 0.5 0.5 0.0; escolher (acharPonto 0.5 0.5 0.0))
		on btnCenter pressed do (setPivot 0.5 0.5 0.5; escolher (acharPonto 0.5 0.5 0.5))
		on imgCube mousemove pos flags do showHot (nearest (pos - [3, 3]))
		on imgCube mouseout do showHot 0
		on imgCube lbuttondown pos flags do
		(
			local i = nearest (pos - [3, 3])
			if i > 0 do
			(
				setPivot pts[i][2] pts[i][3] pts[i][4]
				escolher i
			)
		)
		on PcnTools_Pv open do
		(
			corFundo = PcnTools_uiBg()
			sc = PcnTools_uiScale()
			bf = PcnTools_bmpScale()
			hotCache = for i = 1 to 27 collect undefined
			makePts()
			useNet = false
			try (buildBaseNet(); useNet = true) catch (format "Pcn Tools (cube): %\n" (getCurrentException()))
			if not useNet do buildBaseSimples()
			hot = 0
			imgCube.bitmap = base
		)
	)

	-- ---------- Sobre ----------
	rollout PcnTools_About "About" width:290 height:70
	(
		-- tudo na mesma coluna (x = 12)
		label lbCopy "© Paulo Casa Nova." pos:[12,8] width:266 height:16
		label lbRights "All rights reserved." pos:[12,26] width:266 height:16
		hyperLink lnkLinkedin "linkedin.com/in/paulocasanova" pos:[12,46] width:266 height:16 address:"https://www.linkedin.com/in/paulocasanova/" color:(color 120 170 255) hoverColor:(color 170 210 255) visitedColor:(color 120 170 255)

		fn applyLang =
		(
			try (PcnTools_About.title = PcnTools.tx "about") catch()
			lbCopy.text = "© " + ((getLocalTime())[1] as string) + " Paulo Casa Nova."
			lbRights.text = PcnTools.tx "rights"
		)
	)

	-- ---------- janela ----------
	PcnTools_Flt = newRolloutFloater ("Pcn Tools " + PcnTools.version) ((302 * PcnTools_uiScale()) as integer) 400
	addRollout PcnTools_Lang PcnTools_Flt
	addRollout PcnTools_Imp PcnTools_Flt
	addRollout PcnTools_Rl PcnTools_Flt
	addRollout PcnTools_Grid PcnTools_Flt
	addRollout PcnTools_Cp PcnTools_Flt
	addRollout PcnTools_Tx PcnTools_Flt
	addRollout PcnTools_Wire PcnTools_Flt
	addRollout PcnTools_Mat PcnTools_Flt
	addRollout PcnTools_Cl PcnTools_Flt
	addRollout PcnTools_Mods PcnTools_Flt
	addRollout PcnTools_ModSel PcnTools_Flt
	addRollout PcnTools_Sel PcnTools_Flt
	addRollout PcnTools_Pv PcnTools_Flt
	addRollout PcnTools_Col PcnTools_Flt
	addRollout PcnTools_About PcnTools_Flt
	PcnTools.applyAll()
	local nMods = (PcnTools.iniGet "modSlots") as integer
	PcnTools_Mods.setCount (if nMods == undefined then 5 else nMods)
	local nCp = (PcnTools.iniGet "cpSlots") as integer
	PcnTools_Cp.setCount (if nCp == undefined then 1 else nCp)
)

-- abre o painel ao rodar ou arrastar o arquivo
macros.run "Pcn" "Pcn_Tools"
