# Data Point Values (v2 beta)

<aside class="notice">
Version 2 is in <strong>beta</strong>. Its contract can still change until it is stable. Lists are paged as described in <a href="#basic-operations-paging">Paging</a>.
</aside>

The data points the API can read and write: what each one is, and what the entity has reported for it.

Read-only and calculated answers are not exposed, and neither are data points in components that are not selected.

The data point names, values and dates in the examples below are illustrative.

## GET /entities/{entity_uuid}/responses/{response_uuid}/accessible-data-points

Returns the data points that can be read and written through the API, paged. Each has its definition and what the entity has reported so far.

| Filter          | Type      | Default | Limit |
|-----------------|-----------|---------|-------|
| `visible`       | boolean   |         |       |
| `required`      | boolean   |         |       |
| `valid`         | boolean   |         |       |
| `answered`      | boolean   |         |       |
| `created_since` | timestamp |         |       |
| `updated_since` | timestamp |         |       |
| `cursor`        | string    |         |       |
| `limit`         | integer   | 15      | 100   |

```shell
curl "https://api.gresb.com/api/v2/entities/5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13/responses/c4a7e2d9-6b13-4f58-9e0a-7d21f3b8c645/accessible-data-points?limit=3" \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "data": [
    {
      "definition": {
        "name": "risk-management.social-risk.design.assessment",
        "version": 1,
        "data_type": { "name": "YesNo", "version": 1 },
        "unit": null
      },
      "required": true,
      "visible": true,
      "value": "Yes",
      "valid": true,
      "errors": [],
      "created_at": "2026-11-18T10:05:42Z",
      "updated_at": "2026-11-27T09:21:03Z",
      "etag": "\"4\""
    },
    {
      "definition": {
        "name": "risk-management.social-risk.design.evidences",
        "version": 1,
        "data_type": { "name": "Evidences", "version": 1 },
        "unit": null
      },
      "required": true,
      "visible": true,
      "value": [
        {
          "type": "file",
          "file_uuid": "9c2e7b14-3d0a-4f61-8a5e-b7d1c4f09e23",
          "description": "",
          "shared_with_investors": false
        }
      ],
      "valid": false,
      "errors": [{ "code": "evidence_missing_context", "message": "Add a description to each evidence item." }],
      "created_at": "2026-11-20T11:02:45Z",
      "updated_at": "2026-11-27T09:40:12Z",
      "etag": "\"12\""
    },
    {
      "definition": {
        "name": "risk-management.social-risk.design.not-assessed-reason",
        "version": 1,
        "data_type": { "name": "text", "version": 1 },
        "unit": null
      },
      "required": false,
      "visible": true,
      "value": null,
      "valid": null,
      "errors": [],
      "created_at": null,
      "updated_at": null,
      "etag": null
    }
  ],
  "links": {
    "next": "https://api.gresb.com/api/v2/entities/5b0e8c3a-…/responses/c4a7e2d9-…/accessible-data-points?limit=3&cursor=eyJwIjozfQ"
  },
  "meta": {}
}
```

- `definition` holds what does not change per response: name, version, data type and unit.
- The other keys describe this response: `required`, `visible`, `value`, `valid`, `errors`, `created_at`, `updated_at` and `etag`.
- A data point with no value has `value`, `valid`, `created_at`, `updated_at` and `etag` set to `null` and an empty `errors` list. Use `answered=false` to list those.
- Evidence files are part of the evidence data point's value. See [Evidence Files (v2 beta)](#evidence-files-v2-beta).
- `visible` is whether the data point is shown right now. A hidden one can't be written until it is. Which answers show or hide it is in the `show_rules` of the [structure](#responses-v2-beta-get-entities-entity_uuid-responses-response_uuid-structure). In the example, `evidences` is visible because `assessment` is answered "Yes".

## GET /entities/{entity_uuid}/responses/{response_uuid}/accessible-data-points/{name}

Reads one data point, with its `ETag`.

This endpoint accepts no filters.

```shell
curl https://api.gresb.com/api/v2/entities/{entity_uuid}/responses/{response_uuid}/accessible-data-points/reporting.disclosure.annual-report.review.verified.scheme \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`, with the header `ETag: "2"`

```json
{
  "definition": {
    "name": "reporting.disclosure.annual-report.review.verified.scheme",
    "version": 1,
    "data_type": { "name": "AssuranceScheme", "version": 1 },
    "unit": null
  },
  "required": true,
  "visible": true,
  "value": "AA1000AS",
  "valid": true,
  "errors": [],
  "created_at": "2026-11-19T15:41:08Z",
  "updated_at": "2026-11-19T15:47:20Z",
  "etag": "\"2\""
}
```

> The data point is not part of this response, or is not exposed through the API: `404 Not Found`

```json
{
  "code": "data_point_not_found",
  "message": "This data point is not available for this response."
}
```

