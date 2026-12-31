# Projektstatistik / Project Statistics — Show-CommandTui400

## Methodik / Methodology

Profil 2 zählt Git-getrackte Texte einschließlich importierter Governance und
Wartung. Es misst Lieferdichte, keine Produktqualität oder persönliche Arbeitszeit.
Referenzen: 80 konservativ und 125 Zeilen/Arbeitstag nach dem belegten managed
C#-Entscheid in LH-01; native Grenzen bleiben getrennt. Noch keine belastbaren Implementierungsphasen.
Die neue LH-00-Prozessspezifikation wird über die Projektkonfiguration ausdrücklich
als Dokumentation gezählt; die Dateinamen-Heuristik würde `spec.md` sonst als Test zählen.

*Profile 2 includes tracked text, imported governance and maintenance tooling.
It measures delivery density, not quality or personal time. Reference values
are 80 and 125 lines/day after the evidenced LH-01 managed C# selection, with
separate native boundaries.
No implementation phase values are available. The project configuration explicitly
classifies the new LH-00 process specification as documentation; the filename
heuristic would otherwise count spec.md as a test.*

## Fortschreibungsprotokoll / Update Log

| Datum / Date | Arbeitspaket / Work package | Nachweis / Evidence |
|---|---|---|
| 2026-09-27 | Level-2-Einrichtung / Level-2 setup | Fünf Integrationen, 14 Presets, Registry, Hooks, CI und GitHub-Regeln; keine Produktimplementierung. / Five integrations, fourteen presets, registry, hooks, CI and repository rules; no product implementation. |
| 2026-09-28 | Authoring-Patch v0.3.5 / Authoring patch v0.3.5 | Veröffentlichtes Paket, unveränderte übrige Presets, Quellenbindung und Agentenparität; keine Lastenheft- oder Produktarbeit. / Published package, preserved other presets, source binding and agent parity; no intake or product work. [Nachweis / Evidence](maintenance/intake-authoring-v035.md). |
| 2026-09-28 | Lokales LH-00-Authoring / Local LH-00 authoring | DE/EN-Governance, acht unveröffentlichte Issue-Entwürfe, minimales Profil und ein validierter Intake; kein Commit oder Feature-Lauf. / Bilingual governance, eight unpublished issue drafts, a minimal profile and one validated intake; no commit or feature run. [Prüfungen und Grenzen / Checks and limits](lh00-validation.md). |
| 2026-09-28 | Veröffentlichung und Lieferung / Publication and delivery | Acht genehmigte Issues aktualisiert; Authoring-Artefakte für MergeAndSync geliefert. Review folgt getrennt. / Updated eight approved issues and delivered authoring artefacts through MergeAndSync; review follows separately. [Nachweis / Evidence](issue-publication.md). |
| 2026-09-28 | Gesondertes LH-00-Review / Separate LH-00 review | Ein Ziel, NeedsRemediation mit zwei Medium-Befunden; Ziel unverändert, keine Reparatur oder Umsetzung. / One target, NeedsRemediation with two Medium findings; target unchanged, no repair or implementation. [Historisches Review / Historical review](../specs/intake-review-archive/f0741205-05b7-42c5-8680-451c1483627d/intake-review-report.md). |
| 2026-09-28 | LH-00-Reparatur und unabhängiges erneutes Review / LH-00 repair and independent re-review | IR001–IR003 behoben, Ready ohne offene Befunde; neues Receipt mit Vorgängerarchiv, Issue 1 abgeglichen. Keine Prozess- oder Produktabnahme. / Resolved IR001–IR003, Ready with no open findings; successor receipt with predecessor archive, Issue 1 aligned. No process or product acceptance. [Nachweis / Evidence](lh00-repair-validation.md). |
| 2026-09-29 | LH-00-Prozessspezifikation / LH-00 process specification | Zwölf Quellanforderungen und neun Abnahmekriterien in einer DE/EN-Spezifikation mit 16 bestandenen lokalen Qualitätschecks; gültiger Input unverändert, keine Implementierung. / Twelve source requirements and nine acceptance criteria mapped in a bilingual specification with sixteen passed local quality checks; valid input unchanged, no implementation. [Spezifikation / Specification](../specs/001-lh00-intake-process/spec.md), [Nachweise / Evidence](../specs/001-lh00-intake-process/checklists/governance.md). |

| 2026-09-30 | LH-00-Planung und Anforderungsprüfung / LH-00 planning and requirements review | DE/EN-Plan mit Datenmodell, Verträgen und Prüfanleitung; 24 Anforderungsprüfpunkte nach direkter Dokumentkorrektur ausreichend beschrieben (Selbstprüfung). Überflüssige Kontextdatei entfernt. B-01 und praktische Prozessabnahme offen; keine Produktimplementierung. / Bilingual plan, data model, contracts and validation guide; 24 requirements checks adequately specified after document corrections (self-review). Redundant context file removed. B-01 and practical process acceptance remain open; no product implementation. [Plan](../specs/001-lh00-intake-process/plan.md), [Prüfung / Review](../specs/001-lh00-intake-process/checklists/process-quality.md). |

