# JMeter Report - load_100

This summary is computed from measured JMeter JTL output.

Configuration: threads=100, ramp-up=1s, loops=1, duration=0s, duration assertion=2000ms for duration profiles.

| API request | Samples | Error rate | Avg (ms) | P95 (ms) | Max (ms) | Requests/sec |
|---|---:|---:|---:|---:|---:|---:|
| 01 GET all characters | 100 | 0.00% | 7.5 | 51.0 | 52.0 | 108.70 |
| 02 POST create random character | 100 | 0.00% | 2.1 | 13.0 | 16.0 | 115.21 |
| 03 GET created character | 100 | 0.00% | 1.4 | 7.0 | 9.0 | 120.05 |
| 04 PUT update created character | 100 | 0.00% | 1.3 | 6.0 | 9.0 | 120.48 |
| 05 DELETE created character | 100 | 0.00% | 1.1 | 4.0 | 9.0 | 120.63 |

Total JMeter samples: 500.

## Interpretation (complete after inspecting HTML dashboard and Activity Monitor)
- Compare error rates and P95 times across all six runs.
- Identify the request with the highest P95 time and error percentage.
- Check for timeouts, connection failures, and assertion failures.
- Remember that the application uses an in-memory array and assigns IDs as array length + 1; simultaneous creates and deletes can produce ID collisions and unexpected 404 responses.
- Record actual observed CPU and RAM usage; do not guess server metrics.
- Consider more gradual ramp-up, fewer concurrent threads, persistent storage and unique ID generation for the app.
