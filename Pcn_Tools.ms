-- ============================================================
-- Pcn Tools  -  1.5.0  (dec/2026)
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
	-- grupo ou bloco de CAD (LinkComposite) sem nada dentro, contando grupo/bloco vazio dentro de outro
	global PcnTools_isEmptyHead
	fn PcnTools_isEmptyHead o = (isGroupHead o or classOf o == LinkComposite) and \
		(for c in o.children where not (PcnTools_isEmptyHead c) collect c).count == 0
	try (closeRolloutFloater PcnTools_Flt) catch()

	struct PcnToolsS
	(
		version = "1.5.0",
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
		       "dUS", "dBR", "dES", "dIT", "dRU", "dwgTip", "cpRefresh", "ciBtn", "ciSel", "ciNone", "ciNothing", "ciNothingMsg", "ciAsk", "ciDone"),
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
		       "Clean Scene", "Analyze", "Clean checked", "Empty layers", "Empty groups and blocks", \
		       "Empty objects (0 faces / 0 splines)", "Zero-size objects", "Select duplicates (same place)", \
		       "No duplicates found.", "Nothing to clean.", \
		       "Recommended. Viewport textures at 2048/4096 make the scene heavy: slow to save and open, and it may even crash. With this on, the size goes back to 128 every time you save.", "Preview thumbnail", "Grid from selection", "Mark a grid in the list, then use the buttons below. 2 clicks also make it the active grid.", "Click a point of the cube to move the pivot there. Each selected object uses its own box (works with rotated objects).", "Base pivot", "Center pivot", "Check the numbers above. Click Clean again to delete.", "Relink this scene to the new folder (organize my PC)", \
		       "On: your open scene starts using the copied files. Off: your scene keeps the original files; only the copied .max points to the new folder (best for sending to someone).", "Select grid", "Use as grid", \
		       "First time only: the 3ds Max import window will open now.\n\nTo keep the color of each CAD line, set\n\"Derive AutoCAD Primitives by\" = \"Entity, Blocks as Node Hierarchy\"\nand click OK.\n\nFrom now on Paste from CAD uses this setting without any window, for any CAD program.", \
		       "English - so everyone around the world can understand.", "Thanks to my Brazilian friends who tested and helped with this project: Igor Mattioli, Felipe Junqueira, Lucas Krueger and Vinicius Nogueira. And to Nereu Felzke and Juliano Salazar, who have helped me since my start in 3D.", "For my friends in Latin America.", "In honor of my friend Francesco Gaiba.", "In honor of my friend Andrey Tikhoshkov.", "This DWG may be newer than this 3ds Max can read. In your CAD, use Save As and pick an older DWG version (AutoCAD 2013 or 2010), then import again.", "Refresh", "Clean Import (UVs, Multi/Sub, IDs)", "Selected only", "Nothing to check: select Editable Poly / Editable Mesh objects.", "Clean Import: nothing to clean.", "Nothing to clean.\n\nSkipped: {skip} objects (with modifiers, unknown maps or not Editable Poly / Mesh).", "Clean Import found:\n\n- {ch} unused map channels on {chObj} objects\n- {slots} unused Multi/Sub slots in {mats} materials\n- {faces} faces with an invalid Material ID\n\nSkipped: {skip} objects (with modifiers, unknown maps or not Editable Poly / Mesh).\n\nChannel 1 and vertex color are never removed. Material IDs keep their numbers and nothing changes on screen.\n\nClean now? (Ctrl+Z undoes it)", "Cleaned: {ch} channels, {slots} slots, {faces} IDs"),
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
		       "Limpar Cena", "Analisar", "Limpar marcados", "Layers vazios", "Grupos e blocos vazios", \
		       "Objetos vazios (0 faces / 0 splines)", "Objetos de tamanho zero", "Selecionar duplicados (mesmo lugar)", \
		       "Nenhum duplicado encontrado.", "Nada para limpar.", \
		       "Recomendado. Textura na viewport em 2048/4096 deixa a cena pesada: demora para salvar e abrir, e pode até travar. Com isto ligado, o tamanho volta para 128 sempre que você salvar.", "Miniatura (preview)", "Grid da seleção", "Marque uma grid na lista e use os botões abaixo. 2 cliques também passam a usar a grid.", "Clique num ponto do cubo para levar o pivô até ele. Cada objeto selecionado usa a própria caixa (funciona com objeto girado).", "Pivô na base", "Pivô no centro", "Confira os números acima. Clique em Limpar de novo para apagar.", "Relinkar esta cena para a pasta nova (organizar meu PC)", \
		       "Ligado: a cena aberta passa a usar os arquivos copiados. Desligado: sua cena continua nos arquivos originais; só o .max copiado aponta para a pasta nova (melhor para enviar para alguém).", "Selecionar grid", "Usar como grid", \
		       "Só na primeira vez: a janela de importação do 3ds Max vai abrir agora.\n\nPara manter a cor de cada linha do CAD, escolha\n\"Derive AutoCAD Primitives by\" = \"Entity, Blocks as Node Hierarchy\"\ne clique em OK.\n\nDaqui para frente o Paste from CAD usa essa opção sem janela nenhuma, para qualquer programa de CAD.", \
		       "Inglês - para o mundo inteiro entender.", "Obrigado aos amigos brasileiros que testaram e ajudaram neste projeto: Igor Mattioli, Felipe Junqueira, Lucas Krueger e Vinicius Nogueira. E a Nereu Felzke e Juliano Salazar, que me ajudam desde o meu início no 3D.", "Para meus amigos da América Latina.", "Homenagem ao meu amigo Francesco Gaiba.", "Homenagem ao meu amigo Andrey Tikhoshkov.", "Este DWG pode ser mais novo do que este 3ds Max consegue ler. No seu CAD, use Salvar como e escolha uma versão mais antiga do DWG (AutoCAD 2013 ou 2010) e importe de novo.", "Atualizar", "Limpar importação (UVs, Multi/Sub, IDs)", "Só selecionados", "Nada para verificar: selecione objetos Editable Poly / Editable Mesh.", "Limpar importação: nada para limpar.", "Nada para limpar.\n\nPulados: {skip} objetos (com modificadores, mapas desconhecidos ou que não são Editable Poly / Mesh).", "Limpar importação encontrou:\n\n- {ch} canais de mapa sem uso em {chObj} objetos\n- {slots} slots de Multi/Sub sem uso em {mats} materiais\n- {faces} faces com Material ID inválido\n\nPulados: {skip} objetos (com modificadores, mapas desconhecidos ou que não são Editable Poly / Mesh).\n\nO canal 1 e a cor de vértice nunca são apagados. Os Material IDs mantêm os números e nada muda na tela.\n\nLimpar agora? (Ctrl+Z desfaz)", "Limpo: {ch} canais, {slots} slots, {faces} IDs"),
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
		       "Limpiar Escena", "Analizar", "Limpiar marcados", "Capas vacías", "Grupos y bloques vacíos", \
		       "Objetos vacíos (0 caras / 0 splines)", "Objetos de tamaño cero", "Seleccionar duplicados (mismo lugar)", \
		       "No se encontraron duplicados.", "Nada que limpiar.", \
		       "Recomendado. Las texturas del visor en 2048/4096 hacen la escena pesada: tarda en guardar y abrir, y hasta puede colgarse. Con esto activado, el tamaño vuelve a 128 cada vez que guardas.", "Miniatura (vista previa)", "Rejilla de selección", "Marque una rejilla en la lista y use los botones de abajo. 2 clics también la convierten en la rejilla activa.", "Haga clic en un punto del cubo para llevar el pivote allí. Cada objeto seleccionado usa su propia caja (funciona con objetos girados).", "Pivote en la base", "Pivote al centro", "Revise los números de arriba. Haga clic en Limpiar de nuevo para borrar.", "Revincular esta escena a la carpeta nueva (organizar mi PC)", \
		       "Activado: la escena abierta pasa a usar los archivos copiados. Desactivado: su escena sigue con los archivos originales; solo el .max copiado apunta a la carpeta nueva (mejor para enviar a alguien).", "Selec. rejilla", "Usar como rejilla", \
		       "Solo la primera vez: ahora se abrirá la ventana de importación de 3ds Max.\n\nPara mantener el color de cada línea del CAD, elija\n\"Derive AutoCAD Primitives by\" = \"Entity, Blocks as Node Hierarchy\"\ny haga clic en OK.\n\nDesde ahora Paste from CAD usa esta opción sin ninguna ventana, para cualquier programa de CAD.", \
		       "Inglés - para que todo el mundo entienda.", "Gracias a mis amigos brasileños que probaron y ayudaron en este proyecto: Igor Mattioli, Felipe Junqueira, Lucas Krueger y Vinicius Nogueira. Y a Nereu Felzke y Juliano Salazar, que me ayudan desde mis inicios en el 3D.", "Para mis amigos de Latinoamérica.", "Homenaje a mi amigo Francesco Gaiba.", "Homenaje a mi amigo Andrey Tikhoshkov.", "Este DWG puede ser más nuevo de lo que este 3ds Max puede leer. En tu CAD, usa Guardar como y elige una versión más antigua del DWG (AutoCAD 2013 o 2010), y vuelve a importar.", "Actualizar", "Limpiar importación (UVs, Multi/Sub, IDs)", "Solo seleccionados", "Nada que revisar: seleccione objetos Editable Poly / Editable Mesh.", "Limpiar importación: nada que limpiar.", "Nada que limpiar.\n\nOmitidos: {skip} objetos (con modificadores, mapas desconocidos o que no son Editable Poly / Mesh).", "Limpiar importación encontró:\n\n- {ch} canales de mapa sin uso en {chObj} objetos\n- {slots} slots de Multi/Sub sin uso en {mats} materiales\n- {faces} caras con Material ID inválido\n\nOmitidos: {skip} objetos (con modificadores, mapas desconocidos o que no son Editable Poly / Mesh).\n\nEl canal 1 y el color de vértice nunca se borran. Los Material IDs mantienen sus números y nada cambia en pantalla.\n\n¿Limpiar ahora? (Ctrl+Z lo deshace)", "Limpio: {ch} canales, {slots} slots, {faces} IDs"),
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
		       "Gruppi e blocchi vuoti", \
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
		       "Inglese - perché tutto il mondo possa capire.", "Grazie ai miei amici brasiliani che hanno testato e aiutato in questo progetto: Igor Mattioli, Felipe Junqueira, Lucas Krueger e Vinicius Nogueira. E a Nereu Felzke e Juliano Salazar, che mi aiutano dai miei inizi nel 3D.", "Per i miei amici dell'America Latina.", "Omaggio al mio amico Francesco Gaiba.", "Omaggio al mio amico Andrey Tikhoshkov.", "Questo DWG potrebbe essere più recente di quanto questo 3ds Max riesca a leggere. Nel tuo CAD usa Salva con nome e scegli una versione DWG più vecchia (AutoCAD 2013 o 2010), poi importa di nuovo.", "Aggiorna", "Pulisci importazione (UV, Multi/Sub, ID)", "Solo selezionati", "Niente da controllare: seleziona oggetti Editable Poly / Editable Mesh.", "Pulisci importazione: niente da pulire.", "Niente da pulire.\n\nSaltati: {skip} oggetti (con modificatori, mappe sconosciute o non Editable Poly / Mesh).", "Pulisci importazione ha trovato:\n\n- {ch} canali di mappa inutilizzati su {chObj} oggetti\n- {slots} slot Multi/Sub inutilizzati in {mats} materiali\n- {faces} facce con Material ID non valido\n\nSaltati: {skip} oggetti (con modificatori, mappe sconosciute o non Editable Poly / Mesh).\n\nIl canale 1 e il colore vertice non vengono mai rimossi. I Material ID mantengono i numeri e sullo schermo non cambia nulla.\n\nPulire ora? (Ctrl+Z annulla)", "Pulito: {ch} canali, {slots} slot, {faces} ID"),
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
		       "Пустые группы и блоки", \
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
		       "Английский - чтобы понимал весь мир.", "Спасибо бразильским друзьям, которые тестировали и помогали в этом проекте: Igor Mattioli, Felipe Junqueira, Lucas Krueger и Vinicius Nogueira. И Nereu Felzke и Juliano Salazar, которые помогают мне с самого начала в 3D.", "Для моих друзей из Латинской Америки.", "В честь моего друга Francesco Gaiba.", "В честь моего друга Andrey Tikhoshkov.", "Этот DWG может быть новее, чем умеет читать этот 3ds Max. В вашей CAD-программе выберите «Сохранить как» и более старую версию DWG (AutoCAD 2013 или 2010), затем импортируйте снова.", "Обновить", "Очистить импорт (UV, Multi/Sub, ID)", "Только выделенные", "Нечего проверять: выделите объекты Editable Poly / Editable Mesh.", "Очистка импорта: нечего очищать.", "Нечего очищать.\n\nПропущено: {skip} объектов (с модификаторами, неизвестными картами или не Editable Poly / Mesh).", "Очистка импорта нашла:\n\n- неиспользуемых каналов карт: {ch} (в объектах: {chObj})\n- неиспользуемых слотов Multi/Sub: {slots} (в материалах: {mats})\n- граней с неверным Material ID: {faces}\n\nПропущено: {skip} объектов (с модификаторами, неизвестными картами или не Editable Poly / Mesh).\n\nКанал 1 и цвет вершин никогда не удаляются. Material ID сохраняют номера, на экране ничего не меняется.\n\nОчистить сейчас? (Ctrl+Z отменяет)", "Очищено: каналов {ch}, слотов {slots}, ID {faces}"),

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
			try (PcnTools_Lang.mark()) catch (format "Pcn Tools (PcnTools_Lang): %\n" (getCurrentException()))
			try (PcnTools_Imp.applyLang()) catch (format "Pcn Tools (PcnTools_Imp): %\n" (getCurrentException()))
			try (PcnTools_Grid.applyLang()) catch (format "Pcn Tools (PcnTools_Grid): %\n" (getCurrentException()))
			try (PcnTools_Wire.applyLang()) catch (format "Pcn Tools (PcnTools_Wire): %\n" (getCurrentException()))
			try (PcnTools_Mods.applyLang()) catch (format "Pcn Tools (PcnTools_Mods): %\n" (getCurrentException()))
			try (PcnTools_ModSel.applyLang()) catch (format "Pcn Tools (PcnTools_ModSel): %\n" (getCurrentException()))
			try (PcnTools_Mat.applyLang()) catch (format "Pcn Tools (PcnTools_Mat): %\n" (getCurrentException()))
			try (PcnTools_Cp.applyLang()) catch (format "Pcn Tools (PcnTools_Cp): %\n" (getCurrentException()))
			try (PcnTools_Rl.applyLang()) catch (format "Pcn Tools (PcnTools_Rl): %\n" (getCurrentException()))
			try (PcnTools_Tx.applyLang()) catch (format "Pcn Tools (PcnTools_Tx): %\n" (getCurrentException()))
			try (PcnTools_Col.applyLang()) catch (format "Pcn Tools (PcnTools_Col): %\n" (getCurrentException()))
			try (PcnTools_Cl.applyLang()) catch (format "Pcn Tools (PcnTools_Cl): %\n" (getCurrentException()))
			try (PcnTools_Sel.applyLang()) catch (format "Pcn Tools (PcnTools_Sel): %\n" (getCurrentException()))
			try (PcnTools_Pv.applyLang()) catch (format "Pcn Tools (PcnTools_Pv): %\n" (getCurrentException()))
			try (PcnTools_About.applyLang()) catch (format "Pcn Tools (PcnTools_About): %\n" (getCurrentException()))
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

				-- pais de bloco que ficaram vazios (inclusive bloco dentro de bloco)
				local todos = #()
				for b in blocks where isValidNode b do
				(
					local p = b
					while p != undefined and classOf p == LinkComposite do
					(
						appendIfUnique todos p
						p = p.parent
					)
				)
				local vazios = for b in todos where PcnTools_isEmptyHead b collect b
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

		-- ---------- Clean Import: canais de UV sem uso, slots de Multi/Sub sem uso, Material IDs invalidos ----------
		-- So mexe em Editable Poly / Editable Mesh SEM modificadores (com modificador nao da para saber o resultado final).
		fn ciCanEdit o = isValidNode o and not (isGroupHead o) and o.modifiers.count == 0 and \
		                 (classOf o.baseObject == Editable_Poly or classOf o.baseObject == Editable_mesh),
		fn ciIsPoly o = classOf o.baseObject == Editable_Poly,
		-- mapas que nao usam canal de UV (cor, mistura, triplanar...)
		fn ciChanFree t = (findItem #("falloff", "compositetexturemap", "mix", "color_correction", "colorcorrection", "output", \
		                   "rgb_multiply", "rgb_tint", "mask", "normal_bump", "vraycolor", "coronacolor", "coronaao", "vraydirt", \
		                   "coronaroundedges", "vrayedgestex", "coronatriplanar", "vraytriplanartex", "coronamix", "coronamultimap", \
		                   "vraymultisubtex", "multisubmap", "vraynormalmap", "coronanormal", "coronabumpconverter", "coronacolorcorrect", \
		                   "vraycompositetex", "coronaraswitch", "vraycolor2bump", "colormap", "rgbmultiply") (toLower ((classOf t) as string))) > 0,
		fn ciChanOf t =
		(
			local c = undefined
			try (c = t.coords.mapChannel) catch()
			if c == undefined do try (c = t.mapChannel) catch()
			if c == undefined do try (c = t.uvwChannel) catch()
			if c == undefined do try (c = t.uvChannel) catch()
			c
		),
		-- mapa OSL: o canal fica num parametro com nome livre (UVSet, UVWChannel...). Devolve os canais achados
		fn ciOslChans t =
		(
			local res = #()
			for p in (getPropNames t) do
			(
				local nm = toLower (p as string)
				if (matchPattern nm pattern:"*uv*set*") or (matchPattern nm pattern:"*uv*channel*") or (matchPattern nm pattern:"*mapchannel*") do
				(
					local v = try (getProperty t p) catch undefined
					if classOf v == Integer do appendIfUnique res v
				)
			)
			res
		),
		-- percorre o material: junta os canais usados; unk[1] = true se achar mapa que o script nao conhece
		fn ciScanMat m chans unk =
		(
			if m != undefined do
			(
				if superclassOf m == textureMap then
				(
					if (toLower ((classOf m) as string)) == "oslmap" then
					(
						local cs = ciOslChans m
						if cs.count == 0 then unk[1] = true
						else for c in cs do appendIfUnique chans c
					)
					else
					(
						local c = ciChanOf m
						if c != undefined then appendIfUnique chans c
						else if not (ciChanFree m) do unk[1] = true
					)
					for i = 1 to (try (getNumSubTexmaps m) catch 0) do ciScanMat (getSubTexmap m i) chans unk
				)
				else
				(
					try (for i = 1 to getNumSubMtls m do ciScanMat (getSubMtl m i) chans unk) catch (unk[1] = true)
					try (for i = 1 to getNumSubTexmaps m do ciScanMat (getSubTexmap m i) chans unk) catch (unk[1] = true)
				)
			)
			ok
		),
		-- o material tem outro Multi/Sub dentro, ou mapa que escolhe pela ID da face? Entao trocar a ID mudaria o visual
		fn ciByID m top:true =
		(
			local r = false
			if m != undefined do
			(
				if (not top and classOf m == Multimaterial) or \
				   (findItem #("coronamultimap", "vraymultisubtex", "multisubmap") (toLower ((classOf m) as string))) > 0 then r = true
				else
				(
					if superclassOf m != textureMap do
						for i = 1 to getNumSubMtls m while not r do r = ciByID (getSubMtl m i) top:false
					for i = 1 to getNumSubTexmaps m while not r do r = ciByID (getSubTexmap m i) top:false
				)
			)
			r
		),
		-- le as Material IDs da malha: #(lista de IDs, lista das faces (bitarray) de cada ID)
		fn ciFaceIDs o =
		(
			local ids = #()
			local faces = #()
			local poly = ciIsPoly o
			local nf = if poly then polyop.getNumFaces o else getNumFaces o
			for f = 1 to nf do
			(
				local id = if poly then polyop.getFaceMatID o f else getFaceMatID o f
				local k = findItem ids id
				if k == 0 do (append ids id; append faces #{}; k = ids.count)
				faces[k][f] = true
			)
			#(ids, faces)
		),
		-- Multi/Sub com slots 1, 2, 3... sem pular numero (so nesse caso o Max "da a volta" nas IDs maiores)
		fn ciContig mm =
		(
			local r = mm.numsubs > 0
			for i = 1 to mm.numsubs while r do if mm.materialIDList[i] != i do r = false
			r
		),
		-- slot que o Max JA mostra para uma ID maior que a quantidade de slots
		fn ciWrap id n = ((mod (id - 1) n) as integer) + 1,
		-- doIt = false so conta (analise); true limpa (com Ctrl+Z)
		-- instancias dividem a mesma malha: sao tratadas juntas, olhando o material de todas (mesmo as nao selecionadas).
		-- a malha e trocada por uma copia ja limpa: o Max nao desfaz a remocao de canais feita direto na malha, mas desfaz a troca
		-- resultado: #(canais, objetos com canais, slots, materiais, faces, objetos pulados, objetos com mapa desconhecido)
		fn ciRun objs doIt =
		(
			local skip = 0
			local nCh = 0
			local nChObj = 0
			local nFaces = 0
			local nSlots = 0
			local nMats = 0
			local skipMaps = 0
			local mmList = #()

			-- marca os objetos pedidos e junta todos os objetos da cena que dividem a mesma malha
			local pedidos = #{}
			for o in objs where isValidNode o do (if ciCanEdit o then pedidos[o.inode.handle] = true else skip += 1)
			fn cmpH a b = if a[1] < b[1] then -1 else if a[1] > b[1] then 1 else 0
			local todos = for o in objects where (classOf o.baseObject == Editable_Poly or classOf o.baseObject == Editable_mesh) \
			              collect #(getHandleByAnim o.baseObject, o)
			qsort todos cmpH
			local grupos = #()
			local grupoDe = #()
			for i = 1 to todos.count do
			(
				if i == 1 or todos[i][1] != todos[i - 1][1] do append grupos #()
				append grupos[grupos.count] todos[i][2]
				grupoDe[todos[i][2].inode.handle] = grupos.count
			)
			local infoIDs = for g in grupos collect undefined
			local corrigido = for g in grupos collect false
			-- cada material e lido uma vez so
			local mats = #()
			local matChans = #()
			local matUnk = #()

			undo "Pcn Tools - Clean Import" doIt
			(
				for g = 1 to grupos.count do
				(
					local nos = grupos[g]
					local nPed = (for o in nos where pedidos[o.inode.handle] collect o).count
					local podeMexer = nPed > 0
					-- alguma instancia ou referencia com modificador: nao mexe na malha que ela usa
					for o in nos while podeMexer do if not (ciCanEdit o) do (podeMexer = false; skip += nPed)
					if podeMexer do
					(
						for o in nos where classOf o.material == Multimaterial do appendIfUnique mmList o.material

						-- 1. Material IDs invalidos: so se todas as instancias mostram a mesma coisa depois da troca
						local mm = nos[1].material
						local n = 0
						local trocas = #()
						local okIDs = classOf mm == Multimaterial
						if okIDs do n = mm.numsubs
						for o in nos while okIDs do
							if classOf o.material != Multimaterial or o.material.numsubs != n or not (ciContig o.material) do okIDs = false
						if okIDs do
						(
							infoIDs[g] = ciFaceIDs nos[1]
							for k = 1 to infoIDs[g][1].count where infoIDs[g][1][k] > n do append trocas #(ciWrap infoIDs[g][1][k] n, infoIDs[g][2][k])
							if trocas.count > 0 do
							(
								local vistos = #()
								for o in nos do appendIfUnique vistos o.material
								for m in vistos while okIDs do if ciByID m do okIDs = false
								if okIDs then
								(
									corrigido[g] = true
									for t in trocas do nFaces += t[2].numberSet
								)
								else trocas = #()
							)
						)

						-- 2. canais de mapa sem uso (2 em diante; o 1 e a cor de vertice nunca saem)
						local usados = #()
						local okMapas = true
						for o in nos while okMapas do
						(
							if o.material == undefined then okMapas = false
							else
							(
								local k = findItem mats o.material
								if k == 0 do
								(
									local cs = #()
									local unk = #(false)
									ciScanMat o.material cs unk
									append mats o.material
									append matChans cs
									append matUnk unk[1]
									k = mats.count
								)
								if matUnk[k] then okMapas = false
								else for c in matChans[k] do appendIfUnique usados c
							)
						)
						local no1 = nos[1]
						local poly = ciIsPoly no1
						local rem = #()
						if not okMapas then skipMaps += nPed
						else
						(
							local nm = if poly then polyop.getNumMaps no1 else meshop.getNumMaps no1
							for ch = 2 to nm - 1 where (findItem usados ch) == 0 do
								if (if poly then polyop.getMapSupport no1 ch else meshop.getMapSupport no1 ch) do append rem ch
							if rem.count > 0 do
							(
								nCh += rem.count
								nChObj += nos.count
							)
						)

						if doIt and (trocas.count > 0 or rem.count > 0) do
						(
							-- a troca entra no Ctrl+Z; a limpeza da copia nao precisa entrar
							local nova = copy no1.baseObject
							for o in nos do o.baseObject = nova
							undo off
							(
								for t in trocas do
								(
									if poly then polyop.setFaceMatID no1 t[2] t[1]
									else for f in t[2] do setFaceMatID no1 f t[1]
								)
								if rem.count > 0 do
								(
									for ch in rem do (if poly then polyop.setMapSupport no1 ch false else meshop.setMapSupport no1 ch false)
									local nm = if poly then polyop.getNumMaps no1 else meshop.getNumMaps no1
									local hi = 1
									for ch = 2 to nm - 1 do if (if poly then polyop.getMapSupport no1 ch else meshop.getMapSupport no1 ch) do hi = ch
									if poly then polyop.setNumMaps no1 (hi + 1) keep:true else meshop.setNumMaps no1 (hi + 1) keep:true
								)
								if not poly do update no1
							)
						)
					)
				)

				-- 3. slots de Multi/Sub sem uso (os numeros dos IDs ficam iguais)
				-- objetos da cena separados por material numa passada so (varrer a cena para cada material era lento)
				local porMat = if mmList.count == 0 then #() else (for o in objects where classOf o.material == Multimaterial collect #(getHandleByAnim o.material, o))
				qsort porMat cmpH
				local matDe = #()
				local usersDe = #()
				for i = 1 to porMat.count do
				(
					if i == 1 or porMat[i][1] != porMat[i - 1][1] do (append matDe porMat[i][2].material; append usersDe #())
					append usersDe[usersDe.count] porMat[i][2]
				)
				for mm in mmList do
				(
					-- todos os objetos da CENA com este material (nao so os selecionados) precisam ser legiveis
					local users = usersDe[findItem matDe mm]
					local okMat = true
					for u in users while okMat do if not (ciCanEdit u) do okMat = false
					-- material usado dentro de outro material: nao mexe
					if okMat do for d in (refs.dependents mm) while okMat do if superclassOf d == material and d != mm do okMat = false
					if okMat do
					(
						local n = mm.numsubs
						local contig = ciContig mm
						local usedAll = #{}
						local slotIDs = for i = 1 to n collect mm.materialIDList[i]
						for u in users while okMat do
						(
							local g = grupoDe[u.inode.handle]
							if infoIDs[g] == undefined do infoIDs[g] = ciFaceIDs u
							for id in infoIDs[g][1] while okMat do
							(
								if (findItem slotIDs id) > 0 then usedAll[id] = true
								-- ID invalida que nao foi corrigida: tirar slots mudaria o que ela mostra
								else if contig and corrigido[g] then usedAll[ciWrap id n] = true
								else okMat = false
							)
						)
						if okMat do
						(
							local keep = for i = 1 to n where (slotIDs[i] > 0 and usedAll[slotIDs[i]]) collect i
							local nRem = n - keep.count
							if nRem > 0 and keep.count > 0 do
							(
								nSlots += nRem
								nMats += 1
								if doIt do
								(
									local subs = for i in keep collect mm.materialList[i]
									local ids = for i in keep collect slotIDs[i]
									local nms = for i in keep collect (try mm.names[i] catch "")
									local ena = for i in keep collect (try mm.mapEnabled[i] catch true)
									mm.numsubs = keep.count
									for i = 1 to keep.count do
									(
										mm.materialIDList[i] = ids[i]
										mm.materialList[i] = subs[i]
										try (mm.names[i] = nms[i]) catch()
										try (mm.mapEnabled[i] = ena[i]) catch()
									)
								)
							)
						)
					)
				)
			)
			#(nCh, nChObj, nSlots, nMats, nFaces, skip, skipMaps)
		),
		fn ciFill txt r =
		(
			local t = txt
			t = substituteString t "{ch}" (r[1] as string)
			t = substituteString t "{chObj}" (r[2] as string)
			t = substituteString t "{slots}" (r[3] as string)
			t = substituteString t "{mats}" (r[4] as string)
			t = substituteString t "{faces}" (r[5] as string)
			t = substituteString t "{skip}" ((r[6] + r[7]) as string)
			t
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
		fn clEmptyGroups = for o in objects where PcnTools_isEmptyHead o collect o,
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
		           "colMaxTip_tt", "cpRefresh_tt", "gRef_tt", "ciBtn_tt", "ciSel_tt"),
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
		           "Also saves a copy of the .max in the chosen folder, already pointing to the copied files. Your open scene stays the same.", "Shows the copies made in other Max windows.", "Updates the list. Use it after importing or deleting grids.", "Removes unused UV/map channels, unused Multi/Sub slots and fixes invalid Material IDs. Analyzes first and asks before changing anything. Ctrl+Z undoes it.", "On: only the selected objects. Off: every Editable Poly / Mesh in the scene."),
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
		           "Salva também uma cópia do .max na pasta escolhida, já apontando para os arquivos copiados. A sua cena aberta continua a mesma.", "Mostra as cópias feitas em outras janelas do Max.", "Atualiza a lista. Use depois de importar ou apagar grids.", "Remove canais de UV sem uso, slots de Multi/Sub sem uso e corrige Material IDs inválidos. Analisa antes e pergunta antes de mudar algo. Ctrl+Z desfaz.", "Ligado: só os objetos selecionados. Desligado: todos os Editable Poly / Mesh da cena."),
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
		           "Guarda también una copia del .max en la carpeta elegida, apuntando a los archivos copiados. Su escena abierta sigue igual.", "Muestra las copias hechas en otras ventanas de Max.", "Actualiza la lista. Úsalo después de importar o borrar grids.", "Elimina canales de UV sin uso, slots de Multi/Sub sin uso y corrige Material IDs inválidos. Analiza antes y pregunta antes de cambiar nada. Ctrl+Z lo deshace.", "Activado: solo los objetos seleccionados. Desactivado: todos los Editable Poly / Mesh de la escena."),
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
		       "Salva anche una copia del .max nella cartella scelta, che punta già ai file copiati. La scena aperta resta uguale.", "Mostra le copie fatte in altre finestre di Max.", "Aggiorna l'elenco. Usalo dopo aver importato o eliminato griglie.", "Rimuove canali UV inutilizzati, slot Multi/Sub inutilizzati e corregge Material ID non validi. Analizza prima e chiede prima di cambiare. Ctrl+Z annulla.", "Attivo: solo gli oggetti selezionati. Disattivo: tutti gli Editable Poly / Mesh della scena."),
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
		       "Также сохраняет копию .max в выбранной папке, уже указывающую на скопированные файлы. Открытая сцена остается прежней.", "Показывает копии, сделанные в других окнах Max.", "Обновляет список. Используйте после импорта или удаления сеток.", "Удаляет неиспользуемые UV-каналы и слоты Multi/Sub, исправляет неверные Material ID. Сначала анализирует и спрашивает. Ctrl+Z отменяет.", "Вкл.: только выделенные объекты. Выкл.: все Editable Poly / Mesh в сцене."),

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
	global PcnTools_uiScale, PcnTools_bmpScale, PcnTools_uiBg, PcnTools_imgGain, PcnTools_gainCor, PcnTools_gainAttr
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
	PcnTools_IconB64 += "El4imDftxavomNlv0Lc4AdYTFSbxOpjJLnbPnrHfLllBR1+0jGqRQ+MoKdp4xz2b8twXL6dj5rxJ3zxW+ns353t8bkiMj4CYYowQ0h0JhT4qLrSenPq3h28r+e3Zk9jF7ocWWk8OhkL/oJR4hw3LYSrf/lt4Sk2RCB0TkuS3eEzWE0on6QQ8k13snj1jv4XDdDSlh8p/mH+7gIFn/umaupD9n3gfoxefX64DBff5t/v9QTPHcSI7B0CmMDSiyGlOny+7ZFjxottuvnbi8KLMk8eMGmpSVSVpsDBvzD+eUpW5XDMMGrcohujUoXD98qcAf+UI3564uFMjXmK0jhiKk4fUnD3p5FvuWHztovLycibXj0f60BAPsGiSYbrBrMnMT6VBGAYqfMVy0i4VvtKeAZyqT4Y9ggjTE9N2OqdUjzFH5iOjxpInHCk9QjCeN8GeTJBmWzPJ/AXb+qx9o8a5gFoBgebMQiX5PW/O6UXsYvfR0qIiSqAtVs94XACNTwciynRBgD0Y4VMVCQ9TVdpXfnbPnrHf2Dvs3eggoZxGAJp/ulfRom/KZHC7smjPaCtxyEzlHwUONDcyBhV5R+gNhgxQuNcoJY9ihE/jVe7tmedOvzhsGSsopqGbV61c8Vi2NS97zJhSZljSj3Wx/DkiaarkWKMfCVH1tUD75S+D/HFJSXYP4yrLly/X1gJtHR2SIXccGbuoyuIImV99ovzhuysrK5nTJ008vj4OxDFho8YukV6vnRvGwiUzvR2zYIo+Q+zkTUDs3b6EbEdBaE1vGPnZmRbM+1Zix18PgPaMnXVOAZlEYkIYTc9pPDSKWdkRQBMFpDl/YAohig0quzAAmzLZtJUDCGyDcU+mM2A6xuiJ56F+Ec2jfDNE2W8Y9/eIim4DE/zbtZOsKLBTt6PUzy52T0FRUNSxMBzhniOI9hGAjjPtCQYCbUOLrOdgntxAqfp1hsV4znN/fuqFggmXwMjbq/BfX3grbdEtVzfPnTvdP/AASJa/AtyoWJsdbYumraQxhX75iyButju6TmSuYN9t3878EvGFU6cWyaFenFQ0XC1esEZZ9cV+S35O9t9Z+lj+Wj7xxdo/mmBtQxuMDCuwJYBgr0zhzEgYMLvYPXvGfmtohJEffAdafAQtLQJo78QrXAHxPV6BEwHDTzoBGhAH52hclAV65uAc9oxi+EkKwLjmVu+bWdbv5lTO7XPU1AiGUGhGABlRWwCVsBj+2kU1DSiTyWdghJvZu3FpY3zB59fx6yUJTgSgO3hR18AJiEVRYQOGZ/fsGfvNL0knmnS8dnxen3t41D8daf7pPAKzaAYW644VXAMlwItmACWE+819cbCSIYStLW1diyVZykeAx3Z6pNvuuqWsdH9XGxSMKMD8gg/Uza9ee0F+dvbroil/cWPjdhZSjVWcsvwxwizmwDcx0+Zfts9F9M/AEQ/h0AeZlkwW/OCpsptvfuyp12s0F2G9JZsrPmchtH3WdU8BFscLutSyxsZd/cyrHLc6LVZrsBdA/l3F54VfuSL8NYoSPWmc56k7S6fcWnG+fS2AwPk7TGlJy2PxEQDR5HTn+j+f2XZdfkk+mwKunvUGfYnj4BpFAhYmT1tEKios/ug6pHn+etvaMhrth+Ij9Fn4ItVOKWfe0dycUkJIhCaJGmEgvyK1UWoM253JBFRN5c6COxxiMhRlI8TWZyz/q7xB+pJegGtCEtFiOPCYs4UluCvZyLFzkmJIsApm/ultQVEzDrnmbXgt4menI7EgScDLKpui2XHTwOux8iYbXQ1212JEKFN1XhebjzyN9uCLmOd/g1Q5CSHEI6AX5+TmFe/pEol713a+e+d6oP52H6c3X6Gqvczv/sVp06bxGzZsUDT/eI9X84/XCO6QoIaRINuS9dm8U0rV5lbX3YhoenrNc39oYa52tlFtbe3k55d+DkuX3hUZkpx8q+Wsmz9zbHiPC7mawb37Ywh3Nv0Ti0ZJVXsZsbGFlLbltFNqCLd2PFxvM6QjMMqLTu3x6jDdG1awJlfQ8yQcIWhiY4tlBiGEx4j0i48ACL0QVII92jaxVNsGso7ud2wcQ/n69TzUlJIeuX98BGaToHUUcG0qAs6oS8qhlKSoyGgEjqMcDVt8Tk+2iJCgUiUaor6fXVl/HUWyEbGOTujswRBNExUFN7VfwPGgLy7IZSLKY2LZxx8bS08+OXVkYSEzUT4MM2feqVu7dmnEwPN3lEyY+XyvfZc/ZfgUc9CxrzHYVjc5vajIs2/fPjZXa4X4d/MfoOjR4vZkp2efnWwt/DrYaftZl1aYnjnhivzWL/70ZFtn98MDC8yCJ5hT0tlxbqkc4mWZEqbW1mbU6LvRew5hlVKF4xD2c0h5qTCmHWUu2EOt1mjElBgShT+DCYISEd+WdnR0mP1h4ohQbtqQKycZjFsatRPIpEkjzmz5+MdOFAr9LHKGwvz8lH72DGVVVBRkMMl+IJAKkAzAZfKAOtnEzdZssXsvG0xuAMEMWBaAnR8kRRdVHDqXqDS1vt7xXVGx9b4DNtebrHfGFGRds6e+61mDjg7Pzcm88EBL9+MZgjSlIDdzSouzkxFLHwGwFWVNTQ2qKS1lp3EqTOBz880LdV77zz+SgGthxNP2VXL+uJJwV9PV+/btexZgGg+wITqnJ+RfPNT620a7U9tilhRar9nb2LjExJuHW3OzLmg66HpSb1LPGph/fD8ca0iNqPVmcyjS61qXbj1pdlfbD7fK3vanjdYTHrKq+9929vSwHQx7T5tqWKyiwY6LP15gCb5obGxfzM4iZFJNRaeqw3JQJ3NJlygNjikAd/B+mud0uv12+87AmDGnjfOFfRUlBVZm/9d3kGN2dra/we70WwziyvZ/7t7WGApop63ZDSavXo6cJAFV8uqSD4tuKgfgUTDBbyURZAgC10UBuqIrKe3frtgJFNpfIqgggCAHgMVJ/INGAJyBf5pESJZm+4GBNwpR23uRByFNTwjwGLH7FLWT"
	PcnTools_IconB64 += "gj5VFwzJJqxC7BTNKBKlT3GKLioqerEl58KlsH25nN/Z9Izqc87RJWfsh55eBFBKAJjwq3/+LFsm7tQIA8CQhM0IMIscCwaO60HADZ5/rAx93jE2WwM7puY8e6uNCYVWdG6rLkO8/hus18fNpv9jCiFC6UeIx7/T2C5Hn+Zk7F+/fv0dIhJXc4Ssa29vX2KyZL5Bhcgb2cXFa43J+md7Q96tgx2WQSj5vSDqzuE8bjNh5zSytvV6kkSLZb8Ulpaj6ajPgipOoFQPLwDA18wqkdOWpYMZHkefqZxWbxZotm8b/99AfNv0n1bCHAssv/9KnnExbKKH8y+Nj/ArfsV/Hf1HR3z1fbQxozGQwy1j/h17gF/xv0N/sesxTJ6iE+3hhWX2ACEJNnmDnhQk8ExWkBGSA3Zex0xjIY9tp5KSeWOj3cEcQu8fqA7+Ff87RAlgQLx+HgFhIk8Sc8Jh4WGJClRWWdAA+PGjm9HuxDBtBoNVF5AcmXLIM5ofYA+gAmj2AH4f3AqAtNDlv+L/HkQJIDaqBQRnEAJDOwLgCbB4/XpO+90XBsUkAJdhhhQWDFmTOCVwiyPZA2Dg0iglyceyB/gV/zv0mwKcPvATAj1l48iQ0uEwPklHUzUCiCB3TQNsf28nbhZR/+PKNQbCRayCoEtRVPVOCmoaABqBKNxLQNUjigopofdyojBMURRDUtIIsbS0NHQsnfyv+K9Cc0Q0PPal8rtdbepuSVaJw6O0M58rdrF79mx3u7rr0S/p79m7icXr6aEp9U1tmti0tdU1oikmyGGBjhpsTi1MzEGb7fr65raPoRzwks8+O3Rcyq/43yIeJaM3IF/M+rvTr3bMr6YVmxqVb1VKVXaxe/asy692qColvWFZO4gwntZuD+Q12Z0tzB6gqcV1fpPd8RE73aq+3jG2tqn9e8psBlsC99haOjUtGsPRDlj8Ff899IsQoq0GSMwXaACYxo9Fb9D0yXFpUwyaPYDemBEMhl6jiCQDRYXAw9sIgc6AdMU/dR/8alt4Z7Er0sXd89NT71JVWlqJyr9nxiEDVcO/4r+L2PKPTQFg+NM3cMdFo8gNIzNhdFeAOq0pnHb2nrNXdWSYkLW2E/Z+sBe//fC57UsQOhSyncXIDUn+zUOH5A5rbm8fTWT0ALN/Zxzi56bara93VRXISM2iMoGUTAuEvWGFKPLM5yaWa3H/f8X/DoknhgSnvkDtn+zFr195MhSdNZSMDymqFg6eLQLX7MIfvLMTmjkMzkdm9I/XP9AeACM0rsHWfpunPaLb4tt+gsoTk56IVMzSo81/+0qK9ITEMx+Z+SSUw2SIR7D6Ff8T9NsFWJPATFWwvL8LbK9vx41J+ujvbBtoFoDLTTo8Xv9g9gAUQCSALu6VPJxXH0C1b+0m3gNdOPvUAjj4wU7hvCWXUxKWi28Zc49lBTyjedz+iv8NYoKgqCxAUuAHDMBnmkHN4QEpsWPLrUnsTAhmuQOHxeuP2acxte798Sok6ufv2vZ49Qnnn3j5px++JdV+tkeYuXSukjexmPO2ebq5kkD8oMVf8T/Cf0xTNsAegFTt2SNmdnaSNeib04zZKd9JniB2N3VBzvhCjdqC7sAtSyc9svJ/VO9fEUN/v4Dj8Zk7wjvMHoBFGKtESAvZMnfsWIlZ/75Q+thmv9P9G94sbsw+Kb9N8kd2BLsD81nn/7oV/H8AiX4At218SpMsMvwfcND8Ff8C/j+KORggfde8/QAAAABJRU5ErkJggg=="
	global PcnTools_IconNames = #("allVisible", "analyze", "broom", "byLayer", "byMat", "byName", "cleanImport", "clear", "collectMaps", "collectOther", "delMat", "disable", "duplicates", "enable", "folderImport", "gridFromObj", "hideAll", "hideSel", "hideSelected", "hideUnselected", "import", "invert", "invertHidden", "noMat", "offViewport", "openFolder", "paste", "pivotBase", "pivotCenter", "random", "refresh", "relink", "selAll", "selGrid", "selNone", "selectObjs", "showAll", "showSel", "trash", "unhideAll", "unhideSel", "useGrid")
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
				local arq = d + "icf_" + nm + "_" + (sz as string) + "_" + ((bg.r as integer) as string) + "_" + ((bg.g as integer) as string) + "_" + ((bg.b as integer) as string) + ".png"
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
	PcnTools_CubeB64 += "oDhG4KAK4+WDQziyBcccNEiOYqavDBoH02ymAxlvUDjMCGSQGB8IR5xoWG6DfIfUabjQOJhj0x0IwPH07lc0ACER7iAhQBCOuBWFtF/hKxyOrQzFF43LS+Pf0wGx+IDWS+Pihx+ebvz6SWODuI5to27qFpgewpEBOOah0aBVr9LpTDQYUGbxcTQ+7dIzM5rwbGNw3tjY3gAbGgGIo39L/hi3/0A4YlUUs7QxPnUHGx4MLk2brzDjA3KgSlfJlSr+YlDeoGYMhYAXMfVlSFPeAdeT4wQE4YhBUSZoNEi5fEhLG1403Fw4bTofZ1uABS+KVVGEPTptf3heNvgwApB1IwAZlujGw/og3gAE4YhRUWjzFf5vOhoGC2+d5gbExckR/Its0VWty026drEBdBCD3ss28VLDjcGGPdO+Pog1QkU4YstRGsNJ69Vmw6knHi5YQnzch6A7duXhxTEe4KB4bGyUy+MGdSLDoXjC7NHFwwfCEZOikFLmMCIaUwE56ronU2G8bH/jnJoFCA1A7H2H9aFzgOy6fCAc8VS9aCC6bdfKPYoyjwwnIDZRl+A4XA+OkRsbG1fn5xM+CB1jFo64SiAIR0xVL5KjTA02GDS6TpvpQJgbG+A6+HMbDhAYAsjG+fZkUwpCEKsCcn0+EI7oPTY7EB2QPHLjdJqiuNDo+pqvA7k8eMsuw8BJwIvzq6sJH9SBnFmbUuLG0CqBxAEIwnFdNIxww2i/sm6DRaM7y7x8+MJxdGWag48NMyItkQjVLIHEUGNHOKIpSs/cOqDDw2elhrvq5S8o3fnGAPKWecfydY3nj64uLjx8lNdFUVzfHpPkZXtKDyZ8hIpwRGJj+KpBtkys9NVd9fJXlG5Ac9IBMcdjFxyP+7yDDQcfp+cb5TO7BEJLZACHYwUmigNBOKK4jVe0Ojkk20hDR2f+aLrb6IaxietwbUpVSaFDADioXV2xDqRspjDgPaAE4uzBROQD4Qifo1hXNkR3+nrqzVEioeHkA3ZhHFff4JSoun9xdDHB48InALH4MOBYd0+BhAIE4QgdiDousKyXGu7SxvUUxQNIl7iOWtX54NgF/f9zMQHEdiDnTIprNGG2zR7MYBCeD4QjfI5iZ44n6y8D5Cjd6xihQzPueokaYaNcNtu1Ez4upjoQIwLZposwkwCkFzRCRTjCVr3gX3YrY70xN0fpXtPewqYUr8FdL42HR6WO9vfJF37EAHLlDUCcAtNwToGEiFARjvDF8gkcYmNBiuKig1d1YrAqBWzsG3h4HciFHyBlVwQyswTCIRwB4JiuKOY6ytjpOeLLUabS0RWEnZ2dx8J+ed+2sr8DmSUwPiWQngnIFDwAjkOEI0QfZUymhy04NhoXpwtGg1ilDAPGH/znvtv8HcjMCNUsgZAxVM8dMi8fyv89fffuLsIRvP1KpocH61a1+oJRFEdfvhuj7cFqwgef7nvNn4+LmQLjN4bqcCDWb1uRBkfffv/tn5svEY5AimJOD49PYSxPXN9ws7EgtzETjukCMyNCNXJcdgzV4T/I77t1LtD3ilWVrzQRjuDTw2fjxun5ecNgY/FomHB096dZ6AjVwMM1hsq4j/qeCi8Gwlwz+YVvFh6OeYpiLEZvm4vRbjTcihI3GzM9R/QIlWS4xhgq4GEU2S3voQjgMfjaSbUq1nTIlirFhmO+2zAWo63260VibiMYHLMi1CufCNUUmIY5hro9qbHD75mcodHFql2Y1fVmgeGYt8Zm3QD0HehZNBpzZWVehHoxK0KlEjMsOUsgyr7r+B25fpeKsmQDjrk5innXK8bO/ALgKM+JUC+mCYxjEYbi0YM9qu8cZzNhxkgVCgrH3BFR667XWbyd+dBw7O3tB7MQEarNR6NBk9tt4ji0/rev2dnVZhHhkAO4DZKjjNNRFFoEszzH3l5gPqY4EJ8mXdl2H/CbhfLYBkSjrpl3w3VU2k2Ew3tqgwT0zGJ0IjkKC4cJxt71HIhfCcTBBxAyYGfejUdpEQ42RzHcxtnZOC1FccFheo4Q/mN/msB4psjs4GNwzrxlbb4BgbLCbr8Sx0Gnh1NSFAOOLSvmsPkg8cfedQRmEoC4gg+EYyocrKJMX4xOSlF84bD5uGaEyrTozOLH8JxHODxwMO1X667XWZqK4oRjj7H96BEq6z5cs2P+MUexA1JPsGHd9Trznx6+TAiNqXDsRYtQPQkM6zw4ZkPXylaK6zk8OQq96zU+W+yIKEtBJSQc4SNULx8u7wF0nL8q8/wjrHNM4GBObZg5iuk2ElKUSmVryxeP2XCEjlAdfLhyF0NZGuXbxy9U9bv0HUfqcPzaL0eh5wCn5iiLUpTKQ1hpFB9WIsAROkJl8DCdB406fnZ8fLz2QmV6K0KzoHAwpQ1zMXo8TlRRuhUYLxNhOnW9EgmOsAJj4+FyHuUv1o4JHP+i911dWb5gXdlXFhyeznzAxeiYg86HJyK1E6/vCArHJEIN0qFz40F8R/mKuI3j4w+b7YpOFiKseY6Upn3Sg+Nl+2+HAMfAycbMxeiF5iiVrmhbtxIdDofCBPceJh1lA43bv21D1tqEzizP9/s8nLkUCjcJ1m7ffXf4VKrT6Ra7tDF1MXrBnXkj4DDs4TXhCB6BOOl4QBVlbe2LtlnQqNCFGZVPC4004WhWnsE2iHDAtewkhS5GM2WvhKpetqr46Up4OIL4j7KJB6WjfGG4jS+ajlpXs1lJbbg4TTiagrFGBntkXa5nLR2U2MVoX7exkDpXvJ7DleHOoePoqHxw8LM1U1F2d9uZsZTgqMBUdf8xbKDCHzSBviNvnCwfp9Vjq4hWQCpeJyANxUfZdB0Pypai7DYRDvrIZ9XaXdf48WA8cRv+Za+FD/Q8NOg4ER/GCYeV4M4IOx6YgejPQFF2dwsPR8Vx9MK4eiGbL0an2JondJDd7IfR6xxz8NjzcR3lgwemovx9e9ewYsPRdLJh3AUWZPPJLX82kpna6D784IOH3YgV0nl4+DqP8r6t"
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
		try (PcnTools_Imp.icCImp.bitmap = PcnTools_icon "cleanImport") catch (format "Pcn Tools (icon): %\n" (getCurrentException()))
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
		imgTag icCImp "" pos:[10,207] width:22 height:22 style:#bmp_center
		button btnCImp "Clean Import (UVs, Multi/Sub, IDs)" pos:[34,206] width:246 height:24 tooltip:"Removes unused UV/map channels, unused Multi/Sub slots and fixes invalid Material IDs. Analyzes first and asks before changing anything. Ctrl+Z undoes it."
		checkbox chkCImpSel "Selected only" pos:[12,234] width:266 checked:true tooltip:"On: only the selected objects. Off: every Editable Poly / Mesh in the scene."
		label lbInfo "" pos:[10,256] width:270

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
			try (btnCImp.tooltip = PcnTools.tt "ciBtn_tt") catch()
			try (chkCImpSel.tooltip = PcnTools.tt "ciSel_tt") catch()
			try (PcnTools_Imp.title = "Project Importer") catch()
			btnImp.text = PcnTools.tx "imp"
			btnFolder.text = PcnTools.tx "folder"
			btnPaste.text = PcnTools.tx "paste"
			chkClean.text = PcnTools.tx "clean"
			chkSub.text = PcnTools.tx "sub"
			chkLines.text = PcnTools.tx "lines"
			chkGroup.text = PcnTools.tx "group"
			btnClean.text = PcnTools.tx "cleanSel"
			btnCImp.text = PcnTools.tx "ciBtn"
			chkCImpSel.text = PcnTools.tx "ciSel"
			lbInfo.text = ""
		)

		on btnCImp pressed do
		(
			local objs = if chkCImpSel.checked then (selection as array) else (objects as array)
			objs = for o in objs where superclassOf o == GeometryClass and not (isGroupHead o) collect o
			if objs.count == 0 then messageBox (PcnTools.tx "ciNone") title:"Pcn Tools"
			else
			(
				local r = undefined
				with redraw off (r = PcnTools.ciRun objs false)
				if r[1] + r[3] + r[5] == 0 then
				(
					lbInfo.text = PcnTools.tx "ciNothing"
					messageBox (PcnTools.ciFill (PcnTools.tx "ciNothingMsg") r) title:"Pcn Tools"
				)
				else if queryBox (PcnTools.ciFill (PcnTools.tx "ciAsk") r) title:"Pcn Tools" do
				(
					local r2 = undefined
					with redraw off (r2 = PcnTools.ciRun objs true)
					lbInfo.text = PcnTools.ciFill (PcnTools.tx "ciDone") r2
				)
			)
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
		checkbox chkGrp "Empty groups and blocks" pos:[12,53] width:266 checked:true tooltip:"Groups whose objects were already deleted."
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
