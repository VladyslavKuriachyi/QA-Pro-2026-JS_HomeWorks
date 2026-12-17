# Performance Test Notes

Fill in after real local runs.

Environment: macOS, Node.js or Docker REST App on port 3001, JMeter CLI.

## Resource observations

| Scenario | Observed CPU | Observed RAM | Notes |
|---|---|---|---|
| load_100 | not recorded | not recorded | |
| load_1000 | not recorded | not recorded | |
| load_5000 | not recorded | not recorded | |
| duration_1000 | not recorded | not recorded | |
| duration_5000 | not recorded | not recorded | |
| duration_10000 | not recorded | not recorded | |

## Conclusions

Review the per-scenario `SUMMARY.md` files and interactive HTML dashboards.
Record measured P95, error rate, throughput, CPU, RAM, and possible bottlenecks.
Suggested checks: API errors, exhausted connections, GC pauses, high CPU/memory and application ID collision under concurrent writes.

## Recommendations

- Separate load-generator CPU/RAM from application CPU/RAM if possible.
- Increase ramp-up gradually after validating lightweight runs.
- Use persistent storage and a concurrency-safe ID allocator in a real application.
- Disable memory-intensive GUI listeners for non-GUI load tests.
- Compare per-endpoint P95 latency and error rates between scenarios.
