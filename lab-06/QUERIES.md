# Queries

Run at https://grizik.tech/obs/vmui/ against `{student="chr0meH"}`.

## 1. Error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="chr0meH"}[5m]))
  /
sum by (env) (rate(app_requests_total{student="chr0meH"}[5m]))
```

```
<<result>>
```

## 2. p95 latency by environment, from the histogram

```promql
histogram_quantile(0.95,
  sum by (le, env) (rate(app_request_seconds_bucket{student="chr0meH"}[5m])))
```

```
<<result>>
```

## 3. My own: requests per second by environment and route

```promql
sum by (env, route) (rate(app_requests_total{student="chr0meH"}[5m]))
```

```
<<result>>
```
