
WORKER=admin@184.73.72.226
ifeq ($(shell hostname),ip-10-0-1-154)
MYSQL=sh /tmp/mysql-wrapper.sh
else
MYSQL=ssh $(WORKER) sh /tmp/mysql-wrapper.sh
endif

DATAFILES=tot-size-annual.tsv tot-new-annual.tsv tot-edits-annual.tsv \
    tot-size-monthly.tsv tot-new-monthly.tsv tot-edits-monthly.tsv \
    tot-size-daily.tsv tot-new-daily.tsv tot-edits-daily.tsv \
    user-retention-monthly.csv
GRAPHS=tot-annual.png tot-monthly.png tot-daily.png user-retention-monthly.png user-tenure.png

all: deploy-wrapper datafiles graphs
datafiles: $(DATAFILES)
graphs: $(GRAPHS)

deploy-wrapper:
	scp mysql-wrapper.sh $(WORKER):/tmp

# kind of interactive shell
mysql:
	$(MYSQL)

tot-annual.png:  tot-annual.gnuplot tot-size-annual.tsv tot-new-annual.tsv tot-edits-annual.tsv
tot-monthly.png: tot-monthly.gnuplot tot-size-monthly.tsv tot-new-monthly.tsv tot-edits-monthly.tsv
tot-daily.png:   tot-daily.gnuplot tot-size-daily.tsv tot-new-daily.tsv tot-edits-daily.tsv

#------------------------------------------------------------------------
# data files for annual granularity
tot-size-annual.tsv: tot-size.sh
	(echo -e time_start\\ttotal_pages; \
	python3 timespan.py 2006-01-01 year | while read s e; do echo querying $$s $$e >&2; \
	sh tot-size.sh $$s $$e | $(MYSQL) --skip-column-names --batch; done ) > $@
# this query is really expensive so we just derive the growth from the size
tot-new-annual.tsv: tot-size-annual.tsv
	awk -F\\t 'NR==1 {OFS="\t"; print $$1, $$2, "new_pages";} NR > 1 {print $$1, $$2, $$2-last; last=$$2}' $< > $@
Xtot-new-annual.tsv: tot-new.sh
	(echo -e time_start\\tnew_pages; \
	python3 timespan.py 2006-01-01 year | while read s e; do echo querying $$s $$e >&2; \
	sh tot-new.sh $$s $$e | $(MYSQL) --skip-column-names --batch; done ) > $@

tot-edits-annual.tsv: tot-edits.sh
	(echo -e time\\tedits\\tuser_count\\tpages_edited; \
	python3 timespan.py 2006-01-01 year | while read s e; do echo querying $$s $$e >&2; \
	sh tot-edits.sh $$s $$e | $(MYSQL) --skip-column-names --batch; done ) > $@

#------------------------------------------------------------------------
# do full months, not relative to today
THISMONTH=$(shell date -u +%Y-%m-01)
tot-size-monthly.tsv: tot-size.sh
	(echo -e time_start\\ttotal_pages; \
	python3 timespan.py `date -u -d '$(THISMONTH) 1 year ago' --iso` month | while read s e; do echo querying $$s $$e >&2; sh tot-size.sh $$s $$e | $(MYSQL) --skip-column-names --batch; done ) > $@
tot-new-monthly.tsv: tot-size-monthly.tsv
	awk -F\\t 'NR==1 {OFS="\t"; print $$1, $$2, "new_pages";} NR > 1 {print $$1, $$2, (last ? $$2-last : "i"); last=$$2}' $< > $@
tot-edits-monthly.tsv: tot-edits.sh
	(echo -e time\\tedits\\tuser_count\\tpages_edited; \
	python3 timespan.py `date -u -d '$(THISMONTH) 1 year ago' --iso` month | while read s e; do echo querying $$s $$e >&2; sh tot-edits.sh $$s $$e | $(MYSQL) --skip-column-names --batch; done ) > $@

#------------------------------------------------------------------------
THISDAY=$(shell date -u +%Y-%m-%d)
tot-size-daily.tsv: tot-size.sh
	(echo -e time_start\\ttotal_pages; \
	python3 timespan.py `date -u -d '$(THISDAY) 1 month ago' --iso` day | while read s e; do echo querying $$s $$e >&2; sh tot-size.sh $$s $$e | $(MYSQL) --skip-column-names --batch; done ) > $@
tot-new-daily.tsv: tot-size-daily.tsv
	awk -F\\t 'NR==1 {OFS="\t"; print $$1, $$2, "new_pages";} NR > 1 {print $$1, $$2, (last ? $$2-last : "i"); last=$$2}' $< > $@
tot-edits-daily.tsv: tot-edits.sh
	(echo -e time\\tedits\\tuser_count\\tpages_edited; \
	python3 timespan.py `date -u -d '$(THISDAY) 1 month ago' --iso` day | while read s e; do echo querying $$s $$e >&2; sh tot-edits.sh $$s $$e | $(MYSQL) --skip-column-names --batch; done ) > $@


#------------------------------------------------------------------------
user-retention-monthly.csv: user-edits.tsv user-retention-monthly.sh
	sh user-retention-monthly.sh < user-edits.tsv > $@

#------------------------------------------------------------------------
%.tsv: %.sql
	$(MYSQL) < $< > $@ || rm -f $@
%.png: %.gnuplot
	gnuplot -e "set terminal png; set output '$@'" $< || rm -f $@
%.svg: %.gnuplot
	gnuplot -e "set terminal svg; set output '$@'" $< || rm -f $@
