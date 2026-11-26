#Identify the lab tests having the highest percentage of missed or rescheduled collections.

SELECT lt.test_name,
COUNT(lb.booking_id) AS total_bookings,
SUM(CASE WHEN lb.collection_status IN ('Missed', 'Rescheduled') 
    THEN 1
     ELSE 0
END) AS missed_rescheduled,
ROUND(SUM(CASE WHEN lb.collection_status IN ('Missed', 'Rescheduled')
    THEN 1
     ELSE 0
END) * 100.0 / COUNT(lb.booking_id),2) AS missed_rescheduled_percentage

FROM lab_bookings lb
JOIN lab_tests lt
ON lb.test_id = lt.test_id
GROUP BY lt.test_id, lt.test_name
ORDER BY missed_rescheduled_percentage DESC;