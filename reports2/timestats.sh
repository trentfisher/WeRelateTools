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
  e.n AS edits,
  c.n AS new_pages,
  e.user_count AS user_count,
  e.pages_edited AS pages_edited,
  t.total_pages AS total_pages
FROM
-- total number of pages as of the end of the timespan
  (SELECT COUNT(DISTINCT rev_page) AS total_pages
   FROM revision
   WHERE rev_timestamp < @span_end
     AND rev_user != 48
  ) AS t,
-- counts of page edits
  (SELECT COUNT(*) AS n,
          COUNT(DISTINCT rev_user) as user_count,
          COUNT(DISTINCT rev_page) as pages_edited
   FROM revision
   WHERE rev_timestamp >= @span_start
     AND rev_timestamp <= @span_end
     AND rev_minor_edit != 1 AND rev_user != 48) e,
-- this section picks out pages which have been created anew in the timespan
  (SELECT COUNT(*) AS n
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
   )) c;

EOF
