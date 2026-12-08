# Paper → Polymer: Cost Analysis of RBI's ₹10 / ₹20 Note Pilot

**A Power BI total-cost-of-ownership (TCO) model: is switching ₹10 and ₹20 notes from paper to polymer worth it over 10 years?**

[Power BI report](powerbi/Polymer_Note_TCO_Dashboard.pbix) · [Recommendation memo (PDF)](docs/Recommendation_Memo.pdf) · [Data](data/) · [DAX measures](powerbi/polymer_measures.dax)

![Polymer note TCO dashboard](docs/images/dashboard.png)

> Independent analysis for a data analyst portfolio, not an RBI publication. Unit costs are a normalised index because absolute per-note costs are not public.

---

## The question
RBI is piloting polymer banknotes for ₹10 and ₹20. Polymer costs more to print but should last longer. Is the trade worth it, and how sure can we be?

## Finding
- **Polymer is cheaper in 22 of 24 tested scenarios** (cost premium 30–60%, durability 1.5x–4x paper).
- **Base case** (45% premium, 2.75x durability): over 10 years polymer needs 3.6 notes against paper's 10, so total cost is **47.3% lower**.
- **Durability is the risk to watch.** It moves the saving across a **60.4-point** range, against **10.9 points** for the cost premium (about 5.5x more).
- Polymer is not cheaper in 2 scenarios, both at 1.5x durability: it **breaks even** at a 50% premium (0.0%) and **loses 6.7%** at a 60% premium.
- **Break-even rule:** polymer must last at least *1 + cost premium* times as long as paper, so 1.3x–1.6x durability across the premium range.

The [one-page recommendation memo](docs/Recommendation_Memo.pdf) turns this into a decision: proceed with the pilot, and scale up only if measured durability clears the break-even.

## Dashboard in action
![Clicking the Pessimistic, Base and Optimistic scenario tiles](docs/demo/dashboard_demo.gif)

*Clicking the scenario tiles updates the gauge: Pessimistic −6.7%, Base 47.3%, Optimistic 67.5%.* [Watch as MP4](docs/demo/dashboard_demo.mp4)

## How to read the dashboard
- **Scenario tiles:** Pessimistic / Base / Optimistic. With no tile selected, the two manual sliders set the cost premium and lifespan.
- **Gauge:** 10-year cost saving of polymer vs paper.
- **Sensitivity ranking:** which input moves the result more (durability vs cost premium).
- **Heatmap:** the saving in all 24 combinations; rows = durability, columns = cost premium.
- **Fewer notes to buy:** paper needs 10 notes in 10 years, polymer 3.6 at base-case durability.
- **Table:** ₹10 / ₹20 (pilot) next to the other denominations, with year-on-year growth.

## Method
10-year total cost = (120 ÷ note lifespan in months) × unit cost.
- Paper: 12-month life, unit cost indexed to 1.00.
- Polymer: unit cost = 1 + cost premium; lifespan = durability multiplier × 12 months.
- Saving = 1 − polymer cost ÷ paper cost.

Built in Power BI with Power Query (M), DAX measures, what-if parameters and a scenario table.

## Data and limitations
- Circulation by denomination, FY2024-25 and FY2025-26: RBI via Dataful (dataset 142).
- Replacement cost: RBI Annual Report 2024-25 (system-wide, not by denomination).
- The 30–60% premium range and the 1.5x–4x durability range come from public reporting and manufacturer claims; the base case uses the midpoints. Every input, with its source and status, is in [`data/assumptions.csv`](data/assumptions.csv).
- Only two years of denomination-wise data. ₹2000 is excluded because it was withdrawn in May 2023, before the study period.

## Repository structure
```
├── powerbi/
│   ├── Polymer_Note_TCO_Dashboard.pbix   the report (open in Power BI Desktop)
│   ├── polymer_measures.dax              all DAX measures and calculated tables
│   └── polymer_queries.pq                Power Query (M) steps for each table
├── data/
│   ├── Polymer_Note_PowerBI_Data_FINAL.xlsx   the source workbook the report loads
│   │                                     (the CSVs below are the tables as loaded into the report)
│   ├── circulation.csv                   circulation by denomination and year
│   ├── assumptions.csv                   every input with source and status
│   ├── replacement_costs.csv             RBI soiled-note replacement cost
│   ├── sensitivity_grid.csv              the 24 premium × durability scenarios
│   └── scenarios.csv                     Pessimistic / Base / Optimistic settings
└── docs/
    ├── Recommendation_Memo.pdf           one-page decision memo
    ├── images/dashboard.png              dashboard screenshot
    └── demo/                             scenario demo (GIF and MP4)
```

## Open it yourself
1. Install [Power BI Desktop](https://www.microsoft.com/power-platform/products/power-bi/desktop) (free, Windows).
2. Open `powerbi/Polymer_Note_TCO_Dashboard.pbix`. The data is saved inside the file, so it opens without a refresh.
3. To refresh from the source data: **Transform data** → **Data source settings** → **Change Source** → pick `data/Polymer_Note_PowerBI_Data_FINAL.xlsx`.

## Tools
Power BI · DAX · Power Query (M) · Excel

---
**Author:** Shravani Chavan · [GitHub](https://github.com/Shravaanii) · [LinkedIn](https://www.linkedin.com/in/shravani-chavan-)

© 2026 Shravani Chavan. All rights reserved. Shared for viewing and portfolio purposes. See [LICENSE](LICENSE).
