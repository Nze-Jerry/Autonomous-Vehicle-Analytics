-- 1. Overall service KPIs (counts are trip records, distance includes incomplete trips)
SELECT COUNT(*) AS trips, SUM(completed) AS completed_trips, ROUND(100.0*SUM(completed)/NULLIF(COUNT(*),0),2) AS completion_pct, ROUND(SUM(distance_km),1) AS distance_km, SUM(remote_assists) AS assist_events, ROUND(100.0*SUM(remote_assists)/NULLIF(SUM(distance_km),0),2) AS assists_per_100_km FROM trips;
-- 2. Operational performance by zone
SELECT zone, COUNT(*) AS trips, ROUND(100.0*SUM(completed)/NULLIF(COUNT(*),0),2) AS completion_pct, ROUND(100.0*SUM(remote_assists)/NULLIF(SUM(distance_km),0),2) AS assists_per_100_km FROM trips GROUP BY zone ORDER BY zone;
-- 3. Compare scenario categories
SELECT scenario, COUNT(*) AS trips, SUM(remote_assists) AS assist_events, ROUND(100.0*SUM(remote_assists)/NULLIF(SUM(distance_km),0),2) AS assists_per_100_km FROM trips GROUP BY scenario ORDER BY scenario;
-- 4. Daily monitoring
SELECT service_date, COUNT(*) AS trips, SUM(completed) AS completed_trips, SUM(remote_assists) AS assist_events FROM trips GROUP BY service_date ORDER BY service_date;
