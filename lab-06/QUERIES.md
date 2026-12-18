# Queries

Run by hand at https://grizik.tech/obs/vmui/ on 2026-12-18 around 20:15 Kyiv, after ~240 requests to both environments and one 500 on purpose (`/integration/cats?page=x`).

## 1. Error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="chr0meH"}[5m]))
```

```
{env="integration"}  0.0033333333333333335
{env="prod"}         0
```

The one 500 I made in integration shows up, prod has no errors. The first time I ran it both were 0, because the 500 was older than 5 minutes, so I made another one.

## 2. p95 latency by environment

```promql
histogram_quantile(0.95,
  sum by (le, env) (rate(app_request_seconds_bucket{student="chr0meH"}[5m])))
```

```
{env="integration"}  0.023898437499999998
{env="prod"}         0.023812500000000007
```

About 24 ms in both, basically the same.

## 3. My own: do the two copies in each environment get the same amount of traffic?

```promql
sum by (env, copy) (rate(app_requests_total{student="chr0meH"}[5m]))
```

```
{env="integration", copy="0"}  0.15666666666666668
{env="integration", copy="1"}  0.19999999999999998
{env="prod", copy="0"}         0.2
{env="prod", copy="1"}         0.14333333333333334
```

Not exactly the same. In integration copy 1 got more, in prod copy 0 got more.
