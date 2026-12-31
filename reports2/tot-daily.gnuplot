filename="tot-daily.tsv"
load "gnuplot-common"
set datafile separator "	"
set xdata time
set timefmt "%Y%m%d"
set format x "%m-%d"
set yrange [0:]
set y2range [0:]
set y2tics
set ytics nomirror
set xtics nomirror
set ylabel "pages"
set y2label "users"
set title "Page activity (daily)"
plot \
 'tot-edits-daily.tsv' skip 1 using 1:4 with lines linewidth 2 title "active pages" , \
 'tot-edits-daily.tsv' skip 1 using 1:2 with lines linewidth 2 title "edits", \
 'tot-new-daily.tsv'   skip 1 using 1:3 with lines linewidth 2 title "new pages", \
 'tot-edits-daily.tsv' skip 1 using 1:3 with fsteps linewidth 2 title "active users" axis x1y2
