# Graph Report - Conformig2AAF  (2026-11-26)

## Corpus Check
- Corpus is ~29,301 words - fits in a single context window. You may not need a graph.

## Summary
- 708 nodes · 1793 edges · 30 communities (25 shown, 5 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 157 edges (avg confidence: 0.9)
- Token cost: 147,553 total (2 subagents; no input/output split reported)

## Community Hubs (Navigation)
- Timeline Model and EDL Reader
- WAV Preparation and RIFF
- Clip Matching and Dates
- Audio Conversion and Dependencies
- Swift Engine Client and Events
- AAF Writer and CLI
- FCPXML Reader
- Matcher Tests
- Premiere XML Reader
- App State and Engine Runs
- App Shell and SwiftUI Views
- Match Report Views
- Media and Picture Mode Options
- AAF Writer Internals
- Project Rules and Architecture
- Clip Linking Evidence
- App Icon Artwork
- Export Section Views
- Icon Generator Script
- audioconv Swift Tool
- Roadmap and Pending Work
- Match Report Filter
- Native Audio Conversion Rules
- App Flow and Match Table
- Engine Build and Embedding
- Drop Zone View
- Python Project Metadata

## God Nodes (most connected - your core abstractions)
1. `FrameRate` - 59 edges
2. `read_wav()` - 57 edges
3. `Clip` - 47 edges
4. `Matcher` - 44 edges
5. `scan()` - 39 edges
6. `Timeline` - 39 edges
7. `prepare_media()` - 36 edges
8. `ConformModel` - 34 edges
9. `MediaFile` - 32 edges
10. `_timeline()` - 23 edges

## Surprising Connections (you probably didn't know these)
- `EngineEvent` --implements--> `Protocolo motor-app (CLI y eventos JSON por líneas)`  [INFERRED]
  Conformig2AAF/Engine/EngineEvent.swift → SPECS.md
- `_wave_summary()` --implements--> `Summary del descriptor con fmt PCM simple`  [INFERRED]
  engine/conform2aaf/writers/aaf.py → SPECS.md
- `Hoja de ruta M2: medios (MXF, embeber, partir, 32f a PCM, remuestreo, reenlace)` --semantically_similar_to--> `Trabajo pendiente`  [INFERRED] [semantically similar]
  docs/superpowers/specs/2026-11-01-conform2aaf-m1-design.md → SPECS.md
- `Hoja de ruta M3: formatos (leer AAF, escribir XML/FCPXML)` --semantically_similar_to--> `Trabajo pendiente`  [INFERRED] [semantically similar]
  docs/superpowers/specs/2026-11-01-conform2aaf-m1-design.md → SPECS.md
- `CLAUDE.md (instrucciones del proyecto)` --references--> `ConformModel`  [EXTRACTED]
  CLAUDE.md → Conformig2AAF/ConformModel.swift

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Cadena de evidencias para enlazar clips con WAV** — specs_evidencia_nombre, specs_evidencia_tc, specs_evidencia_fecha_hora, specs_evidencia_cinta_escena_toma, specs_eleccion_manual [EXTRACTED 1.00]
- **Adaptaciones de medios y AAF forzadas por Pro Tools** — specs_partir_a_mono, specs_identidad_unica_canal, specs_float_a_pcm24, specs_localizador_volumen, specs_summary_fmt_pcm, specs_nunca_sobrescribe [EXTRACTED 1.00]
- **Pipeline de conformado: lista, modelo común, enlace, preparación y AAF** — specs_modelo_timeline, specs_enlace_clip_fichero, specs_modos_de_medios, specs_aaf_salida [INFERRED 0.95]
- **Multi-Resolution App Icon Set** — conformig2aaf_assets_xcassets_appicon_appiconset_icon_1024_image, conformig2aaf_assets_xcassets_appicon_appiconset_icon_512_image, conformig2aaf_assets_xcassets_appicon_appiconset_icon_256_image, conformig2aaf_assets_xcassets_appicon_appiconset_icon_128_image, conformig2aaf_assets_xcassets_appicon_appiconset_icon_64_image, conformig2aaf_assets_xcassets_appicon_appiconset_icon_32_image, conformig2aaf_assets_xcassets_appicon_appiconset_icon_16_image [INFERRED 0.95]

## Communities (30 total, 5 thin omitted)

### Community 0 - "Timeline Model and EDL Reader"
Cohesion: 0.06
Nodes (53): emit(), main(), _prepare(), report(), _tc(), _parse_date(), parse_ixml(), _parse_time() (+45 more)

### Community 1 - "WAV Preparation and RIFF"
Cohesion: 0.08
Nodes (54): _is_float(), prepare_media(), split_wav(), head_is_rf64(), NotAWav, parse_bext_description(), read_chunks(), read_wav() (+46 more)

### Community 2 - "Clip Matching and Dates"
Cohesion: 0.07
Nodes (26): date_from_name(), _find_date(), time_from_name(), _valid_date(), clip_date(), _date_agrees(), file_date(), _narrow() (+18 more)

### Community 3 - "Audio Conversion and Dependencies"
Cohesion: 0.07
Nodes (25): audioconv_path(), AudioToolMissing, convert_pcm24(), ConvertStats, measure_peak(), _channel_tag(), _ixml_gain_note(), _mono_ixml() (+17 more)

### Community 4 - "Swift Engine Client and Events"
Cohesion: 0.06
Nodes (27): .canExport, ClipStatus, ambiguous, matched, missing, EngineClient, EngineError, .errorDescription (+19 more)

### Community 5 - "AAF Writer and CLI"
Cohesion: 0.08
Nodes (26): _boot_volume(), _locator(), locator_url(), test_locator_url_names_the_volume_first(), _picture_setup(), _poly_setup(), run(), _setup() (+18 more)

### Community 6 - "FCPXML Reader"
Cohesion: 0.10
Nodes (13): Clip, _build_tracks(), _channels(), _db(), read_fcpxml(), _Reader, _src(), _t() (+5 more)

### Community 7 - "Matcher Tests"
Cohesion: 0.18
Nodes (36): Matcher, scan(), clip(), dclip(), pclip(), test_a_single_tc_candidate_from_another_day_is_discarded_not_linked(), test_camera_reel_never_conflicts_with_sound_tape(), test_candidates_from_other_days_are_discarded() (+28 more)

### Community 8 - "Premiere XML Reader"
Cohesion: 0.11
Nodes (23): _file_hint(), _gain_db(), _int(), _nested_sources(), spans(), _path_from_url(), _position(), _rate() (+15 more)

### Community 9 - "App State and Engine Runs"
Cohesion: 0.14
Nodes (9): ConformModel, .canInspect, .hasWork, .inspectKey, .isEDL, .splitsToMono, .body, MediaFoldersView (+1 more)

### Community 10 - "App Shell and SwiftUI Views"
Cohesion: 0.15
Nodes (8): AppKit, Conformig2AAFApp, .body, ContentView, StatusCount, .body, SwiftUI, UniformTypeIdentifiers

### Community 11 - "Match Report Views"
Cohesion: 0.17
Nodes (8): ClipFileCell, MatchReportView, .body, ReportHeader, StatusIcon, .body, WarningsList, .body

### Community 12 - "Media and Picture Mode Options"
Cohesion: 0.15
Nodes (12): MediaMode, copy, embed, .id, .label, link, PictureMode, auto (+4 more)

### Community 13 - "AAF Writer Internals"
Cohesion: 0.23
Nodes (3): AAFWriter, _Defs, WriteResult

### Community 14 - "Project Rules and Architecture"
Cohesion: 0.20
Nodes (5): CLAUDE.md (instrucciones del proyecto), Protocolo motor-app (CLI y eventos JSON por líneas), pyaaf2 1.7.1, SPECS.md (especificaciones de Conformig2AAF), Timecode con fotogramas omitidos (29.97 y 59.94 DF)

### Community 15 - "Clip Linking Evidence"
Cohesion: 0.20
Nodes (11): Conformado de audio de producción a AAF (propósito de Conformig2AAF), Manipulación, limpieza y filtrado de listas de edición (EDL, AAF, XML, Pro Tools), Preservación de metadatos de audio (BWF, RIFF INFO, axml, iXML, XMP), Gestión de proyectos problemáticos (nombres duplicados, sin TC de cámara), Criterio de éxito del Hito 1, Verificación end-to-end del Hito 1, Chunks de metadatos WAV (bext, iXML, LIST/INFO, axml, XMP), Evidencia de enlace: cinta y escena/toma (iXML o bext) (+3 more)

### Community 16 - "App Icon Artwork"
Cohesion: 0.21
Nodes (12): Yellow-Orange Audio Waveform Bars, Film Strip with Sprocket Holes and Blue Frames (Picture Cuts), App Icon 1024 px, Picture-to-Audio Synchronization, Red Timeline Playhead, Rounded-Square Indigo Gradient Background, App Icon 128 px, App Icon 16 px (+4 more)

### Community 17 - "Export Section Views"
Cohesion: 0.17
Nodes (7): .body, ExportOptionsView, .body, ExportSection, .body, StepSection, .body

### Community 18 - "Icon Generator Script"
Cohesion: 0.25
Nodes (5): CoreGraphics, color(), draw(), linear(), Icono de la app (tira de película y forma de onda)

### Community 19 - "audioconv Swift Tool"
Cohesion: 0.24
Nodes (4): AudioToolbox, check(), fail(), floatFormat()

### Community 20 - "Roadmap and Pending Work"
Cohesion: 0.27
Nodes (10): Datos y reajuste (cambios de imagen, reenlace, lotes, atmósferas, ajedrez), Montaje y disposición de pistas (híbridas, canales prioritarios, alineación por forma de onda), Ableton (.als) fuera de alcance, Plan de diseño Hito 1: EDL / Premiere XML / FCPXML a AAF, Hoja de ruta M2: medios (MXF, embeber, partir, 32f a PCM, remuestreo, reenlace), Hoja de ruta M3: formatos (leer AAF, escribir XML/FCPXML), Hoja de ruta M4: producción (autosync, canales prioritarios, forma de onda), Hoja de ruta M5: edición (reajuste, lotes, atmósferas y ajedrez) (+2 more)

### Community 21 - "Match Report Filter"
Cohesion: 0.20
Nodes (8): ReportFilter, all, ambiguous, .id, .label, matched, missing, .status

### Community 22 - "Native Audio Conversion Rules"
Cohesion: 0.22
Nodes (3): Plan de pasos con TDD en el motor, audioconv (conversión de muestras con AudioToolbox), Pruebas del motor con pytest

### Community 23 - "App Flow and Match Table"
Cohesion: 0.22
Nodes (4): Elección manual de clips dudosos (--choose), Flujo de la aplicación (lista, audio, opciones, exportar), Nueva importación, Tabla de enlace (enlazado, dudoso, no encontrado)

### Community 24 - "Engine Build and Embedding"
Cohesion: 0.29
Nodes (5): PATH, build_engine.sh script, embed_engine.sh script, Compilación y embebido del motor, CPython 3.12.13 relocatable embebido (python-build-standalone, uv)

## Knowledge Gaps
- **62 isolated node(s):** `Observation`, `link`, `copy`, `embed`, `.id` (+57 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 197 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **5 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `CLAUDE.md (instrucciones del proyecto)` connect `Project Rules and Architecture` to `Swift Engine Client and Events`, `App State and Engine Runs`, `Clip Linking Evidence`, `Roadmap and Pending Work`, `Native Audio Conversion Rules`?**
  _High betweenness centrality (0.270) - this node is a cross-community bridge._
- **Are the 32 inferred relationships involving `FrameRate` (e.g. with `_prepare()` and `_tc()`) actually correct?**
  _`FrameRate` has 32 INFERRED edges - model-reasoned connections that need verification._
- **What connects `Observation`, `link`, `copy` to the rest of the system?**
  _62 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Timeline Model and EDL Reader` be split into smaller, more focused modules?**
  _Cohesion score 0.060198019801980196 - nodes in this community are weakly interconnected._
- **Why does `Protocolo motor-app (CLI y eventos JSON por líneas)` connect `Project Rules and Architecture` to `Timeline Model and EDL Reader`, `Swift Engine Client and Events`?**
  _High betweenness centrality (0.211) - this node is a cross-community bridge._
- **Are the 11 inferred relationships involving `Clip` (e.g. with `clip_date()` and `_date_agrees()`) actually correct?**
  _`Clip` has 11 INFERRED edges - model-reasoned connections that need verification._
- **Should `WAV Preparation and RIFF` be split into smaller, more focused modules?**
  _Cohesion score 0.08198757763975155 - nodes in this community are weakly interconnected._