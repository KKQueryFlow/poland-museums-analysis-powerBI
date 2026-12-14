# poland-museums-analysis-powerBI
Pre- and post-pandemic museum attendance analysis in Poland (2018–2025) built in Power BI.

# Museums in Poland: Attendance Recovery After 2020

**Question:** How did museum attendance recover across Polish voivodeships
after the pandemic, and how does it relate to population and museum count?

## Data
- Source: Statistics Poland (GUS), Local Data Bank (BDL) API
- Variables: attendance (id 1243), museums incl. branches (1241), population (72305)
- Period: 2018-2025, 16 voivodeships
- Retrieved: [12/11/2026]

## Method
1. Data import via BDL REST API in Power Query (custom function)
2. Star schema model: Voivodeship and Year dimensions, 3 fact tables
3. DAX measures: attendance per capita, museums per 100k residents, change vs 2019
4. Cross-checks against GUS published totals (see docs/decisions.md)

## Key findings
(do uzupełnienia na końcu)

## Limitations
- Attendance is assigned to the voivodeship of the museum, not the visitor's residence
- Population is a point-in-time figure, attendance is annual

## Tools
Power BI Desktop, Power Query (M), DAX, SQLite
