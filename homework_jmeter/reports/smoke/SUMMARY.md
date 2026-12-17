# JMeter Report - smoke

This summary is computed from measured JMeter JTL output.

Configuration: threads=1, ramp-up=1s, loops=1, duration=0s, duration assertion=2000ms for duration profiles.

| API request | Samples | Error rate | Avg (ms) | P95 (ms) | Max (ms) | Requests/sec |
|---|---:|---:|---:|---:|---:|---:|
| 01 GET all characters | 1 | 0.00% | 45.0 | 0.0 | 45.0 | 22.22 |
| 02 POST create random character | 1 | 0.00% | 32.0 | 0.0 | 32.0 | 31.25 |
| 03 GET created character | 1 | 0.00% | 1.0 | 0.0 | 1.0 | 1000.00 |
| 04 PUT update created character | 1 | 0.00% | 2.0 | 0.0 | 2.0 | 500.00 |
| 05 DELETE created character | 1 | 0.00% | 2.0 | 0.0 | 2.0 | 500.00 |

Total JMeter samples: 5.

## Interpretation (complete after inspecting HTML dashboard and Activity Monitor)
- Compare error rates and P95 times across all six runs.
- Identify the request with the highest P95 time and error percentage.
- Check for timeouts, connection failures, and assertion failures.
- Remember that the application uses an in-memory array and assigns IDs as array length + 1; simultaneous creates and deletes can produce ID collisions and unexpected 404 responses.
- Record actual observed CPU and RAM usage; do not guess server metrics.
- Consider more gradual ramp-up, fewer concurrent threads, persistent storage and unique ID generation for the app.
