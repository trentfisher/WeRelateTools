
WORKER=admin@184.73.72.226
MYSQL=ssh $(WORKER) sh /tmp/mysql-wrapper.sh

all: deploy-wrapper \
     tot-annual.tsv tot-monthly.tsv tot-daily.tsv user-edits.tsv user-retention-monthly.csv \
     tot-annual.png tot-monthly.png tot-daily.png user-retention-monthly.png user-tenure.png

deploy-wrapper:
	scp mysql-wrapper.sh $(WORKER):/tmp

# kind of interactive shell
mysql:
	$(MYSQL)

tot-annual.tsv:
	(echo -e time\\tedits\\tnew_pages\\tuser_count\\tpages_edited; \
	python3 ../timespan.py 2006-01-01 year | while read s e; do echo querying $$s $$e >&2; sh timestats.sh $$s $$e | $(MYSQL) --skip-column-names --batch; done ) > $@
#	sh tot-annual.sh | $(MYSQL) --skip-column-names --batch

# do full months, not relative to today
THISMONTH=$(shell date -u +%Y-%m-01)
tot-monthly.tsv: 
	(echo -e time\\tedits\\tnew_pages\\tuser_count\\tpages_edited; \
	python3 ../timespan.py `date -u -d '$(THISMONTH) 1 year ago' --iso` month | while read s e; do echo querying $$s $$e >&2; sh timestats.sh $$s $$e | $(MYSQL) --skip-column-names --batch; done ) > $@

THISDAY=$(shell date -u +%Y-%m-%d)
tot-daily.tsv:
	(echo -e time\\tedits\\tnew_pages\\tuser_count\\tpages_edited; \
	python3 ../timespan.py `date -u -d '$(THISDAY) 1 month ago' --iso` day | while read s e; do echo querying $$s $$e >&2; sh timestats.sh $$s $$e | $(MYSQL) --skip-column-names --batch; done ) > $@

user-retention-monthly.csv: user-edits.tsv user-retention-monthly.sh
	sh user-retention-monthly.sh < user-edits.tsv > $@

%.tsv: %.sql
	$(MYSQL) < $< > $@ || rm -f $@
%.png: %.gnuplot
	gnuplot -e "set terminal png; set output '$@'" $< || rm -f $@
%.svg: %.gnuplot
	gnuplot -e "set terminal svg; set output '$@'" $< || rm -f $@
