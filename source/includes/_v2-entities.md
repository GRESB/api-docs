# Reporting Entities (v2 beta)

<aside class="notice">
Version 2 is in <strong>beta</strong>. Its contract can still change until it is stable. Lists are paged as described in <a href="#basic-operations-paging">Paging</a>.
</aside>

The reporting entities the data partner has access to. The fields are the same as in version 1 ([Reporting Entities](#reporting-entities)), plus the entity's `uuid`, which every other version 2 path uses.

Lists use the [cursor pages](#basic-operations-paging) of version 2 instead of the `page` and `per_page` parameters and the `per-page`, `total` and `link` headers of version 1.

`legacy_id` is the numeric `id` used by version 1. It is returned only so that clients can match the entities they already store. It is kept for one year and removed the year after, which will be a breaking change. Paths take the `uuid` only.

## GET /entities

Returns the entities the data partner has access to.

| Filter          | Type      | Default | Limit |
|-----------------|-----------|---------|-------|
| `updated_since` | timestamp |         |       |
| `cursor`        | string    |         |       |
| `limit`         | integer   | 15      | 100   |

```shell
curl "https://api.gresb.com/api/v2/entities?limit=2" \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "data": [
    {
      "uuid": "5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13",
      "legacy_id": 12345,
      "name": "Harbour Office Fund",
      "manager": "Harbour Capital Partners",
      "hq_country_code": "NL",
      "hq_country_name": "Netherlands",
      "address": "Barbara Strozzilaan 374",
      "reporting_preferences": {
        "currency": "EUR",
        "area_units_name": "Square Meters",
        "reporting_period": "fiscal",
        "reporting_period_month": 4,
        "reporting_period_month_name": "April"
      },
      "created_at": "2025-01-14T10:12:03Z",
      "updated_at": "2026-11-20T14:02:11Z"
    },
    {
      "uuid": "8d41f0b7-62ae-4c39-9b15-e7a0c3d2f86b",
      "legacy_id": 12346,
      "name": "Harbour Logistics Fund",
      "manager": "Harbour Capital Partners",
      "hq_country_code": "NL",
      "hq_country_name": "Netherlands",
      "address": "Barbara Strozzilaan 374",
      "reporting_preferences": {
        "currency": "EUR",
        "area_units_name": "Square Meters",
        "reporting_period": "calendar",
        "reporting_period_month": 1,
        "reporting_period_month_name": "January"
      },
      "created_at": "2025-02-03T08:45:51Z",
      "updated_at": "2026-10-02T09:30:27Z"
    }
  ],
  "links": {
    "next": "https://api.gresb.com/api/v2/entities?limit=2&cursor=eyJwIjoyfQ"
  },
  "meta": {}
}
```

## GET /entities/{entity_uuid}

Returns one entity.

This endpoint accepts no filters.

```shell
curl https://api.gresb.com/api/v2/entities/5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13 \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "uuid": "5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13",
  "legacy_id": 12345,
  "name": "Harbour Office Fund",
  "manager": "Harbour Capital Partners",
  "hq_country_code": "NL",
  "hq_country_name": "Netherlands",
  "address": "Barbara Strozzilaan 374",
  "reporting_preferences": {
    "currency": "EUR",
    "area_units_name": "Square Meters",
    "reporting_period": "fiscal",
    "reporting_period_month": 4,
    "reporting_period_month_name": "April"
  },
  "created_at": "2025-01-14T10:12:03Z",
  "updated_at": "2026-11-20T14:02:11Z"
}
```

> Unknown entity, or one the data partner has no access to: `404 Not Found`

```json
{
  "code": "entity_not_found",
  "message": "No entity with this UUID is available to you."
}
```

Other outcomes:

| Status          | Code               | When |
|-----------------|--------------------|------|
| `404 Not Found` | `entity_not_found` | The entity is unknown, or the data partner has no access to it. |
