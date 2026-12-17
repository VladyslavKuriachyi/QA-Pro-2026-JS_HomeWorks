# QA Pro REST App - JMeter homework

This package contains two JMeter test plans for the REST App from the course.
The API endpoints were confirmed against `server.js` in the instructor repository.
The six HTML reports are not included because they must come from real local runs.

## 1. Start the server on macOS

Option A - Node.js (requires node and npm):

```bash
git clone https://github.com/oleksandrgo/qa_pro_rest_app.git ~/qa_pro_rest_app
cd ~/qa_pro_rest_app
npm install
node server.js
```

Keep this Terminal open. On macOS use `node server.js`, not the Windows path `node .\server.js`.

Option B - Docker (if Docker Desktop is already running):

```bash
docker run --rm -p 3001:3001 oleksandrgolubishko/qa_pro_rest_app
```

Open http://localhost:3001/characters or run:

```bash
curl http://localhost:3001/characters
```

The expected response is a JSON list with three initial characters, if no requests have been made.

## 2. Install JMeter if missing

On a Mac with Homebrew installed:

```bash
brew install jmeter
jmeter -v
```

Alternative: install Apache JMeter from https://jmeter.apache.org/download_jmeter.cgi and use the JMeter CLI from its bin directory.
The REST App and JMeter both run on your local Mac. Never run these high-load scenarios against a public endpoint.

## 3. Open another Terminal inside homework_jmeter

```bash
bash run_test.sh smoke
```

If the smoke scenario succeeds:

```bash
bash run_test.sh load_100
bash run_test.sh load_1000
```

Start heavier scenarios only after checking Activity Monitor for available RAM and CPU. These loads can freeze or crash a Mac. A safety gate requires explicit acknowledgement:

```bash
ALLOW_HEAVY_LOAD=yes bash run_test.sh load_5000
bash run_test.sh duration_1000
ALLOW_HEAVY_LOAD=yes bash run_test.sh duration_5000
ALLOW_HEAVY_LOAD=yes bash run_test.sh duration_10000
```

These are six distinct scenarios, each producing an HTML report. The smoke scenario is just a pre-flight check, not one of the required six.

If you want a different Duration Assertion threshold, specify milliseconds, e.g. `MAX_RESPONSE_MS=3000 bash run_test.sh duration_1000`.

## 4. Requested test configurations

| Scenario | Threads | Ramp-up (s) | Loop count | Duration (s) | Duration Assertion |
|---|---:|---:|---:|---:|---|
| load_100 | 100 | 1 | 1 | - | No |
| load_1000 | 1000 | 1 | 2 | - | No |
| load_5000 | 5000 | 1 | 4 | - | No |
| duration_1000 | 1000 | 2 | Infinity | 30 | Yes, 2000 ms default |
| duration_5000 | 5000 | 3 | Infinity | 60 | Yes, 2000 ms default |
| duration_10000 | 10000 | 5 | Infinity | 180 | Yes, 2000 ms default |

**Note**: `Infinity` is encoded as `-1` in the JMeter Loop Controller.

## 5. What is tested

1. GET `/characters` - list.
2. POST `/character` - create with name `jmeter_${__UUID}` and random age.
3. GET `/character/${created_id}` - find the newly created character.
4. PUT `/character/${created_id}` - update its name and age.
5. DELETE `/character/${created_id}` - delete that character.

The POST's JSON Extractor captures `$.id` as `${created_id}` for the subsequent steps.
The base URL is a JMeter variable `BASE_URL` driven by `-Jbase_url` (defaults to `http://localhost:3001`).

Expected HTTP status: 200 for GET, PUT, DELETE, and 201 for POST.

Two native GUI Listeners are present in each plan: `Aggregate Report` and `Graph Results`. They are **disabled by default** because high-load non-GUI runs should not retain large result collections in memory. You may enable them in the JMeter GUI for a small smoke test. HTML reports already provide time, throughput and other graphs.

## 6. Six HTML reports

Each run creates:

```
reports/<scenario>/html/index.html
reports/<scenario>/SUMMARY.md
reports/<scenario>/results.jtl  (local only; ignored by Git)
reports/<scenario>/jmeter.log  (local only; ignored by Git)
```

View a report using:

```bash
open reports/load_100/html/index.html
```

The summary file is generated from the real JTL measurements and contains sample counts, average time, P95, error percentage, and requests per second.
Do not substitute simulated measurements for actual test output.

Use macOS Activity Monitor (CPU and Memory tabs) while testing, and add your own observations to `REPORT_NOTES.md`.
The Node server uses an in-memory array. Its ID generation based on `character.length + 1` can cause duplicate IDs or GET/PUT/DELETE errors under concurrency. These are possible application limitations, not necessarily JMeter mistakes.

## 7. Git submission

First ensure you are in the existing homework Git repository and have a clean `git status`.
Example commands from its root (choose the branch name required by your instructor):

```bash
git switch main
git pull origin main
git switch -c jmeter_homework
# Copy the complete homework_jmeter folder into this repository first.
git add homework_jmeter
git commit -m "Add JMeter performance tests and reports"
git push -u origin jmeter_homework
```

Run the six tests BEFORE committing so their HTML dashboards are included.
If a report is very large, ensure the repo does not exceed GitHub upload limits. The JTL files are intentionally ignored by Git.
