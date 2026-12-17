# Decision log

## Data choices
- **Visitors: variable 1243** (topic P1679 "Muzea", all museums) instead of
  8879 (topic P1684, only museums run by local governments, a subset).
- **Museums: variable 1241** (museums including branches).
- **Population: variable 72305** (total, both sexes, all ages).
- Voivodeship level only (unit-level=2); county level left for later.

## Validation against published GUS figures
- Visitors, sum over 16 voivodeships: 2021 = 25.3M, 2023 = 42.3M,
  2025 = 46.2M, all matching GUS.
- Museums 2025 = 994, matching GUS exactly.
- Population 2023 = 37.6M (order of magnitude check; reference date not yet
  verified).
- Visitors per capita and change vs 2019 recomputed in SQLite; results match the DAX measures.

## Modelling decisions
- Unit IDs (e.g. 011200000000) stored as text, otherwise the leading zero
  is lost and relationships break.
- Import logic in one reusable function (`fnBDL`) called with a variable ID.
- Staging query with load disabled; fact tables reference it and drop the
  voivodeship name, which lives only in the dimension.
- Population measure returns a value only for a single selected year
  (HASONEVALUE), because summing population across years is meaningless.
- Year slicer set to single selection so totals are never summed across years.
- Measures and visible fields named in English, raw fact columns hidden.

## Issues found and fixed
- **Wrong measure source.** The visitors measure pointed at the Museums
  table. Symptoms: 945 visitors in 2018 and an axis scale of 4E-5.
  Caught by comparing with GUS totals; fixed by pointing to the right table.
- **Remove Duplicates on a subset of columns** silently dropped valid rows
  (rows differing only in the omitted column). Fixed by selecting all
  columns and checking the Table.Distinct formula.
- **Reference chain.** Removing a column from a query broke dependent
  queries. Fixed by splitting a staging query from the load tables.
- **Recovery measure over several years** produced values like 700%
  (sum of 8 years divided by one baseline year). Fixed with HASONEVALUE.
- **Conditional formatting.** Rule mode "Percent" means position within
  the data range, not a percentage value; switched to "Number".

## Open questions
- Reference date of the population figure in BDL.
- Why Mazowieckie fell about 5% in 2025 while most regions grew (not analysed).
