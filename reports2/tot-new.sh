#!/bin/sh
st=$1
en=$2
# how many digits should the time index show?
ts=`expr $en - $st`
if  [ $ts  -ge 1000000000 ]; then td=4
elif [ $ts -ge   10000000 ]; then td=6
else td=8
fi

cat <<EOF
SET @span_start = '$st';
SET @span_end = '$en';

SELECT
  LEFT(@span_start, $td) AS time_start,
  COUNT(*) AS new_pages
   FROM (
       SELECT DISTINCT rev_page
       FROM revision FORCE INDEX (page_timestamp)
       WHERE rev_timestamp >= @span_start
         AND rev_timestamp <= @span_end
         AND rev_minor_edit != 1 AND rev_user != 48
   ) cand
   WHERE NOT EXISTS (
       SELECT 1
       FROM revision r FORCE INDEX (page_timestamp)
       WHERE r.rev_page = cand.rev_page
         AND r.rev_timestamp < @span_start
   );
EOF
