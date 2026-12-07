# Industrialization and Technology Upgrading

These public study notes grew out of a 2026 group assignment in political economy. They compare industrialization paths and use Vietnam's semiconductor strategy to examine the difference between expanding production and developing the ability to design, test, and improve products. They draw on the [public source register](docs/sources.md).

## Seminar materials

The group compared early industrialization, late catch-up, planning, and export-oriented development, then applied the comparison to Vietnam. The files preserve the submitted Vietnamese text and citations. Teammates are credited by name, with their student IDs omitted from the public copies.

| Document | Format | Contents |
| --- | --- | --- |
| [Group report](artifacts/Industrialization-Seminar-Report.pdf) | PDF, 34 pages | Definitions, international cases, lessons for Vietnam, and references. |
| [Report source](report/main.typ) | Typst | Editable chapters, tables, diagrams, and bibliography for the public report. |
| [Presentation](artifacts/Industrialization-Seminar-Slides.pdf) | PDF, 40 slides | Seminar slides with charts, case comparisons, and linked sources. |
| [Editable presentation](artifacts/Industrialization-Seminar-Slides.pptx) | PowerPoint, 40 slides | Editable slide objects and speaker notes. |

Start with slides 24–30 for the comparison and the Vietnam data. Use the report for the longer case discussions and the bibliography. The [release downloads](https://github.com/lhlizdabezt/KinhTeChinhTri/releases/latest) include the three seminar files, their SHA-256 checksums, and the Typst report source.

![Bar chart of Vietnam's annual manufacturing value-added growth, 2019 through 2025](assets/vietnam-manufacturing-growth.png)

The chart reproduces the series on slide 27 in English. The National Statistics Office labeled the 2025 figure an estimate in its [January 2026 release, note 9](https://www.nso.gov.vn/tin-tuc-thong-ke/2026/01/thong-cao-bao-chi-tinh-hinh-kinh-te-xa-hoi-quy-iv-va-nam-2025/).

## Rebuild the report

Install [Typst](https://typst.app/) and Times New Roman. From the repository root, run:

```sh
typst compile --pdf-standard a-2u report/main.typ Industrialization-Seminar-Report.pdf
```

Typst fetches the pinned Codly packages on the first build. The rebuilt PDF has 34 pages and 88 links. The provided source uses the same public cover and preserves the original Vietnamese text and citation labels.

## Study notes

![Evidence chain for a manufacturing technology pilot: baseline, pilot, follow-up](assets/pilot-evidence.svg)

### Comparing industrialization paths

| Approach | Comparison question | Evidence to look for |
| --- | --- | --- |
| Early mechanization | How did factories, transport, and capital investment enable greater output? | Adoption of new production methods, links between producers and markets, and changes in labor productivity. |
| Later industrial catch-up | How did firms absorb imported technology and build the skills to improve it? | Technical training, domestic engineering work, supplier development, and exports requiring progressively more complex production. |
| Centrally coordinated investment | Which capabilities did focused investment build, and how were priorities revised? | Investment and output in selected industries, information used to allocate resources, and evidence of costs and bottlenecks. |
| Import substitution and export promotion | When did support for domestic production lead to firms that could compete in wider markets? | Access to inputs, unit costs, quality standards, external demand, and changes in domestic value added. |

These approaches overlap. Comparing cases requires a date range, a country or sector, a defined outcome, and a source that actually measures it. The [Asian Development Bank Institute comparison](docs/sources.md#east-asian-industrial-policy) gives historical examples of policy combinations.

### Vietnam's semiconductor industry

Decision 1018/QD-TTg sets out a semiconductor development strategy through 2030 with a vision to 2050. The decision gives policy direction. Investment announcements, factory output, domestic supplier qualifications, and the number of engineers able to perform specific work answer different questions. The [official strategy](docs/sources.md#semiconductor-strategy), [OECD survey](docs/sources.md#trade-investment-and-productivity), and [World Bank study](docs/sources.md#global-value-chains) provide context for distinguishing those measures.

For an engineering example, a packaging or test supplier can track progress through a customer's qualification milestones, yield measured on a defined set of runs, and the ability to repeat the process after a tool or material change. These are proposed evaluation measures. They describe what to collect for a case study and carry no estimate of current sector performance.

### Evaluating a technology pilot

1. Choose one process and define its problem, such as excessive rework, equipment downtime, or poor traceability.
2. Record baseline quality, output, and downtime for a stated period. Keep the denominator and units with each measure.
3. Pilot the change on a limited line or process. Document operator training, maintenance, and any changes in materials or production mix.
4. Compare the same measures after the pilot. Check whether the line sustains the change and whether local staff can diagnose recurring faults.
5. State what the evidence supports. Use the policy strategy for context and qualify any claim that requires broader data.

To regenerate the chart, install Matplotlib and run `python scripts/plot_manufacturing_growth.py` from the repository root. The script writes the PNG to `assets/`.
