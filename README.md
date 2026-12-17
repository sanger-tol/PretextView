![GitHub all releases](https://img.shields.io/github/downloads/sanger-tol/PretextView/total?style=plastic)
# PretextView
Paired REad TEXTure Viewer. OpenGL Powered Pretext Contact Map Viewer.<br/>

PretextView is a desktop application for viewing pretext contact maps.<br/>

# Usage

## Home screen

- `Esc` or `middle mouse button`: enter main GUI.
- `right mouse button`: holding down and move to drag the Hi-C figure move within the window. 
- `Mouse scroll` to zoom. A three button mouse is recomended.
- `E`: enter the Edit mode.
- `F`: enter the Select sort area mode.
- `M`: enter the Meta Tag edit mode.
- `S`: enter the Scaffold painting mode.
- `X`: enter the extension edit mode.
- `W`: enter the Waypoint edit mode.
- `J`: window jump to the diagonal line without changing the zoom-level, which is useful for selecting the correct place for a small fragment.
- `K`: return the window to the position from before the last `J`.
- `L`: toggle the Grid Line.
- `T`: toggle the Tooltip. When it is on, the tooltip window shows the contig names and positions for the row and column under the cursor, the scaffold id, **meta tag** names that apply at that locus (from Meta Tag mode), and values for enabled extension tracks (e.g. coverage) when those are turned on.
- `I`: toggle the ID bar.
- `B`: toggle the scale bars.
- `N`: toggle contig name labels.
- `U`: show the full **alg** track when it is hidden, or hide it when it is shown. Resets the linkage-group filter to all groups when showing. No effect if the map has no alg track.
- `Y`: cycle the alg track through all groups, then `d1` … `d6`. Each press turns the track on.
- `3`: toggle the 3p_telomere extension.
- `5`: toggle the 5p_telomere extension.
- `C`: toggle the coverage track, unless Select sort area mode has a selection (then `C` cuts that selection).
- `G`: toggle the gap track.
- `Shift+S`: toggle scaffolds always visible (outside Edit mode and Select sort area mode).
- `Up` / `Down`: change the color map.
- `Left` / `Right`: decrease / increase **Gamma Mid** (works with the main menu open too). Mid defaults to `0.5` and can go as low as the current Gamma Min (default Min: `-5`).
- `0`: cycle **MAPQ layers** when the loaded `.pretext` was built with multiple layers (see below). No effect on single-layer maps.
- `Ctrl+=` / `Ctrl+-` / `Ctrl+0`: increase, decrease, or reset the on-screen help text size.
- `Alt+Enter`: toggle fullscreen.

## Main GUI (`Esc`)
<img src="doc/image_mainGUI.png" alt="" width="600">

- `Load Map`: select `.pretext` file to load the HiC figure.
- `Save State`: Save a specific to contain edits, painted scaffolds information, meta tags, waypoints, camera position, zoom level, window settings. Actually, the history is automatically saved into a file with hashed name in the cache file directory (for example, `/Users/[yourUserName]/.config/PretextView/` on mac).
- `Load State`: select a file to load the state.
- `Generate AGP`: save the curated genome into the `.agp` format.
- `Save State + AGP`: write the savestate and the AGP in one step, into the same folder. The name field starts as the map name. **Save** produces `name.savestate_1` and `name.agp_1`. **Override** and **Preserve Order** apply to both files.
- `Clear Cache`: Clear all edits and revert to the pre-curation state. **Please note this action is irreversible.**
- `Clipboard Editor`: opens a text buffer tied to the system clipboard. Use **Ctrl+C / Ctrl+V / Ctrl+X** to copy, paste, and cut (**Cmd+C / Cmd+V / Cmd+X** on macOS). **Save as** opens a file dialog to save the buffer (default filename suffix `_clipboard.txt`).

## Edit mode (`E`)
- `left mouse button`: Click and drag with the left mouse button to select an are to zoom to. 
- Pickup a region of a contig with the left mouse button, pickup a whole contig with the middle mouse button or spacebar. Place a region with the left mouse button. Invert a selected region with the middle mouse button or spacebar. Undo the last edit with the `Q` key. Redo with `W`. Exit edit mode with the `E` key. Use the GUI to see a list of completed edits.
- `S`: toggle snap mode.
- Hold `Shift` with middle click or `Space` to pick up the whole painted scaffold under the cursor.
- `P`: copy the **highlighted** map range to the system clipboard. The text lists each map fragment in the selection with the contig name and a **local** span in megabases along that fragment (not a single genome-wide coordinate).
- `V`: break (split) the contig at the start of the current selection.
- `Tab`: mark the contig under the cursor for multi-select (press again to deselect). Selected contigs are highlighted with an orange cross pattern. Press `Space` or `middle mouse button` to consolidate all marked contigs into an adjacent group and enter editing mode. Press `Space` or `middle mouse button` again while editing to invert the entire consolidated selection. Press `Q` to undo (including while still editing, which cancels the current edit session).
- On a **painted scaffold** block (hover anywhere on it): `Tab` picks up the entire painted block (enters edit mode if needed); `Space` inverts the whole block; left click places it; `Q` undoes.

## Waypoint mode (`W`)
- `left mouse button`: place a waypoint.
- `middle mouse button` or `spacebar`: delete a waypoint. 
- `W`: Exit waypoint mode. 
- `L`: change the way point lines to **vertical**, **horizontal** or **cross**.
- Use the GUI to see a list of waypoints, click on a waypoint in the list to vist it.

## Scaffold edit mode (`S`)
Enter scaffolding mode with the `S` key.
- `Left click`: paint the active scaffold.
- `Middle click` or `Space`: erase scaffold paint under the cursor.
- Hold `A`: flood fill.
- Hold `Shift+A`: flood fill and override existing paint.
- `Shift+D`: clear every scaffold.
- `S`: exit.
- Use the GUI to see a list of scaffolds.

## Meta tag edit mode (`M`)
- `Left click`: paint the active tag.
- `Middle click` or `Space`: erase the tag under the cursor.
- `Left` / `Right`: select the active tag.
- `Shift+D`: clear every meta tag.
- `M`: exit.

## Extension edit mode (`X`)
Enter extension mode with the `X` key to toggle various genomic feature overlays. Once in extension mode, press:
- `3`: Toggle **3p_telomere** track on/off (also works at top level)
- `5`: Toggle **5p_telomere** track on/off (also works at top level)
- `T`: Toggle general **telomere** track on/off
- `C`: Toggle **coverage** track on/off
- `G`: Toggle **gap** track on/off
- `R`: Toggle **repeat_density** track on/off
- `U`: Show the full **alg** track, or hide it if it is already shown (also works at top level)
- `Y`: Cycle the alg linkage group: all groups, then `d1` … `d6`. Turns the track on (also works at top level)
- `X`: Exit extension mode

**Note:** `3`, `5`, `U`, and `Y` work both inside and outside Extension Mode. `C` and `G` also toggle coverage and gap outside Extension Mode; in Select sort area mode with a selection, `C` cuts that selection instead. `R` toggles repeat density only in Extension Mode. `T` toggles the telomere track only in Extension Mode; otherwise it toggles the tooltip.

## Select sort area mode (`F`)

After click `Pixel Sort` button in the main UI, it will defaultly run sort globally. If enter the the `select sort area mode`(by pressing `F`), it can sort only the selected area with pressing `Space` after selecting at least 2 contigs. 

Enter the select sort area mode by pressing `F`.
- `Left mouse click`: select / un-select area for sorting.
- `S`: clear all the select area.
- `Space`: call `Pixel Sort` to sort the select area **(NOTE: only works if at least 2 fragments are selected)**.
- `Q` / `W`: undo / redo. This walks the global edit stack, so it can change parts of the map outside the selection.
- `C`: cut the scaffolds/contigs within the selected area.
- `Z`: glue the splitted fragments within the selected area. (NOTE: only link the continuous fragments.)
- `Up` / `Down`: increase / decrease the cut threshold.
- `Left` / `Right`: change the sort mode.
- `Left Shift` / `Right Shift`: decrease / increase the number of clusters.
- `H`: toggle haplotype-name clustering.
- `O`: toggle cutting with the gap track.

## Sort fragments according to link score

Usage, first endter the main GUI: 
- **Right click** the `Pixel Sort` button to open sort settings, 
  - `Smallest Frag Size (pixels)` (defaul: 2) which represents the smallest fragment size in unit of pixels to consider during the sorting
  -  `Link Score Threshold`: $S_{thresh}$ (defaul: 0.4).
  -  Select the sort mode: 
     -  `UnionFind`: sort all links higher than $S_{thresh}$ and then traverse all the links by from high to low. 
     -  `Fuse`: traverse all links and fuse two chains.
- **Left click** the `Pixel Sort` button: run.
- **Redo all edits**
- **Erase all edits**

## `Pixel Cut` according to the continuity of HiC density
Usage:
In the main GUI:
  - **Right click** the `Pixel Cut` button to open cut settings,
    - `Cut threshold` (default: `0.05`): **map-relative** value in `[0, 1]`. On each map, `1` is the tallest cut-score peak; the algorithm uses `threshold × map_max_peak`. Lower values cut more readily at discontinuities.
    - `Pixel_mean window size`: length of range from the diagonal used to estimate local Hi-C density.
    - `Smallest frag size`: the smallest fragment length that can be generated.
  - **Left click** the `Pixel Cut` button: cut all the scaffolds/contigs globally.
  - In **Select sort area** mode (`F`), `C` cuts only the selection; `Up` / `Down` nudge the cut threshold.

### `pixel_discontinuity` track
When a map is loaded, PretextView keeps a **`pixel_discontinuity`** extension track whose height is the same per-pixel **cut score** used by Pixel Cut (not raw Hi-C density).

- The track is scaled so this map’s tallest peak is drawn at **1**.
- Enable the track under **Extensions** in the main GUI (same as other graph tracks).

### Cut-threshold slider (how to use)
Use this to preview where Pixel Cut would break before you run the cut.

1. Turn on **`pixel_discontinuity`** under **Extensions**.
2. Close the main GUI (`Esc`) so you are on the map view — the vertical slider only appears when the UI is off.
3. On the left of the track you get a **vertical slider** (dark track + white knob). Drag the knob:
   - **Up** → higher threshold (fewer cuts; yellow line moves toward the peak tops).
   - **Down** → lower threshold (more cuts).
4. A **yellow horizontal line** tracks the threshold across the map. The label above it shows `cut <value>  (N cuts)`.
5. **Orange marks** show predicted cut loci on the contact diagonal and as ticks on the yellow line. These are a preview only — nothing is cut until you run Pixel Cut.
6. When the threshold looks right:
   - Main GUI → left-click **Pixel Cut** for a global cut, or
   - Select sort area (`F`) → select a region → `C` to cut that selection.
7. You can also nudge the same threshold with `Up` / `Down` in Select sort area mode, or type it in the Pixel Cut settings popup (right-click **Pixel Cut**).

Scale reminder: threshold is **map-relative** `[0, 1]`; `1` is this map’s tallest cut-score peak.

## MAPQ layers (multi-layer `.pretext`)

Maps produced by [PretextMap](https://github.com/sanger-tol/PretextMap) with `--mapqLayers` (default `0,10`) store **multiple contact layers** in one file (e.g. MAPQ ≥ 0 and MAPQ ≥ 10).

- PretextView loads all layers when you open the map.
- Press **`0`** to cycle the active layer (textures reload for the selected MAPQ threshold).
- Single-layer maps ignore `0` (a short message is printed if you try).

Example map build:

```sh
samtools view -h file.bam | PretextMap -o map.pretext
# or a custom set: --mapqLayers "0,10,20"
```

## Gamma (colour-map transfer)

Hi-C colour intensity uses three control points: **Min**, **Mid**, **Max**.

| Control | Default | Range (UI) | Notes |
|---------|---------|------------|--------|
| Gamma Min | `-5` | `[-5, 1]` | Negative Min expands dark detail. Older savestates with legacy `(0, 0.5, 1)` are migrated to Min `-5`. |
| Gamma Mid | `0.5` | between Min and Max (Mid can go down to `-5`) | Primary day-to-day control; `Left` / `Right` adjust Mid. |
| Gamma Max | `1` | `[0, 1]` | |

In the main GUI:
- **Gamma Mid** is always visible (slider + value).
- **Gamma Min / Max** sit in a collapsed tree; expand to fine-tune.
- **Default Gamma** restores Min `-5`, Mid `0.5`, Max `1`.

## User Profile

Click the `User Profile` button in main GUI.

<img src="doc/image_user_profile.png" alt="" width="600">

Set the `Meta tags`, `Background Color`, `Color Map`(HiC figure), `Extension settings` and the `Colour Selected Area`.

### Extensions (graph tracks)
Right-click a graph name under **Extensions** to edit that track:
- **Plot Colour**: colour picker, plus **R / G / B** (0–255) and `#RRGGBB` hex (Enter to apply).
- **Plot Height / Scale**, **Style** (`Line` or `Bar`), and **Line / Bar Width** (full-width slider plus typed value).


# Saving
Map state is automatically saved (`$XDG_CONFIG_DIR` or `~/.config` on Unix, and the `%APPDATA%` folder on Windows) while the app runs, and is loaded on map load.<br/>
You can also manually save/load state via the UI. **Save State + AGP** writes that savestate and the AGP together.

# AGP Output
Map state can be output in [AGP](https://www.ncbi.nlm.nih.gov/assembly/agp/AGP_Specification/) format via the UI (**Generate AGP**, or **Save State + AGP**). Objects are first created according to the scaffolds defined in scaffolding mode, with remaining sequences output as singletons.<br/>
## AGP Correction
Note that object/part sizes will only be accurate up to the size of an individual map texel, and that any input sequences smaller than an individual texel will not be output.<br/>
AGP files can be corrected by the included python script [AGPCorrect](https://github.com/wtsi-hpag/PretextView/blob/master/AGPCorrect), which requires access to the input sequences in (gzipped) FASTA format.
```bash
AGPCorrect /path/to/ref.fa(.gz) /path/to/current/map.agp >/path/to/corrected_scaffs.agp
```
The script requires
* Python >= 3.8
* [Biopython](https://biopython.org/)


# Requirments, running
OpenGL 3.3<br/>
2G of RAM<br/>

# Windows, Mac and Linux Builds
The prebuilt apps for Windows, Mac and Linux are available [here](https://github.com/wtsi-hpag/PretextView/releases).<br/>
The Mac app was built on MacOS 10.13.6<br/>
The Linux app was built on kernel 3.13<br/>
The Windows app was build on Windows 10, and is known to work on at least Windows 7.

# Third-Party acknowledgements
PretextView uses the following third-party libraries:
* [glfw](https://github.com/glfw/glfw)
* [libdeflate](https://github.com/ebiggers/libdeflate)
* [FontStash](https://github.com/memononen/fontstash)
* [Nuklear](https://github.com/vurtun/nuklear)
* [glad](https://github.com/Dav1dde/glad)
* [stb_image](https://github.com/nothings/stb/blob/master/stb_image.h)
* [stb_image_write](https://github.com/nothings/stb/blob/master/stb_image_write.h)
* [stb_truetype](https://github.com/nothings/stb/blob/master/stb_truetype.h)
* [stb_sprintf](https://github.com/nothings/stb/blob/master/stb_sprintf.h)
* Fonts from the 'Droid Serif' font set
* [Icons from open-iconic](https://github.com/iconic/open-iconic)
* [fmt](https://github.com/fmtlib/fmt)

# Installation 

Requires:
* clang >= 11.0.0 [Unix]
* clang-cl >= 11.0.0 [Windows]
* cmake >= 3.1.7

```bash
# git submodule update --init --recursive  # Adding dependencies from third-party libraries which is contained in the install script
./install.cmake.sh  # [Unix]
install.cmake.bat # [Windows]
```
Application will be installed to the 'app' folder in the source directory.


**NOTE for Mac user who downloads this from Release page**. If the user is told that the software is damaged, please unzip the file and run 
```bash
xattr -d com.apple.quarantine /path/to/the/downloaded/dmg/file
```
to remove the **quarantine** and then unmount and re-mount the dmg file. And then try to open the versioned app (e.g. `PretextViewAI-1.1.0.app`).


# Details of sorting algorithm

## Link score calculation 

<img src="doc/YaHS link score.png" alt="" width="800">

The score between two fragments represents the level of continuity. The higher score the better continuity.

The link score calculation method refers to [YaHS](https://github.com/c-zhou/yahs). 

Reference: Chenxi Zhou, Shane A McCarthy, Richard Durbin, YaHS: yet another Hi-C scaffolding tool,
Bioinformatics, Volume 39, Issue 1, January 2023, btac808, https://doi.org/10.1093/bioinformatics/btac808

---

## Union Find Mode

- Select and sort all links with a score higher than the threshold (default: 0.4).
- Traverse all the links from highest to lowest score, consider the the two ends.
  
Suppose we have two chains:
$$A: [a_1, a_2, a_3, \ldots, a_i, \ldots, a_n]$$
$$B: [b_1, b_2, b_3, \ldots, b_j, \ldots, b_m]$$
They can only be linked if there is a strong (larger than threshold) link between one of the following pairs:$[a_1, b_1], [a_1, b_m], [a_n, b_1], [a_n, b_m]$


---

## Fuse Mode & Deep Fuse

For two chains: $A: [a_1, a_2, a_3, \ldots, a_i, \ldots, a_n]$ and $B: [b_1, b_2, b_3, \ldots, b_j, \ldots, b_m]$

The Union Find approach considers only the two ends. Now we consider fusing these two chains into one if $[a_i, b_j]$ is a link with a score higher than the threshold.

**In fuse mode**, the tail of $A$, denoted $A_t$:
$[a_i, a_{i+1}, \ldots, a_n]$
and the head of $B$, denoted $B_h$:
$[b_1, b_2, \ldots, b_j]$
are fused. Let $a_{i-1}$ be the source, and $b_{j+1}$ be the sink. We insert $A_t$ and $B_h$ in the optimal way to achieve the highest total score, preserving their internal order.

If the link score of the fused chain $S_F$ is larger than the original scores plus threshold:
$$S_F = \sum_{i=0}^{N-1} s(f_i, f_{i+1}) \ge \Bigl(S_{A_t} + S_{B_h} + S_{\text{thresh}}\Bigr)$$
where $f \in F$, and $F$ is the chain fused from $A_t$ and $B_h$. The score of $A_t$ is $S_{A_t} = \sum_{i=0}^{N_{A_t}-1} s(a_i, a_{i+1})$ with $a \in A_t$.

---

**Fuse mode:**  
Runs the fuse process after Union Find. Suitable for samples with **fewer than 800 fragments**.

**Deep fuse:**  
Runs the fuse process without using Union Find, suitable for samples with **fewer than 100 fragments**.
