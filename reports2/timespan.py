import argparse
from calendar import monthrange
from datetime import date, datetime, time, timedelta, timezone

parser = argparse.ArgumentParser()
parser.add_argument("start", type=date.fromisoformat)
parser.add_argument("interval", choices=["year", "month", "day"])
args = parser.parse_args()

one_second = timedelta(seconds=1)
now = datetime.now(timezone.utc).replace(microsecond=0)
start = datetime.combine(args.start, time.min, timezone.utc)

while start <= now:
    if args.interval == "day":
        next_start = start + timedelta(days=1)
    else:
        months = 12 if args.interval == "year" else 1
        year, month = divmod(start.year * 12 + start.month - 1 + months, 12)
        month += 1
        day = min(args.start.day, monthrange(year, month)[1])
        next_start = datetime(year, month, day, tzinfo=timezone.utc)

    end = min(next_start - one_second, now)
    print(f"{start:%Y%m%d%H%M%S} {end:%Y%m%d%H%M%S}")
    start = next_start
