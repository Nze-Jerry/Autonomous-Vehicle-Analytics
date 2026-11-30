# Dashboard specification

Import the CSV into Excel or Power BI and set dates, numeric columns and completion flags to appropriate data types. Use trip_id as the row key.

| KPI | Definition |
| --- | --- |
| Trips | Count of trip_id |
| Completion % | Sum completed / count trips |
| Distance | Sum distance_km, including incomplete trips |
| Remote assists | Sum remote_assists (events, not unique trips) |
| Assists per 100 km | 100 × sum remote_assists / sum distance_km |

Suggested visuals: completion KPI cards, daily trip volume trend, completion and assistance rate by zone, assistance rate by scenario. Add date, scenario and zone filters. Use weighted ratios of sums rather than averages of subgroup percentages. Compare reference results before publishing. Label every page “Synthetic simulation — not real fleet data.”
