# Marketing Campaign Intelligence

An Excel and Power BI portfolio project for preparing campaign data and evaluating channel performance with transparent KPIs. All included campaign records are fictional.

## Business questions

- Which campaigns deliver the most conversions and revenue?
- What are cost per click, cost per acquisition, click-through rate, and return on ad spend?
- Which channel and audience combinations need attention?
- How do results vary over time?

## Included assets

- `data/campaigns.csv` — campaign-level daily sample data.
- `powerquery/transform-campaigns.m` — Power Query M starter query for types, cleanup, and KPI columns.
- `powerbi/measures.dax` — reusable Power BI measures.
- `docs/kpi-and-dashboard-guide.md` — KPI definitions, Excel workflow, visuals, and QA steps.

## Excel workflow

1. Open the CSV in Excel and choose **Data → From Text/CSV → Transform Data**.
2. In Power Query, apply the steps in `powerquery/transform-campaigns.m` (or adapt the source path and query name).
3. Load the cleaned table to the Data Model; build PivotTables and PivotCharts with slicers for date, channel, campaign, and audience.
4. Compare channel performance using consistent KPI definitions.

## Power BI workflow

1. Import the CSV, apply the Power Query transformations, and load the Campaigns table.
2. Add the DAX measures from `powerbi/measures.dax`.
3. Build an overview page with spend, conversions, CPA, CTR, and ROAS cards, a daily trend, and channel/campaign breakdowns.
4. Add date, channel, and audience slicers. Validate totals and ensure ratios recalculate with filters.

## KPI definitions

- CTR = clicks / impressions
- CPC = spend / clicks
- CPA = spend / conversions
- ROAS = attributed revenue / spend

Ratios should be computed from aggregate numerators and denominators, not by averaging row-level ratios.

## Limitations

The sample is synthetic and intentionally small. Attribution windows and campaign definitions vary between platforms; replace the sample with properly documented source data before drawing business conclusions. No Excel workbook or Power BI report file is included; the repository contains starter assets and build instructions.

## Screenshots

No finished Excel workbook or Power BI report screenshot is included. The repository contains sample data, Power Query and DAX starter assets, and build instructions.

## Tech stack

Microsoft Excel · Power Query M · Power BI · DAX · CSV.

## Business value

Using consistent definitions for CTR, CPC, CPA, and ROAS helps marketing teams compare channels and campaigns without relying on misleading averages of row-level ratios.

## Requirements

Use Microsoft Excel with Power Query or Power BI Desktop to follow the workflows above. The repository provides starter data and formulas, not a packaged workbook or report.
