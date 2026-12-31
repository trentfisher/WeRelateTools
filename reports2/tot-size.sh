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

-- total number of pages as of the end of the timespan
SELECT
  LEFT(@span_start, $td) AS time_start,
  COUNT(DISTINCT rev_page) AS total_pages
FROM revision
WHERE rev_timestamp <= @span_end
  AND rev_minor_edit != 1 AND rev_user != 48
EOF
