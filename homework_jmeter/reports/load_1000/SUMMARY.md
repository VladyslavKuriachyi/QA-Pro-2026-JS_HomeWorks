# JMeter Report - load_1000

This summary is computed from measured JMeter JTL output.

Configuration: threads=1000, ramp-up=1s, loops=2, duration=0s, duration assertion=2000ms for duration profiles.

| API request | Samples | Error rate | Avg (ms) | P95 (ms) | Max (ms) | Requests/sec |
|---|---:|---:|---:|---:|---:|---:|
| 01 GET all characters | 2000 | 0.00% | 522.6 | 2051.1 | 2198.0 | 672.27 |
| 02 POST create random character | 2000 | 0.00% | 8.5 | 35.0 | 94.0 | 710.73 |
| 03 GET created character | 2000 | 0.00% | 8.8 | 38.0 | 101.0 | 734.21 |
| 04 PUT update created character | 2000 | 0.00% | 8.6 | 37.0 | 112.0 | 735.56 |
| 05 DELETE created character | 2000 | 0.00% | 7.7 | 30.0 | 93.0 | 738.01 |

Total JMeter samples: 10000.

## Interpretation (complete after inspecting HTML dashboard and Activity Monitor)
- Compare error rates and P95 times across all six runs.
- Identify the request with the highest P95 time and error percentage.
- Check for timeouts, connection failures, and assertion failures.
- Remember that the application uses an in-memory array and assigns IDs as array length + 1; simultaneous creates and deletes can produce ID collisions and unexpected 404 responses.
- Record actual observed CPU and RAM usage; do not guess server metrics.
- Consider more gradual ramp-up, fewer concurrent threads, persistent storage and unique ID generation for the app.