| 2026-10-01 | Gestufte LH-00-Abnahme und Aufgabenplanung / Staged LH-00 acceptance and task planning | Aktualisierter Intake mit Receipt, Vorgängerarchiven und unabhängigem Ready-Review; 65 DE/EN-Aufgaben. Analyze-Befunde C1/I1/I2 korrigiert, erneute Analyse ohne offene Befunde. Neun native CI-Jobs der B-01-Preset-Quellen bestanden; Release-Übernahme und Projektinstallation vor Serienaktivierung offen. Keine Prozessabnahme oder Produktimplementierung. / Updated intake with receipt, predecessor archives and independent Ready review; 65 bilingual tasks. Resolved C1/I1/I2; reanalysis found no open issues. Nine native CI jobs for B-01 preset sources passed; release adoption and project installation remain prerequisites for series activation. No process acceptance or product implementation. [Aufgaben / Tasks](../specs/001-lh00-intake-process/tasks.md), [Nachweis / Evidence](../specs/001-lh00-intake-process/checklists/tasks-validation.md), [CI-Lieferstand / CI delivery](../specs/001-lh00-intake-process/research.md#lieferstand-nach-quellenlieferung--update-after-source-delivery). |

| 2026-10-03 | Registrierung und Governance-Ausrichtung / Registration and governance alignment | Lokaler Klon und private Registry eingerichtet; zentrale DE/EN-Zeile und offene MSL-Klassifikation abgestimmt. Wartungs-Drift separat dokumentiert, keine Produktimplementierung. / Clone and private registry configured; align central bilingual row and undecided MSL; record maintenance drift separately, no product implementation. [Nachweis / Evidence](maintenance/registration-closeout-20261003.md). |

| 2026-10-03 | Koordinierter Governance-Pilot / Coordinated governance pilot | Fünf gebundene Preset-Updates, Wartungsdateien, Guidance-/Constitution-Abgleich und technische Regression; keine Produktimplementierung oder neue menschliche Freigabe. / Five bound preset updates, maintenance files, shared guidance and technical regression; no product implementation or new human approval. [Nachweis / Evidence](maintenance/coordinated-governance-oct03.md). |

| 2026-10-03 | Portabler Paritaetstest / Portable parity test | PurePosixPath korrigiert den Windows-Separatorvergleich im manifestgebundenen OpenCode-Test; ungueltige Pfade blockieren weiterhin. UpdateRequired fuer Nachweis, GeneratedUpdate fuer bestehende Statistik; kein Produkt-/Evidence-Delta. / Host-independent manifest parsing, unchanged safety gates and existing statistics methodology. |

| 2026-10-04 | Spec-Kit-Preflight dokumentiert / Documented Spec Kit preflight | Prüfreihenfolge nach fetch/pull, frische Start-Gates aus Issue #19 und offene Plattformnachweise; keine Automatisierung oder Produktimplementierung. / Post-fetch/pull checks, fresh start gates from issue #19 and open platform evidence; no automation or product implementation. [Nachweis / Evidence](planning/spec-kit-preflight-validation.md). |

| 2026-10-04 | Stabile Assurance-Veröffentlichung / Stable Assurance publication | codex/assurance-v013-stable-adoption; Dokumentationsübernahme der zentralen v0.1.3-Abnahme, unveränderte Paketbytes und 14er-Matrix. 0 Produkt-/0 Testzeilen, keine neue Produktfreigabe oder Implementierung; bestehende Statistik und Referenzen bleiben erhalten. / Documentation-only adoption, unchanged statistics methodology, no measured productivity claim. [Nachweis / Evidence](maintenance/assurance-v013-stable-publication.md). |

| 2026-10-05 | LH-00-Nachweise und Startprüfung / LH-00 evidence and preflight | Intake-Update mit bytegleichen Vorgängern, frisches unabhängiges Ready-Review, gezielter Plan-/Tasks-Abgleich und Analyze ohne offene Befunde. B-01-Releases und Integration wiederverwendet; lokales Codex-Routing aktualisiert, bestehende Git-Statistik mit Renderer fortgeschrieben. Keine Implementierung oder Prozessabnahme. / Governed intake refresh, independent Ready review, targeted planning reconciliation and clean analysis; reuse delivered B-01 tooling, refresh local routing and render existing statistics. No implementation or process acceptance. [Nachweis / Evidence](../specs/001-lh00-intake-process/checklists/preflight-20261005.md). |

| 2026-10-05 | Authoring v0.3.7: begrenzter Pilot / Bounded pilot | UpdateRequired: unveraenderliches Tag-ZIP, fuenf zentrale Matrizen/Vorlagen, installierte 14er-Matrix und aktuelle Quellen-/Guidance-Bindung; andere Presets und historische Receipts erhalten. Kein Produktlauf oder neue fachliche Abnahme. Geaenderte LH-00-Quellen erfordern gesondertes Update/Review vor dem Implementierungsstart; keine stille Hash-Promotion. Bestehende Statistikmethodik unveraendert. / Stable patch adoption and bounded technical validation, historical evidence preserved, fresh intake gates required before implementation. [Nachweis / Evidence](maintenance/intake-authoring-v037.md). |

| 2026-10-05 | LH-00: Quellenfrische nach Authoring v0.3.7 / Source freshness after Authoring v0.3.7 | Gesondertes Intake-Update mit erhaltener Identität und bytegleichen Archiven; vollständiges anderes Review, gezielter Spec-/Plan-/Tasks-Abgleich und Startchecks. Unveränderte Anforderungen und gestufte Abnahme, keine Implementierung oder Pilotfreigabe. Statistikmethodik 80/100 unverändert; vorhandener Renderer beim Lieferpaket. / Governed source refresh, exact lineage, independent review, targeted reconciliation and preflight; no implementation or acceptance, unchanged statistics method. [Nachweis / Evidence](../specs/001-lh00-intake-process/checklists/preflight-20261005-v037.md). |

| 2026-10-05 | PR #27: Nachweise nach Sprachreview / Evidence after language review | Zwei rein sprachlich geänderte gebundene Quellen mit neuem Update, bytegleichen Archiven und anderem vollständigem Review nachgeführt; Intake und Anforderungen unverändert. Statistik durch vorhandenen Renderer aktualisiert. / Governed provenance correction after two grammar-only source changes, exact archives and fresh separate review; unchanged intake and requirements, existing renderer. [Nachweis / Evidence](../specs/001-lh00-intake-process/checklists/preflight-20261005-v037.md#lieferkorrektur-nach-sprachreview--delivery-correction-after-language-review). |

| 2026-10-06 | LH-00: erneute Startvorbereitung / Renewed start preparation | Aktuelle Quellen-/Reviewbindung, lesendes Routing und Werkzeug-/Presetprüfungen belegt; datierten Statistikdrift nachvollziehbar eingeordnet. Autorisierte Lieferung mit bestehendem Renderer, unveränderter Methodik 80/100 und technischen Gates. Kein Implementierungsstart oder Prozessabnahme. / Current bindings, read-only routing and tool/preset checks; authorized renderer-based delivery with unchanged methodology and technical gates, no implementation or acceptance. [Nachweis / Evidence](../specs/001-lh00-intake-process/checklists/tasks-validation.md#erneute-startvorbereitung-am-2026-10-06--renewed-start-preparation). |
| 2026-10-06 | macOS-15 CI runner migration | CI-Matrizen und gemeinsame Guidance auf macOS 15 umgestellt; Linux-/Windows-Auswahl erhalten, Required-Check-Migration und exakte PR-CI als Liefergates. / Migrated CI labels and guidance; preserved other platforms and required exact-head CI proof. |

| 2026-10-06 | LH-00-Actions-Quellenaktualisierung IAD013 / LH-00 Actions source refresh IAD013 | Gewöhnliches Update mit 21 Quellen, bytegleichen Vorgängern und unabhängigem Ready-Review; 71 aktuelle Hashbindungen, gezielter Spec-/Plan-/Tasks-Abgleich und Analyze ohne offene Befunde. 65 Tasks bleiben offen; keine Implementierung oder Prozessabnahme. / Ordinary update, exact predecessors, independent Ready review, fresh bindings and clean targeted analysis; no implementation or process acceptance. [Entscheidung / Decision](planning/lh00-macos15-refresh-decisions.md), [Prüfungen / Checks](../specs/001-lh00-intake-process/checklists/tasks-validation.md). |

| 2026-10-06 | LH-00-Kernprozess T001–T045 / LH-00 core process | Lokale Grundlagen, fünf PowerShell-Imports mit Paritätsnachweisen, echte isolierte Create/Update/Review/Delete/Rollback-Fälle, gewöhnliche Intake-Updates und unabhängiges Ready-Review, Collection-Ready-Bootstrap und Mac-A-Teilnachweis. B-01 menschlich abgenommen; autorisierte Statistik-/PR-Lieferung. Begrenzte Pilotentscheidung und Vollabnahme bleiben offen. / Foundations, script imports/parity, isolated lifecycle and recovery proofs, traceable intake generations, fresh independent Ready, collection bootstrap and Mac A proof. B-01 accepted; delivery authorised, pilot/full acceptance separate. [Liefernachweis / Delivery](validation/lh00/delivery.md). |

| 2026-10-07 | T045: begrenzte Pilotfreigabe / Limited pilot permission | Ausdrücklichen Owner-Entscheid mit unabhängiger Mac-A-Bewertung und bestandenen Vorgängergates dokumentiert; T045 abgeschlossen, 45/65 Tasks erledigt. Einzelpiloten benötigen eigene Aufträge; vollständige Prozessabnahme bleibt offen. / Recorded explicit owner permission against the distinct Mac A assessment and passed prerequisite gates; T045 complete, 45/65 tasks done. Individual pilots need separate requests; full process acceptance stays open. [Abnahme / Acceptance](validation/lh00/acceptance.md). |

| 2026-10-07 | Quellenaktualisierung vor LH-01 / Source refresh before LH-01 | Issue #2 und aktuelle Übersichten nach Kernprozess/T045 abgeglichen; C# als offene LH-01-Prüfoption, gewöhnliche Intake-/Seriengenerationen und anderes Review. Historische Nachweise erhalten, keine Produktimplementierung. / Updated issue and current introductions, language remains for LH-01, traceable generations and distinct review; preserve historical evidence, no product run. [Entscheidung / Decision](planning/lh01-source-refresh-decisions.md). |

| 2026-10-09 | LH-01 Startvorbereitung T001–T017 / LH-01 readiness | Getrennte ADRs, Security-/Architekturstart, angewendete Registerausrichtung C#/msl, reguläre Updates beider Intakes und vollständige andere Ready-Reviews; Analyze ohne offene Befunde. 17/63 Aufgaben, kein Produktcode/keine Vollabnahme; autorisierte Lieferung und Renderer mit Referenz80/125. / Separate ADR/security/architecture preparation, bounded registry application, ordinary updates and distinct complete reviews; no product or full acceptance. [Liefernachweis / Delivery](validation/lh01/readiness-delivery.md). |

| 2026-10-09 | LH-01 Herkunft und Zeitbezug / Provenance and time context | Drei nachträgliche Copilot-Befunde aus PR #42 korrigiert; exakte historische Links, DE/EN-Sprachstand, LH-00-Zeitbezug. Reguläre Update-/Review-Nachfolger und Serienhasharchiv, unveränderte Anforderungen/Ready-Eligible; keine Produktimplementierung. / Three late review findings corrected, exact lineage and independent reviews, unchanged requirements/status; no product implementation. [Nachweis / Evidence](validation/lh01/readiness-delivery.md). |

| 2026-10-09 | LH-01 Lieferautorität / Delivery authority | Zwei Receipt-Befunde in PR #43 korrigiert: lokale Authoring-Mutation und separat beauftragtes MergeAndSync getrennt; reguläre Herkunftsnachfolger mit anderen vollständigen Reviews, unveränderte fachliche Anforderungen/Serienbytes. / Correct two receipt findings through ordinary provenance successors and distinct full reviews; separate authoring and delivery authority, unchanged domain requirements/series. [Nachweis / Evidence](validation/lh01/readiness-delivery.md). |

| 2026-10-10 | LH-01 Produktkern T018–T036 / Product core | Managed Cmdlet, Guards, eigene OS-Leases, geprüfte Mac-A-Rückkehr und Plattformdriver; 36/63 Tasks erledigt. Plattform-/A11Y-Abnahme und ausführbare Hand-offs bleiben offen. / Managed cmdlet, guards, native leases, bounded Mac A proof and driver; practical acceptance and executable hand-offs remain open. [Nachweis / Proof](validation/lh01/session-terminal.md). |

| 2026-10-10 | Drei Preset-Patches / Three preset patches | UpdateRequired: Security 0.7.1, Architecture 0.6.2 und Sequencing 0.2.8 mit unveraenderlichen Quellenbindungen, 14er-Profil und aktuellen Guidance-/Template-Versionen; andere Presets und historische Receipts erhalten. Kein Produktlauf oder neue fachliche Freigabe; bestehender Statistik-Renderer und unveraenderte Methodik. / Bounded patch adoption, exact source bindings and current guidance; preserve history, no product run or new acceptance. [Nachweis / Evidence](maintenance/preset-patches-2026-10-10.md). |

| 2026-10-12 | LH-01 Tastaturaktionen T037–T044 / Keyboard actions | Aktionswhitelist, Kontextprüfung, vollständige Belegungen/Remaps, Navigation, Hilfe und nicht verfügbare Folgeaktionen; 44/63 Aufgaben. Gewöhnliche bytegleiche Intake-Updates und andere Ready-Reviews; begrenzte Mac-A-Produktnachweise, keine fremde Plattform-/A11Y-Abnahme. / Action/context controls, remaps, navigation and local help; traceable provenance and distinct reviews; bounded Mac A evidence only. [Nachweis / Proof](validation/lh01/keyboard-actions.md). |

| 2026-10-14 | LH-01 Textzustand/Größe/Sicherheitsgrenzen T045–T052 / Text state, size and security | Sichere DE/EN-Ressourcen, Resize mit Werterhalt, kleine Ansicht und öffentliche Negativfälle;52/63Aufgaben, begrenzte Mac-A-Produktnachweise. Fremde Prüfstände und volle Abnahme bleiben offen. / Safe bilingual text, resize/recovery and negative public boundaries;52/63tasks, bounded local proof only. [Nachweis / Proof](validation/lh01/text-state-checks.md). |
| 2026-10-14 | LH-01 Plattformprüfstand T053/T054 / Platform test stand | Frischer Mac-A-Produktnachweis, Windows-ConPTY mit einzeln geprüfter Streamumleitung, 60 gebundene Zielkommandos und native Linux-/Windows-CI. T053 abgeschlossen; echte Zielhosts und anderes Ergebnisreview in T054 offen. / Fresh Mac A proof, native ConPTY, exact stand/commands and bounded native CI; actual target evidence remains open. [Plattformmatrix / Matrix](validation/lh01/platform-matrix.md). |

| 2026-10-15 | LH-01 portable IDEs und sichtbarer Text / Portable IDEs and visible text | NuGet-Kompilierreferenz statt Hostpfad, Solution und DE/EN-Einrichtung; lesbare Hilfe/Status und Mac-A-Nachprüfungen. Fremdsysteme und volle Abnahme bleiben getrennt. / NuGet compile reference, portable solution, setup and visible help/status; bounded Mac A rechecks only. [Nachweis / Evidence](validation/lh01/ide-portability.md). |

| 2026-10-15 | LH-01 Prüfstandsrefresh / Test stand refresh | Neuer unveränderlicher Prüfcommit, vollständiger Mac-A-Nachweis, 65 Quellbindungen und aktualisierte Host-/IDE-Prompts; Zielausführung/Abnahme bleibt getrennt. / New pinned stand, complete Mac A proof, bindings and updated host/IDE prompts; no target acceptance. [Nachweis / Evidence](validation/lh01/platform-refresh-20261015.md). |

| 2026-10-18 | Begrenzter 14-Preset-Patch-Rollout / Bounded fourteen-preset patch rollout | Branch `codex/fourteen-preset-patch-rollout`, Basis `1c83f2b`; vierzehn veroeffentlichte Pakete, aktuelle Guidance und Quellenbindungen gemeinsam aktualisieren. Neuer rein technischer Assurance-Kontext mit vier getrennten Gates und Nullschreibnachweis; keine Erneuerung historischer LH-01-Abnahme oder Intake-Receipts. Produktcode fehlt: Produkt-Build/Test/TUI-Smoke kein Pass. Matrix-/Paritaets-/Security-/Analyse-/Statistik- und exakte CI-Gates vor MergeAndSync; Ergebnisse im Liefer-PR. Keine Community-/weitere Flotten-/Produktfreigabe, keine gemessene KI-Produktivitaet. / Update fourteen immutable packages and bounded technical evidence, preserving feature history and unchanged statistics methodology. Validate applicable governance gates before exact-head delivery, without claiming absent product regression or implementation authority. |
| 2026-11-03 | Model Routing Governance 0.2.1 | UpdateRequired: hashgebundenes Release, ein Preset aktualisiert, andere 13 erhalten; vollständige Resolver-Ressourcen und Root-/Preset-Parität geprüft. Keine Modellaufrufe oder Profilmigration. / Hash-bound release, one preset updated, other 13 preserved; complete runtime closure and root/preset parity verified. No inference or profile migration. [Evidence](maintenance/model-routing-v021-installation.md). |
| 2026-11-03 | Model Routing Governance 0.2.3 | UpdateRequired: hashgebundenes Release mit strukturiertem Harness-Rückkanal und kanonischem Adapterpfad, ein Preset aktualisiert, andere 13 erhalten; vollständige Resolver-Ressourcen und Root-/Preset-Parität geprüft. Keine Modellaufrufe oder Profilmigration. / Hash-bound release with structured harness result transport and canonical adapter path, one preset updated, other 13 preserved; complete runtime closure and root/preset parity verified. No inference or profile migration. [Evidence](maintenance/model-routing-v023-installation.md). |
| 2026-11-05 | Model Routing 0.2.6 und Autonomous Run 0.4.10 | N/A | N/A | N/A | UpdateRequired: zwei hashgebundene Presets installiert, andere zwölf erhalten; Matrix, Payloads und lokale Verträge grün. Keine Modellaufrufe oder Profilmigration. / Two hash-bound presets installed, other twelve preserved; matrix, payload and local contracts passed. No model calls or profile migration. [Evidence](maintenance/model-routing-v026-installation.md). |

### 2026-10-20 - GSDB 3.4.4 / Assurance 0.1.5 Pilot

DE: Manifestgebundene GSDB-Übernahme aus Level 0 d9898356, 157 IDs erhalten;
Assurance 0.1.5 gezielt integriert, andere 13 Pakete und historische Evidence erhalten.
[Nachweis / Evidence](maintenance/gsdb-344-pilot-2026-10-20.md).
EN: Bounded source/preset adoption and new project evidence; no product or fleet acceptance.

### 2026-10-21 - LH-00/LH-01 Quellen- und Reviewupdate / Source and review update

Gewöhnliche Intake-Updates nach PR #52, 50 einzelne GSDB-Kontrollzuordnungen, Vorgängerarchive und unabhängige Reviews; gezielter Spec-/Plan-/Tasks-Abgleich. Keine Produktimplementierung oder neue Plattformbindung. / Ordinary source updates, individual control mapping, exact archives and distinct reviews with targeted technical alignment; no implementation or platform rebind. [Nachweis / Evidence](../specs/001-lh00-intake-process/checklists/tasks-validation.md).

### 2026-10-24 - Dokumentations-Pilotrollout / Documentation pilot rollout

Vierzehn veröffentlichte Pakete aus Level 0 ded29751, vollständige native Agentenkomposition, getrennte technische Evidence und erhaltene Intakehistorie. Keine Produktimplementierung oder neue Abnahme. / Fourteen published packages, complete native agent composition, separate technical evidence and preserved intake history. No implementation or new acceptance. [Nachweis / Evidence](maintenance/preset-documentation-rollout-2026-10-24.md).

### 2026-10-25 - LH-00/LH-01 Dokumentations-Quellenupdate / Documentation source refresh

Gewöhnliche Updates mit exakten Vorgängerarchiven, aktuellen Leserpfaden und unabhängigen Reviews; Spec/Plan/Tasks gezielt abgeglichen, keine neuen Umsetzungstasks oder Produkt-/Plattformabnahme. / Ordinary lineage-preserving source updates, current reader paths and distinct reviews with targeted technical alignment; no new implementation tasks or acceptance. [Nachweis / Evidence](../specs/001-lh00-intake-process/checklists/tasks-validation.md).

### 2026-10-29 - Storage-Check-only-Make-Härtung / Storage check-only Make hardening

DE: Der gemeinsame cc65-Storage-Adapter startet in Check-only, Dry-run sowie
Dirty-/Busy-Updates kein projektgesteuertes Make mehr. Sechzehn gezielte
Vertragstests bestanden. Documentation Impact: UpdateRequired; die Manpage
beschreibt die sichere Modusgrenze. Statistik ist Git-basierte Transparenz,
keine gemessene KI-Produktivität.

EN: The shared cc65 storage adapter no longer starts project-controlled Make
in check-only, dry-run, or dirty/busy updates. Sixteen focused contract tests
passed. Documentation Impact: UpdateRequired; the man page documents the safe
mode boundary. Statistics provide Git-based transparency, not measured AI
productivity.

### 2026-11-03 - Dependabot-Wartung / Dependabot maintenance

DE: Branch `codex/dependabot-maintenance-20261103`, Arbeitsfenster 2026-11-03.
Repository-spezifische Versions-/Sicherheitsgruppen und zweisprachige
Wartungshinweise ergaenzt. Kein Produktions- oder Testcode geaendert;
Konfigurations-/Dokumentationsumfang ist im PR-Diff belegt. Profil 2 wird
aus der committed Inhaltsrevision gerendert; bestehende Referenzen bleiben.
YAML/Schema, Manifestabdeckung, Policy, Dokumentation, Liefermenge und
Secret-Scan bestanden. Hosted-Checks werden am PR verfolgt. Keine Pakete
aktualisiert; Git-basierte Statistik misst keine KI-Zeitersparnis.

EN: Branch `codex/dependabot-maintenance-20261103`, work window 2026-11-03.
Adds repository-specific version/security groups and bilingual maintenance
guidance. No production or test code changed; the PR diff records the exact
configuration/documentation scope. Profile 2 is rendered from the committed
content revision with existing references. YAML/schema, manifest coverage,
policy, documentation, delivery scope and secret scan passed. Hosted checks
are tracked on the PR. No packages updated; Git statistics do not measure
AI time savings.

### 2026-11-09 - Dependabot PR #69 / Dependabot maintenance

DE: Branch codex/dependabot-repair-20261109-show-commandtui400--69; sichtbares Wartungsfenster 09.11.2026, keine
Stoppuhrmessung. chore(deps): bump actions/setup-dotnet from 6.0.0 to 6.1.0 in the github-actions-minor-patch group. Dokumentationsentscheidung: NoUpdateRequired
fuer die technische Aenderung; GeneratedUpdate fuer beide vorhandenen
Statistikprofile. Bestehende Referenzwerte bleiben erhalten. Die beobachtete
Liefermenge ist keine Messung von Lernleistung oder KI-Zeitersparnis.
Aktuelle Head-/Plattform-Pruefungen sind vor dem Merge erforderlich.
Owner: Repository-Maintainer; Source-only, kein Home-Sync.

EN: Branch codex/dependabot-repair-20261109-show-commandtui400--69; observable maintenance window 9 November 2026,
not stopwatch time. chore(deps): bump actions/setup-dotnet from 6.0.0 to 6.1.0 in the github-actions-minor-patch group. Documentation impact: NoUpdateRequired for
the technical change; GeneratedUpdate for the existing statistics profiles.
Existing references remain unchanged. Delivery volume is not a measurement
of learning outcomes or AI time savings. Current head/platform checks are
required before merge. Owner: repository maintainer; source-only, no Home sync.
### 2026-11-12 - Intake Sequencing Governance v0.2.13

DE: Ausschliesslich Intake Sequencing Governance auf das gepruefte
Dokumentationspatch 0.2.13 aktualisiert. Die anderen 13 Presets und alle
Runtime-Vertraege bleiben erhalten. Matrizen und Hash-Locks fortgeschrieben;
Nachweis: [Rollout](maintenance/intake-sequencing-v0213-rollout-2026-11-12.md).
Documentation Impact: UpdateRequired; Statistikblock: GeneratedUpdate.
Owner: Thorsten Hindermann. Git-Aktivitaet ist keine Stoppuhrmessung.

EN: Updated only Intake Sequencing Governance to documentation patch 0.2.13,
retaining the other thirteen packages and runtime contracts. Updated matrices
and source/installed bindings; see the linked rollout record. Statistics are
generated from the existing methodology, not measured working time.

### 2026-11-12 — Sicherheitsrichtlinie / Security policy

DE: Genehmigte Sicherheitsrichtlinie DE zuerst/EN danach auf CEFR-B2-Niveau
harmonisiert, projektspezifische Grenzen und bestehende Reaktionsziele erhalten.
Private Advisory-Links und Sprach-/Überschriftenstruktur geprüft.
Documentation Impact: UpdateRequired; Nachweis unter
`docs/documentation-impact/security-policy-2026-11-12.json`.
Keine Produktlogik geändert; CodeQL unter Tools wird nach Lieferung separat
eingerichtet. Keine AI-Scan-Aktivierung oder neue praktische A11Y-Abnahme.

EN: Harmonised the approved German-first/English-second security policy at
CEFR B2, preserving project boundaries and existing response targets. Checked
private advisory links, language boundaries and heading structure.
Documentation Impact: UpdateRequired; see the evidence path above.
No product logic changed; CodeQL under Tools is configured separately after
delivery. No AI Scan activation or new practical accessibility acceptance.

### 2026-11-13 — Gemeinsame Preset-Sicherheitswartung / Shared preset security maintenance

Vierzehn veroeffentlichte Patch-Releases sind ueber echte Quellen- und Installationsbindungen uebernommen. Gemeinsame Workflow-Rechte sind explizit begrenzt; Produktlogik und Lifecycle bleiben unveraendert. Offene CodeQL-Belegluecken bleiben offen, ohne automatische Alert-Verwerfung.

Fourteen published patches are recorded through real source and installed bindings. Shared workflow permissions are explicitly restricted; product logic and lifecycle remain unchanged. Open CodeQL evidence gaps remain open without automatic alert dismissal.

Documentation Impact: UpdateRequired; [Wartungsnachweis / maintenance evidence](maintenance/shared-security-rollout-2026-11-13.md).

### 2026-11-13 — Intake Authoring 0.3.14 / Intake-Authoring-Folgekorrektur

DE: Die geprüfte Patch-Version 0.3.14 ergänzt den Sicherheitsrollout; Quellen- und Installationsbindungen sowie kompatible Nachweise bleiben getrennt nachvollziehbar. Keine neue Produktfunktion oder menschliche Sicherheitsabnahme.

EN: Verified patch 0.3.14 supplements the security rollout; source, installation and compatible evidence remain separately traceable. No new product feature or human security acceptance.

Documentation Impact: UpdateRequired; [Nachweis / evidence](maintenance/shared-security-rollout-2026-11-13.md).

### 2026-11-13 — npm-Agent-Proben begrenzt / Bound npm agent probes

DE: Die verteilten Wartungsskripte begrenzen npm-Agent-Proben vor der Ausfuehrung. TinyPl0 behaelt seine ausdrueckliche Freigabe fuer alternative Registries. Es wird kein Spec-Kit-Lauf hinzugezaehlt.

EN: Distributed maintenance scripts bound npm agent probes before execution. TinyPl0 retains its explicit opt-in for alternate registries. No Spec Kit run is added.

Documentation Impact: UpdateRequired; [Nachweis / evidence](maintenance/shared-security-rollout-2026-11-13.md).

+### 2026-11-13 — npm-Cachepfad gebunden / Bound npm cache path

DE: Die verteilte Speicherwartung liest den tatsächlich konfigurierten
npm-Cachepfad, prüft ihn innerhalb des Home-Verzeichnisses und bindet genau
diesen Pfad an verify und clean. Eine abweichende Projekt-.npmrc kann die
spätere Bereinigung nicht mehr umleiten. Kein Spec-Kit-Lauf wird ergänzt.

EN: Distributed storage maintenance reads npm's effective cache path, checks
it inside home, and binds that exact path to verify and clean. A different
project .npmrc path can no longer redirect the later cleanup. No Spec Kit run
is added.

Documentation Impact: UpdateRequired; [Nachweis / evidence](documentation-impact/npm-cache-boundary-2026-11-13.json).

### 2026-11-29 — Linux ARM64 für LH-01 / Linux ARM64 for LH-01

DE: Der Linux-Terminaladapter unterstützt glibc auf ARM64. In der Ubuntu-Sandbox
entsprachen alle 20 LH-01-Prüffälle ihrer Erwartung. Der Produktworkflow prüft
künftig drei PowerShell-Versionen auf Ubuntu 26.04 ARM64.

EN: The Linux terminal adapter supports glibc on ARM64. All 20 LH-01 cases met
their expectations in the Ubuntu sandbox. The product workflow adds three
PowerShell versions on Ubuntu 26.04 ARM64.

Documentation Impact: UpdateRequired; [Anleitung und Nachweis / guide and evidence](lh01/session-and-terminal.md#ubuntu-2604-arm64).

### 2026-11-29 — LH-01-Prüfläufe auf `main` / LH-01 checks on `main`

DE: Der LH-01-Nachweis verlinkt die erfolgreichen ARM64-Produktjobs und die
GSDB-Regression auf Merge-Commit `c5ed07e`.

EN: The LH-01 evidence links the successful ARM64 product jobs and GSDB
regression on merge commit `c5ed07e`.

Documentation Impact: UpdateRequired; [GitHub-Nachweis / GitHub evidence](lh01/session-and-terminal.md#github-nachweis-auf-main--github-evidence-on-main).

## Gesamtstatistik / Overall Statistics

<!-- project-statistics-v2:begin -->

Profil 2 verwendet Git-getrackte Textdateien und sichtbare Git-Aktivitaet. Die Werte beschreiben Lieferdichte, keine persoenliche Arbeitszeit.

*Profile 2 uses Git-tracked text files and visible Git activity. The values describe delivery density, not personal working time.*

| Kennzahl / Metric | Wert / Value |
|---|---:|
| Textbasis / Text base | 414995 lines |
| Textdateien / Text files | 3047 |
| Beobachtbarer Zeitraum / Observable period | 2026-01-04..2026-12-31 |
| Aktivtage / Active days | 38 |
| Relevante Commits / Relevant commits | 135 |
| Zeilen je Aktivtag / Lines per active day | 10920.9 |
| Peak-Tag im Fenster / Peak day in window | 2026-09-27 / 97728 |
| Peak-Woche im Fenster / Peak week in window | 2026-10-04 / 159392 |
| Laengste Serie / Longest streak | 8 days |
| Speedup vs. 80 lines/day | 136.5x |
| Speedup vs. 125 lines/day | 87.4x |
| Methodik / Methodology | v2; source `4ff81027938f` |

### Artefaktmix / Artifact Mix

```text
Produktiv / Production          [#...................]   0.4% | 1690
Tests                           [#...................]   2.8% | 11495
Dokumentation / Documentation   [###############.....]  72.5% | 301044
Skripte / Scripts               [##..................]   8.4% | 35033
Konfiguration / Configuration   [###.................]  15.7% | 65272
Daten und Medien / Data and media [....................]   0.0% | 0
Sonstiger Text / Other text     [#...................]   0.1% | 461
```

Die Balken teilen die aktuelle getrackte Textbasis in stabile Kategorien. Prozent und Zeilenwert sind die genaue, textorientierte Aussage.

*The bars split the current tracked text base into stable categories. Percentages and line counts provide the exact text-first result.*

### Tagesaktivitaet / Daily Activity

```text
Wochen / Weeks 01..26 | 2026-01-04..2026-07-04
So/Su  0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
Mo/Mo  0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
Di/Tu  0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
Mi/We  0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
Do/Th  0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
Fr/Fr  0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
Sa/Sa  0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
```

```text
Wochen / Weeks 27..52 | 2026-07-05..2027-01-02
So/Su  0 0 0 0 0 0 0 0 0 0 0 0 4 3 0 4 4 0 4 0 0 2 0 0 0 0
Mo/Mo  0 0 0 0 0 0 0 0 0 0 0 0 4 4 4 0 0 0 1 0 3 0 0 1 0 0
Di/Tu  0 0 0 0 0 0 0 0 0 0 0 0 3 4 0 4 0 4 0 0 0 0 0 0 1 0
Mi/We  0 0 0 0 0 0 0 0 0 0 0 0 3 4 4 4 0 0 0 0 0 0 0 2 0 0
Do/Th  0 0 0 0 0 0 0 0 0 0 0 0 4 4 4 0 2 4 3 0 0 0 0 0 0 4
Fr/Fr  0 0 0 0 0 0 0 0 0 0 0 0 0 4 3 0 0 0 4 1 0 0 0 4 0 -
Sa/Sa  0 0 0 0 0 0 0 0 0 0 0 0 4 4 0 4 2 0 0 0 0 0 0 0 0 -
```

DE: 0 = keine Aenderung; 1 = 1..79; 2 = 80..399; 3 = 400..1599; 4 = 1600+ geaenderte Textzeilen; - = noch nicht abgelaufen.

*EN: 0 = no change; 1 = 1..79; 2 = 80..399; 3 = 400..1599; 4 = 1600+ changed text lines; - = not elapsed.*

### Wochenvolumen / Weekly Volume

```text
Wochen / Weeks 01..26 | 2026-01-04..2026-07-04
Keine Aktivitaet / No activity
```

```text
Wochen / Weeks 27..52 | 2026-07-05..2027-01-02
  cap 200000 | . . . . . . . . . . . . . . . . . . . . . . . . . .
      166667 | . . . . . . . . . . . . . . . . . . . . . . . . . .
      133333 | . . . . . . . . . . . . . # . . . . . . . . . . . .
      100000 | . . . . . . . . . . . . # # . . . . . . . . . . . .
       66667 | . . . . . . . . . . . . # # . . . . . . . . . . . .
       33333 | . . . . . . . . . . . . # # # # . . . . . . . . . .
           0 +-----------------------------------------------------
```

Das Wochenvolumen zeigt Additionen plus Loeschungen. Es ist Aenderungsaktivitaet, nicht die aktuelle Groesse des Repositories.

*Weekly volume shows additions plus deletions. It represents change activity, not the current repository size.*

### Kumulative Entwicklung / Cumulative Development

```text
Wochen / Weeks 01..26 | 2026-01-04..2026-07-04
Keine Aktivitaet / No activity
```

```text
Wochen / Weeks 27..52 | 2026-07-05..2027-01-02
  cap 500000 | . . . . . . . . . . . . . . . . . . . . . . . . . .
      416667 | . . . . . . . . . . . . . . . . . . # # # # # # # #
      333333 | . . . . . . . . . . . . . . # # # # # # # # # # # #
      250000 | . . . . . . . . . . . . . # # # # # # # # # # # # #
      166667 | . . . . . . . . . . . . . # # # # # # # # # # # # #
       83333 | . . . . . . . . . . . . # # # # # # # # # # # # # #
           0 +-----------------------------------------------------
```

Die kumulative Kurve summiert nur das Brutto-Aenderungsvolumen im Fenster. Sie darf nicht als aktuelle Codebasis gelesen werden.

*The cumulative curve sums gross change volume within the window only. It must not be read as the current code base.*

### Monatsvolumen / Monthly Volume

```text
Last 12 calendar months
  cap 500000 | . . . . . . . . . . . .
      416667 | . . . . . . . . . . . .
      333333 | . . . . . . . . . . . .
      250000 | . . . . . . . . . # . .
      166667 | . . . . . . . . . # . .
       83333 | . . . . . . . . # # . .
           0 +-------------------------
```

Es liegen keine belastbaren Phasendaten vor. Deshalb zeigt dieses Diagramm Monate und erfindet keine Projektphasen.

*No reliable phase series is available. This chart therefore shows months and does not invent project phases.*

### Beschleunigungsfaktoren / Acceleration Factors

```text
Scale: 0..200x
80 lines/day       [##############......] 136.5x
125 lines/day      [#########...........] 87.4x
```

Die Faktoren vergleichen sichtbare Lieferdichte mit den dokumentierten manuellen Referenzen. Sie messen keine Arbeitszeit.

*The factors compare visible delivery density with documented manual references. They do not measure working time.*

### Durchsatzvergleich / Throughput Comparison

```text
Scale: 0..20000 lines/day
Experienced manual [#...................] 80
Thorsten solo      [#...................] 125
Visible repository [###########.........] 10920.9
```

Die gemeinsame Skala vergleicht Referenzen und sichtbare Lieferdichte. Sie schreibt die Git-Aktivitaet keiner Person oder KI pauschal zu.

*The common scale compares references with visible delivery density. It does not attribute Git activity to a person or AI by default.*

### Textalternative / Text Alternative

DE: Das Fenster beginnt am 2026-01-04 und endet am 2026-12-31. Es enthaelt 38 aktive und 324 inaktive vergangene Tage. Peak-Tag: 2026-09-27 / 97728. Peak-Woche: 2026-10-04 / 159392. Laengste Serie: 8 Tage (2026-10-03..2026-10-10).

*EN: The window starts on 2026-01-04 and ends on 2026-12-31. It contains 38 active and 324 inactive elapsed days. Peak day: 2026-09-27 / 97728. Peak week: 2026-10-04 / 159392. Longest streak: 8 days (2026-10-03..2026-10-10).*

| Monat / Month | Geaenderte Textzeilen / Changed text lines |
|---|---:|
| 2026-01 | 0 |
| 2026-02 | 0 |
| 2026-03 | 0 |
| 2026-04 | 0 |
| 2026-05 | 0 |
| 2026-06 | 0 |
| 2026-07 | 0 |
| 2026-08 | 0 |
| 2026-09 | 109576 |
| 2026-10 | 296001 |
| 2026-11 | 32137 |
| 2026-12 | 30495 |

<!-- project-statistics-v2:end -->