The data point in the example is visible because every question above it in the [structure](#responses-v2-beta-get-entities-entity_uuid-responses-response_uuid-structure) has the answer its `show_rules` need, ending with "Externally verified" on `review.type`. Picking "Externally assured" there would hide it and show `assured.scheme` instead.

A data point with no value yet returns `200` with `"value": null`.

Other outcomes:

| Status          | Code                   | When |
|-----------------|------------------------|------|
| `404 Not Found` | `data_point_not_found` | The data point is not part of this response, or is not exposed through the API. |

## PUT /entities/{entity_uuid}/responses/{response_uuid}/accessible-data-points/{name}

Sets one value. Returns the data point as `GET` does.

This endpoint accepts no filters. Send the value's `ETag` in the `If-Match` header. If someone changed the value since it was read, the write is refused with `409`.

```shell
curl -X PUT https://api.gresb.com/api/v2/entities/{entity_uuid}/responses/{response_uuid}/accessible-data-points/risk-management.social-risk.design.assessment \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -H 'If-Match: "3"' \
  -d @- <<JSON
```

> Request:

```json
{ "value": "Yes" }
```

> Response: `200 OK`, with the header `ETag: "4"`

```json
{
  "definition": {
    "name": "risk-management.social-risk.design.assessment",
    "version": 1,
    "data_type": { "name": "YesNo", "version": 1 },
    "unit": null
  },
  "required": true,
  "visible": true,
  "value": "Yes",
  "valid": true,
  "errors": [],
  "created_at": "2026-11-18T10:05:42Z",
  "updated_at": "2026-11-27T09:21:03Z",
  "etag": "\"4\""
}
```

> Someone changed the value since the client read it: `409 Conflict`

```json
{
  "code": "stale_value",
  "message": "The value changed since version \"3\". Read it again and retry."
}
```

> The value breaks the data type's rules: `422 Unprocessable Content`

```json
{
  "code": "validation_error",
  "errors": [
    { "field": "value", "code": "unknown_option", "message": "Use one of: Yes, No." }
  ]
}
```

A write can show or hide other data points. To see which, read the [accessible data points](#data-point-values-v2-beta-get-entities-entity_uuid-responses-response_uuid-accessible-data-points) again, for example with `visible=true`.

Other outcomes:

| Status                      | Code               | When |
|-----------------------------|--------------------|------|
| `409 Conflict`              | `stale_value`      | Someone changed the value since the client read it. |
| `422 Unprocessable Content` | `validation_error` | The value breaks the data type's rules. Each entry in `errors` has its own code, such as `unknown_option`. |

## DELETE /entities/{entity_uuid}/responses/{response_uuid}/accessible-data-points/{name}

Clears a value. Returns the same shape as `PUT`.

This endpoint accepts no filters. Send the value's `ETag` in the `If-Match` header. If someone changed the value since it was read, the write is refused with `409`.

```shell
curl -X DELETE https://api.gresb.com/api/v2/entities/{entity_uuid}/responses/{response_uuid}/accessible-data-points/risk-management.social-risk.design.assessment \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H 'If-Match: "4"'
```

> Response: `200 OK`, with the header `ETag: "5"`

```json
{
  "definition": {
    "name": "risk-management.social-risk.design.assessment",
    "version": 1,
    "data_type": { "name": "YesNo", "version": 1 },
    "unit": null
  },
  "required": true,
  "visible": true,
  "value": null,
  "valid": null,
  "errors": [],
  "created_at": "2026-11-18T10:05:42Z",
  "updated_at": "2026-11-27T09:24:47Z",
  "etag": "\"5\""
}
```

## POST /entities/{entity_uuid}/responses/{response_uuid}/accessible-data-points

Sets several values in one call. Returns the outcome for each.

This endpoint accepts no filters. It accepts an `Idempotency-Key` header, so that the request can be retried safely.

```shell
curl -X POST https://api.gresb.com/api/v2/entities/{entity_uuid}/responses/{response_uuid}/accessible-data-points \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -H "Idempotency-Key: 4f1d2c9e-batch-2026-11-27" \
  -d @- <<JSON
```

> Request:

```json
{
  "items": [
    {
      "data_point": "development.stakeholder-engagement.safety.metrics.near-misses",
      "value": 3,
      "if_match": "\"4\""
    },
    {
      "data_point": "risk-management.social-risk.design.assessment",
      "value": "Yes"
    },
    {
      "data_point": "risk-management.social-risk.design.evidences",
      "value": [
        {
          "type": "file",
          "file_uuid": "9c2e7b14-3d0a-4f61-8a5e-b7d1c4f09e23",
          "description": "Social risk policy, section 3",
          "shared_with_investors": false
        }
      ]
    }
  ]
}
```

> Response: `200 OK`

```json
{
  "results": [
    {
      "data_point": { "name": "development.stakeholder-engagement.safety.metrics.near-misses", "version": 2 },
      "outcome": "unchanged",
      "etag": "\"4\"",
      "errors": []
    },
    {
      "data_point": { "name": "risk-management.social-risk.design.assessment", "version": 1 },
      "outcome": "updated",
      "etag": "\"4\"",
      "errors": []
    },
    {
      "data_point": { "name": "risk-management.social-risk.design.evidences", "version": 1 },
      "outcome": "invalid",
      "etag": "\"12\"",
      "errors": [{ "code": "evidence_scan_pending", "message": "Wait until the file's malware scan has finished, then retry." }]
    }
  ]
}
```

Items are applied one by one in the order sent, because a value can show or hide a later data point. In the example, `assessment` makes `evidences` visible before it is written.

Each item succeeds or fails on its own, and its `outcome` is `created`, `updated`, `unchanged`, `invalid`, `conflict` (stale `if_match`) or `not_found`.

At most 200 items per call. A larger request gets `413`.
