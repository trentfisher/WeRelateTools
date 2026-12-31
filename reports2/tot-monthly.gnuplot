load "gnuplot-common"
set datafile separator "	"
set xdata time
set timefmt "%Y%m"
set format x "%m"
set yrange [0:]
set y2range [0:]
set y2tics
set ytics nomirror
set xtics nomirror
set format y "%.0f"
set format y2 "%.0f"
set key top left
set title "Page activity (monthly)"
set ylabel "pages"
set y2label "users"
plot \
 'tot-edits-monthly.tsv' skip 1 using 1:4 with lines linewidth 2 title "active pages" , \
 'tot-edits-monthly.tsv' skip 1 using 1:2 with lines linewidth 2 title "edits", \
 'tot-new-monthly.tsv'   skip 1 using 1:3 with lines linewidth 2 title "new pages", \
 'tot-edits-monthly.tsv' skip 1 using 1:3 with fsteps linewidth 2 title "active users" axis x1y2

