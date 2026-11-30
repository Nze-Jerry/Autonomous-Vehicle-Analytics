# Autonomous Vehicle Operations Analytics — Synthetic Case Study

**Operational analytics | MySQL | Excel / Power BI dashboard specification**

This independent simulation explores how trip completion and remote-assistance event rates could be monitored. The dataset contains 240 fictional trips across 30 dates and three invented service zones. It is not company data, telemetry, safety evidence or a report on any actual autonomous vehicle fleet.

## Sample results
| Metric | Synthetic result |
| --- | ---: |
| Trips | 240 |
| Completed trips | 223 |
| Completion rate | 92.92% |
| Recorded distance | 3204.3 km |
| Remote-assistance events | 51 |
| Events per 100 km | 1.59 |

## Explore the project
- [Synthetic trip dataset](data/synthetic_trips.csv)
- [Table schema](sql/schema.sql) and [analytical SQL](sql/analysis.sql)
- [Computed reference results](analysis/reference-results.md)
- [Dashboard specification and KPI definitions](docs/dashboard-spec.md)

## Business questions
Compare completion and assistance rates across scenario categories and zones, identify where additional investigation may be useful, and monitor changes over time. Compare rates rather than event counts alone; different zones may have different exposure.

## Reproduce
In a new MySQL 8 test database, run the schema, import the CSV into `trips` with the header excluded and the listed column order, then execute `analysis.sql`. The SELECT queries were checked against the included dataset using SQLite-compatible syntax; MySQL and Power BI execution are not yet tested.

## Scope
All data and labels are generated. Assistance likelihoods differ by invented scenario by design, so any observed patterns are simulation artefacts. Remote assistance is not equivalent to a safety incident; these metrics cannot establish safety performance. No employer records, maps, routes or private operating procedures are included. The dashboard specification is a build plan, not an existing PBIX file.

**Jerry Patrick | Data Analyst & Autonomous Vehicle Operations Specialist**
[GitHub portfolio](https://github.com/Nze-Jerry)
