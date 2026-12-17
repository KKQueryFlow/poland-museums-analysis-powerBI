# Museums in Poland: Attendance Recovery After 2020

**Question:** How did museum attendance recover across Polish voivodeships
after the pandemic, and how does it relate to population and the number of museums?

![Overview](docs/screenshots/overview.png)
![Recovery vs 2019](docs/screenshots/recovery.png)

## Report Deliverables
* **[Full Report (PDF)](docs/report/museums-report.pdf)** – complete static export of all dashboard pages.
* **[Power BI File (.pbix)](powerBI/muzea_en.pbix)** – source file with data model, Power Query ETL, and DAX measures.

## Key findings

- **Collapse and recovery.** National attendance fell from 40.2M (2019) to
  16.6M (2020), a drop of about 59%, and passed the 2019 level in 2023.
  In 2025 it reached 46.2M, about 15% above 2019.
- **Recovery is uneven.** In 2025 thirteen of sixteen voivodeships were above
  their 2019 level (Warmińsko-Mazurskie and Wielkopolskie about +35%), while
  Podlaskie, Świętokrzyskie and Opolskie were still 9-11% below it.
- **Attendance is concentrated.** Mazowieckie and Małopolskie account for
  about 59% of all visitors in 2025.
- **More museums per resident does not mean more visitors per resident.**
  Pomorskie has the most museums per 100,000 residents (4.4) but only about
  1.9 visitors per capita, well below Małopolskie (about 3.9). With 16 data
  points this is an observation, not a causal claim.
- **Śląskie** has mid-ranking attendance in absolute terms (about 1.6M) but one of the lowest values per capita (about 0.4), because of its large population.

## Data

- Source: Statistics Poland (GUS), Local Data Bank (BDL) REST API
  (https://bdl.stat.gov.pl/api/v1/), no API key required
- Variables: visitors 1243, museums incl. branches 1241, population 72305
- Period: 2018-2025, 16 voivodeships
- Retrieved: 2026-12-11

## Method

1. Data imported through the BDL API with a custom Power Query function
   (`power-query/fnBDL.pq`)
2. Star schema: dimensions Voivodeships and Years, three fact tables
3. DAX measures (`dax/measures.dax`): per capita ratios, museums per 100k,
   change versus 2019
4. Totals cross-checked against figures published by GUS
   (details in `docs/decisions.md`)
5. Power Query output and key metrics independently verified in SQLite
   (`sql/verification.sql`): row counts, 2025 totals, per-capita ratios,
   and growth vs. 2019

## Limitations

- Visitors are counted in the voivodeship where the museum is located, not
  where the visitor lives. High per-capita values (e.g. Małopolskie) reflect
  tourism as much as local habits.
- Population is a single annual figure, attendance covers the whole year.
- Voivodeship level only; no analysis of museum type, ticket structure or
  causes of regional differences.

## Repository

- `powerBI/` Power BI source file (`muzea_en.pbix`)
- `power-query/` custom data import function (`fnBDL.pq`)
- `dax/` DAX measures (`measures.dax`)
- `sql/` SQLite validation queries (`verification.sql`)
- `docs/` decision log (`decisions.md`), PDF report export (`report/`), and screenshots (`screenshots/`)

## Tools

Power BI Desktop, Power Query (M), DAX, SQLite
