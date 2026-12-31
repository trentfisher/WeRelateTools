#!/bin/sh

# do annual queries
thisyear=`date +%Y`

nums()
{
    s=$1
    while [ $s -le $2 ]
    do
        echo $s
        s=`expr $s + 1`
    done
}

for y in `nums 2006 $thisyear`
do
    cat <<EOF
SELECT $y, COUNT(*), COUNT(DISTINCT rev_user), COUNT(DISTINCT page_title)
FROM revision
WHERE rev_timestamp >= '${y}0101000000'
  AND rev_timestamp <= '${y}1231235959';
JOIN page ON revision.rev_page = page.page_id
EOF
done

