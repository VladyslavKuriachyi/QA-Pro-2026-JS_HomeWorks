# QA Pro REST App - JMeter Performance Results

## Environment
- Application: QA Pro REST App
- URL: http://localhost:3001
- Tool: Apache JMeter 5.6.3
- Machine: Apple M1, 8 GB RAM

## Test 1 - 100 Users
- Threads: 100
- Ramp-up: 1 second
- Loops: 1
- Requests: 500
- Average response time: 2 ms
- Maximum response time: 52 ms
- Throughput: 494.6 requests/sec
- Error rate: 0%

## Test 2 - 1000 Users
- Threads: 1000
- Ramp-up: 1 second
- Loops: 2
- Requests: 10000
- Average response time: 111 ms
- Maximum response time: 2198 ms
- Throughput: 3233.1 requests/sec
- Error rate: 0%

## Analysis
The average response time increased significantly
as the load increased from 100 to 1000 users.

No JMeter errors were recorded in either test.

## Limitations
The remaining high-load and duration tests were
not executed due to local hardware limitations.

The machine showed yellow memory pressure and
significant swap usage before further stress testing.

## Recommendations
- Run higher loads on a machine with more RAM.
- Monitor CPU and memory during testing.
- Compare response time percentiles under load.
- Run JMeter separately from the application server.
