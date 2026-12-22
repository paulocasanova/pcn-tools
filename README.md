# Pcn Tools

**A free panel for 3ds Max 2020–2027 with the tools you need at the start and at the end of every job.**

Import and clean CAD and SketchUp files, relink missing files, organize work grids, copy objects between Max windows, color wires, clean the scene, control modifiers, set pivots and collect every file for delivery — all from one panel.

Available in **English, Português, Español, Italiano and Русский**.

![Pcn Tools 1.5.0](images/Pcn_Tools_1.5.0_panel.png)

## Download

- **Latest version:** see [Releases](../../releases) or download [`Pcn_Tools.ms`](Pcn_Tools.ms)
- Also on ScriptSpot: https://scriptspot.com/3ds-max/scripts/pcn-tools

## Install

1. Download `Pcn_Tools.ms`.
2. In 3ds Max: **Scripting > Run Script...** and choose the file (or drag it into the viewport).
3. Go to **Customize > Customize User Interface**, category **Pcn**, and add **Pcn Tools** to a toolbar, menu or shortcut.

## What's inside

| Section | What it does |
|---|---|
| **Project Importer** | Imports MAX, DWG, DXF, SKP, RVT, FBX, OBJ... one file, many files or a whole folder. Paste straight from your CAD (Ctrl+C). Cleans the result: CAD colors kept (white and black become gray), blocks exploded keeping instances, CAD layers as sublayers, SketchUp edge lines removed. **Clean Import** removes unused UV channels and unused Multi/Sub slots and fixes invalid Material IDs. |
| **Relink Files** | Finds every missing texture, proxy, IES or HDRI inside a folder and its subfolders. |
| **Work Grids** | Lists the grids of the scene. Create a grid from a selected object (rotated in Z only), perfect for rotated buildings. |
| **Copy Between Max** | Copy in one Max window, paste in another — with thumbnails. Can save for older Max versions. |
| **Viewport Textures** | Sets the texture size shown in the viewport (128 to 4096) and goes back to 128 when you save. Show / hide maps. |
| **Wire Colors** | Wire colors by name, layer, material or random. |
| **Materials** | Selects objects without material and removes materials from the selection. |
| **Clean Scene** | Analyzes first, then cleans empty layers, empty groups and CAD blocks, empty and zero-size objects. Selects duplicates sitting in the same place. |
| **Copy Modifiers** | Modifier slots: copy, rename, paste as instance or unique. |
| **Select Modifiers** | Lists the modifiers of the scene: enable, disable, off in viewport only, delete, select objects that use them. |
| **Selection and Hide** | Select all / invert / invert with hidden objects, hide and unhide (layers and categories too). |
| **Pivot** | Click a point of the 3D cube to move the pivot there. Base and center buttons. |
| **Scene Collector** | Copies every file the scene uses into a `maps` folder, ready to zip and send. |

## What's new in 1.5.0

- **Clean Import** (Project Importer): removes unused UV/map channels, unused Multi/Sub slots and fixes invalid Material IDs. It analyzes first, shows a summary and only cleans if you confirm. Ctrl+Z undoes it.
  - Works on Editable Poly and Editable Mesh objects without modifiers; everything else is skipped and counted.
  - Instances are checked together, and UV channels are left alone when a material uses a map the tool doesn't know.
- **CAD blocks:** the import cleanup now also removes empty blocks nested inside other blocks.
- **Clean Scene:** "Empty groups" is now "Empty groups and blocks".

## Feedback

Found a bug or miss a tool? Open an [issue](../../issues) or message me on [LinkedIn](https://www.linkedin.com/in/paulocasanova/).

---

© 2026 Paulo Casa Nova. All rights reserved. Free to use in your own work — see [LICENSE](LICENSE).
