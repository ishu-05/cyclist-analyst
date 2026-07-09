# Cyclistic Bike-Share Analysis: How Do Annual Members and Casual Riders Use Bikes Differently?

A Google Data Analytics capstone case study analyzing 12 months of Divvy bike-share trip data to understand behavioral differences between annual members and casual riders, in order to inform a marketing strategy aimed at converting casual riders into members.

---

## Business Task

Cyclistic's director of marketing believes the company's future growth depends on maximizing annual memberships. Rather than targeting new customers broadly, the goal is to convert existing casual riders — who are already using the service — into annual members.

**Guiding question:** How do annual members and casual riders use Cyclistic bikes differently?

The insights from this analysis are intended to support a targeted marketing campaign design, backed by data rather than assumption.

---

## Data Source

- **Source:** [Divvy trip data](https://divvybikes.com/system-data), provided by Motivate International Inc. under Divvy's [data license](https://ride.divvybikes.com/data-license-agreement)
- **Period analyzed:** July 2025 – June 2026 (12 months, one full seasonal cycle)
- **Volume:** 5,848,703 raw trip records across 12 monthly files
- **Columns:** ride ID, bike type, start/end timestamps, start/end station name & ID, start/end coordinates, rider type (member/casual)

**Limitations:**
- Data-privacy restrictions prevent linking rides to individual riders — it's not possible to determine if the same casual rider took multiple single-ride trips, or where casual riders live relative to the service area.
- Some trips (primarily electric bike trips) lack station name/ID data, since e-bikes can be locked without docking at a fixed station.

---

## Tools Used

| Stage | Tool |
|---|---|
| Data cleaning & transformation | Python (pandas, in Jupyter Notebook) |
| Data storage & analysis | PostgreSQL (via pgAdmin) |
| Visualization | Power BI |

---

## Data Cleaning Summary

Full documentation is available in [`notebooks/01_data_cleaning.ipynb`](notebooks/01_data_cleaning.ipynb). Summary of steps:

1. Merged 12 monthly CSVs into a single dataset (5,848,703 rows), after confirming consistent column structure across all files.
2. Converted `started_at`/`ended_at` to proper datetime format.
3. Calculated `ride_length` (minutes) and removed invalid values:
   - 29 rides with negative duration (data errors)
   - 5,843 rides over 24 hours (likely bikes not properly docked, not genuine trips)
4. Removed 28 duplicate `ride_id` records.
5. Engineered new columns: `day_of_week`, `hour_of_day`, `month`, `season`.
6. Reviewed remaining nulls: missing station data (~1.25–1.31M rows) tied specifically to electric bike trips, which don't require docking — retained, since they're valid for time-based analysis. 253 rows missing end coordinates — retained as a negligible, likely logging-related gap.

**Final cleaned dataset:** 5,842,803 rows, loaded into PostgreSQL for analysis.

---

## Analysis & Key Findings

Full SQL queries available in [`sql/`](sql/).

### 1. Casual riders take significantly longer trips
Casual riders average **18.87 minutes** per ride, compared to **12.06 minutes** for members — casual rides run roughly 56% longer. This is consistent with casual riders using the service for leisure, while members use it for quick, purposeful trips.

### 2. Members ride on weekdays; casual riders ride on weekends
Members' ride volume stays high and consistent Monday through Friday, then drops on weekends. Casual riders show the opposite pattern, rising through the week and peaking on Saturday — where casual volume nearly matches member volume (a 0.92 casual-to-member ratio, compared to ~0.40 midweek).

### 3. Members show a clear commute pattern; casual riders don't
Member ride volume spikes sharply at 8am and 5pm — a textbook commute pattern. Casual ride volume builds gradually through the day with a single, broader peak in the afternoon/early evening, with no rush-hour spikes. This is the clearest evidence that members use Cyclistic functionally, for transportation, while casual riders use it recreationally.

### 4. Casual ridership is highly seasonal; member ridership is comparatively stable
Both groups ride less in winter, but casual ridership drops far more sharply — the casual-to-member ratio falls to roughly 0.22–0.26 in December through February, compared to 0.73–0.75 in the summer months. Members maintain more consistent usage year-round.

### 5. Casual riders lean slightly more toward electric bikes
Casual riders make up 36.9% of electric bike rides, compared to 33.9% of classic bike rides — a modest but consistent preference difference. This is the weakest signal in the analysis and should be treated as a minor, supporting observation rather than a primary finding.

---

## Dashboard

![Cyclistic Dashboard](dashboard/cyclistic_dashboard.png)

Interactive Power BI file: [`dashboard/cyclistic_dashboard.pbix`](dashboard/cyclistic_dashboard.pbix)

A supplementary web-based version is also available: [`dashboard/cyclistic_dashboard.html`](dashboard/cyclistic_dashboard.html)

---

## Top 3 Recommendations

**1. Launch a weekend-to-weekday conversion campaign.**
Casual riders already ride at near-member volume on weekends. Target these riders — right after a weekend trip, when engagement is highest — with a discounted trial membership framed around using Cyclistic for weekday commuting.

**2. Introduce a summer-to-annual membership offer.**
Casual ridership peaks sharply in summer. Target casual riders during this peak with a "lock in your summer rate" annual membership promotion, converting seasonal enthusiasm into a year-round commitment before it fades going into fall.

**3. Reposition Cyclistic as a commute option through targeted, time-based messaging.**
Casual riders show none of the commute-hour usage pattern that members do. In-app notifications or station-based messaging during weekday commute windows (7–9am, 4–6pm) could help casual riders see Cyclistic as viable daily transportation, not just a leisure activity — directly addressing the largest behavioral gap between the two groups.

---

## Repository Structure

```
cyclistic-analysis/
├── data/                  
├── notebooks/
│   └── 01_data_cleaning.ipynb
├── sql/
│   ├── 00_create_table_schema.sql
│   ├── 01_avg_ride_length_by_rider_type.sql
│   ├── 02_rides_by_day_of_week.sql
│   ├── 03_rides_by_hour_of_day.sql
│   ├── 04_seasonal_trends.sql
│   └── 05_bike_type_preference.sql
├── dashboard/
│   ├── cyclistic_dashboard.pbix
│   └── cyclistic_dashboard.png
└── README.md
```
