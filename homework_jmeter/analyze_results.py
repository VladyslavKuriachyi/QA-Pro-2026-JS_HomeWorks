#!/usr/bin/env python3
"""Create an evidence-based Markdown summary from an actual JMeter CSV JTL."""
import csv
from collections import defaultdict
from pathlib import Path
import sys

def percentile(a, fraction):
    if not a:
        return 0
    s=sorted(a)
    i=(len(s)-1)*fraction
    low=int(i)
    high=min(low+1,len(s)-1)
    return s[low]*(high-i)+s[high]*(i-low)

def fmt(value):
    return f"{value:.1f}"

if len(sys.argv) != 9:
    sys.exit('Usage: analyze_results.py input.jtl output.md profile threads ramp loops duration assertion_ms')
source,dest,profile,threads,ramp,loops,duration,assertion=sys.argv[1:]
records=defaultdict(lambda: {'latencies':[], 'errors':0, 'start':None, 'end':None})
read=0
with open(source, newline='', encoding='utf-8-sig') as f:
    reader=csv.DictReader(f)
    for row in reader:
        try:
            label=row['label']
            elapsed=float(row['elapsed'])
            stamp=float(row['timeStamp'])
            passed=row['success'].strip().lower()=='true'
        except (KeyError,TypeError,ValueError):
            continue
        v=records[label]
        v['latencies'].append(elapsed)
        v['errors']+=int(not passed)
        v['start']=stamp if v['start'] is None else min(v['start'],stamp)
        v['end']=stamp+elapsed if v['end'] is None else max(v['end'],stamp+elapsed)
        read+=1
lines=[f'# JMeter Report - {profile}', '', 'This summary is computed from measured JMeter JTL output.', '',
       f'Configuration: threads={threads}, ramp-up={ramp}s, loops={loops}, duration={duration}s, duration assertion={assertion}ms for duration profiles.',
       '', '| API request | Samples | Error rate | Avg (ms) | P95 (ms) | Max (ms) | Requests/sec |',
       '|---|---:|---:|---:|---:|---:|---:|']
for name,v in sorted(records.items()):
    n=len(v['latencies'])
    span=max((v['end']-v['start'])/1000,0.001)
    lines.append(f"| {name} | {n} | {v['errors']/n*100:.2f}% | {fmt(sum(v['latencies'])/n)} | {fmt(percentile(v['latencies'],.95))} | {fmt(max(v['latencies']))} | {n/span:.2f} |")
lines.extend(['',f'Total JMeter samples: {read}.', '',
  '## Interpretation (complete after inspecting HTML dashboard and Activity Monitor)',
  '- Compare error rates and P95 times across all six runs.',
  '- Identify the request with the highest P95 time and error percentage.',
  '- Check for timeouts, connection failures, and assertion failures.',
  '- Remember that the application uses an in-memory array and assigns IDs as array length + 1; simultaneous creates and deletes can produce ID collisions and unexpected 404 responses.',
  '- Record actual observed CPU and RAM usage; do not guess server metrics.',
  '- Consider more gradual ramp-up, fewer concurrent threads, persistent storage and unique ID generation for the app.', ''])
Path(dest).write_text('\n'.join(lines),encoding='utf-8')
print(f'Analyzed {read} JMeter samples. Summary: {dest}')
