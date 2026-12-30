filename='tot-monthly.tsv'
load "gnuplot-common"
set datafile separator "	"
set xdata time
set timefmt "%Y%m"
set format x "%m"
set yrange [0:50000]
set y2tics
set ytics nomirror
set xtics nomirror
set format y "%.0f"
set format y2 "%.0f"
set key top left
set title "Page activity (monthly)"
plot \
 filename skip 1 using 1:5 with lines linewidth 2 title "active pages", \
 filename skip 1 using 1:2 with lines linewidth 2 title "edits", \
 filename skip 1 using 1:3 with lines linewidth 2 title "new pages", \
 filename skip 1 using 1:6 with lines linewidth 2 title "total pages" axes x1y2
