# KPI and dashboard guide

## KPI definitions

- **CTR:** total clicks / total impressions.
- **CPC:** total spend / total clicks.
- **CPA:** total spend / total conversions.
- **ROAS:** attributed revenue / total spend.

Use aggregate numerators and denominators so KPI cards respond correctly to filters. A zero denominator should display blank rather than an invented zero ratio.

## Excel and Power BI layout

Create a summary page/sheet with Spend, Conversions, CPA, CTR, and ROAS. Add a daily trend with spend and revenue, a channel comparison, and a campaign-level table with conditional formatting. Use slicers for Date, Channel, Campaign, and Audience.

## Power Query notes

The included M query expects the CSV file in the query's current folder; change `File.Contents` to the appropriate path or parameter when using it in Excel or Power BI. Inspect nulls and data types after import. In Excel, load the result to the Data Model and use PivotTables/PivotCharts; in Power BI, add the DAX measures.

## Quality checks

- Spend, impressions, clicks, conversions, and revenue should match source totals after filtering.
- Clicks should not exceed impressions; conversions should not exceed clicks for this simple sample.
- Check the meaning and attribution window of revenue before using ROAS.
- Compare campaign periods and audiences consistently; the dataset is too small for causal claims.
