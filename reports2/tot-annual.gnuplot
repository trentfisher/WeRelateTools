load "gnuplot-common"
set datafile separator "	"
set xdata time
set timefmt "%Y"
set format x "%Y"
# TODO: increase this as the line nears the top
set y2range [0:7000000]
set y2tics
set ytics nomirror
set xtics nomirror
set format y "%.1s%c"
set format y2 "%.1s%c"
set yrange [0:]
set key top left
set title "Page Activity (annual)"
plot \
 'tot-edits-annual.tsv' skip 1 using 1:4 with lines linewidth 2 title "active pages" , \
 'tot-edits-annual.tsv' skip 1 using 1:2 with lines linewidth 2 title "edits", \
 'tot-edits-annual.tsv' skip 1 using 1:3 with lines linewidth 2 title "active users", \
 'tot-new-annual.tsv'   skip 1 using 1:3 with lines linewidth 2 title "new pages", \
 'tot-new-annual.tsv'   skip 1 using 1:2 with lines linewidth 2 title "total pages" axes x1y2
