# Reference Data (v2 beta)

<aside class="notice">
Version 2 is in <strong>beta</strong>. Its contract can still change until it is stable. Lists are paged as described in <a href="#basic-operations-paging">Paging</a>.
</aside>

Reference data says what a value must look like before it is sent. A **data point definition** says what a data point means, its limits and its data type. A **data type** gives the shape of a value. Both have versions.

A response uses one version of each definition, the one named in its [structure](#responses-v2-beta-get-entities-entity_uuid-responses-response_uuid-structure) and in its [accessible data points](#data-point-values-v2-beta).

The names, labels, descriptions, constraints and values in the examples below are illustrative.

## GET /data-types/{name}/versions

Returns every version of a data type, oldest first, each in full.

| Filter   | Type    | Default | Limit |
|----------|---------|---------|-------|
| `cursor` | string  |         |       |
| `limit`  | integer | 15      | 100   |

```shell
curl https://api.gresb.com/api/v2/data-types/VerticalDesignRequirement/versions \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "data": [
    {
      "name": "VerticalDesignRequirement",
      "version": 1,
      "kind": "enumeration",
      "description": "DC enum: VerticalDesignRequirementsOptions",
      "values": [
        "Carbon reduction intensity threshold",
        "Minimum design PUE (dPUE)",
        "Other"
      ]
    },
    {
      "name": "VerticalDesignRequirement",
      "version": 2,
      "kind": "enumeration",
      "description": "DC enum: VerticalDesignRequirementsOptions",
      "values": [
        "Carbon reduction intensity threshold",
        "Cooling technology selection aligned with water availability",
        "Minimum design PUE (dPUE)",
        "Other"
      ]
    }
  ],
  "links": { "next": null },
  "meta": {}
}
```

> No data type with this name: `404 Not Found`

```json
{
  "code": "data_type_not_found",
  "message": "No data type with this name."
}
```

Each item has the same fields as [one version of a data type](#reference-data-v2-beta-get-data-types-name-versions-version), including `values`, `element_type` or `element_types` for its kind. The built-in types have only version 1.

Other outcomes:

| Status          | Code                  | When |
|-----------------|-----------------------|------|
| `404 Not Found` | `data_type_not_found` | There is no data type with this name. |

## GET /data-types/{name}/versions/{version}

Returns the shape of a value.

This endpoint accepts no filters.

A data type is one of four kinds: `primitive`, `enumeration`, `set` or `tuple`. There is one example per kind below. A type made of other types points to them by `{ name, version }` instead of including them.

### Primitive

```shell
curl https://api.gresb.com/api/v2/data-types/float/versions/1 \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "name": "float",
  "version": 1,
  "kind": "primitive",
  "description": null
}
```

> A value of this type:

```json
1234.5
```

The five built-in types: `text`, `integer`, `float`, `boolean` and `timestamp`. They are always version 1 and have no description. Limits such as "0 or more" are set on the data point definition, not on the type.

### Enumeration

```shell
curl https://api.gresb.com/api/v2/data-types/VerticalDesignRequirement/versions/2 \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "name": "VerticalDesignRequirement",
  "version": 2,
  "kind": "enumeration",
  "description": "DC enum: VerticalDesignRequirementsOptions",
  "values": [
    "Carbon reduction intensity threshold",
    "Cooling technology selection aligned with water availability",
    "Minimum design PUE (dPUE)",
    "Other"
  ]
}
```

> A value of this type:

```json
"Minimum design PUE (dPUE)"
```

A fixed list of choices. Each choice is stored as its display text; there is no separate code.

### Set

```shell
curl https://api.gresb.com/api/v2/data-types/VerticalDesignRequirements/versions/2 \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "name": "VerticalDesignRequirements",
  "version": 2,
  "kind": "set",
  "description": "DC set wrapping VerticalDesignRequirementsOptions (multi-select).",
  "element_type": { "name": "VerticalDesignRequirement", "version": 2 }
}
```

> A value of this type:

```json
["Minimum design PUE (dPUE)", "Other"]
```

A list of items that all have the same type. A set of an enumeration is a multi-select; a set of a tuple is a table.

### Tuple

```shell
curl https://api.gresb.com/api/v2/data-types/Facility/versions/1 \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "name": "Facility",
  "version": 1,
  "kind": "tuple",
  "description": "(facility uuid, lifecycle stage, included in reporting boundary, weight GAV)",
  "element_types": [
    { "name": "text", "version": 1 },
    { "name": "LifecycleStage", "version": 1 },
    { "name": "YesNo", "version": 1 },
    { "name": "float", "version": 1 }
  ]
}
```

> A value of this type:

```json
["9c2e7b14-3d0a-4f61-8a5e-b7d1c4f09e23", "Operational", "Yes", 0.35]
```

A fixed row of parts, each with its own type. The parts are kept in order but are not named; only the description says what each position means.

## GET /data-point-definitions/{name}/versions

Returns every version of a data point definition, oldest first, each in full.

| Filter   | Type    | Default | Limit |
|----------|---------|---------|-------|
| `cursor` | string  |         |       |
| `limit`  | integer | 15      | 100   |

```shell
curl https://api.gresb.com/api/v2/data-point-definitions/development.stakeholder-engagement.safety.metrics.near-misses/versions \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "data": [
    {
      "name": "development.stakeholder-engagement.safety.metrics.near-misses",
      "version": 1,
      "label": "Near misses",
      "description": "The number of near misses recorded during the reporting period.",
      "constraint": null,
      "data_type": {
        "name": "integer",
        "version": 1,
        "kind": "primitive",
        "description": null
      }
    },
    {
      "name": "development.stakeholder-engagement.safety.metrics.near-misses",
      "version": 2,
      "label": "Near misses",
      "description": "The number of near misses recorded on the development site during the reporting period, including those reported by contractors.",
      "constraint": "value >= 0",
      "data_type": {
        "name": "integer",
        "version": 1,
        "kind": "primitive",
        "description": null
      }
    }
  ],
  "links": { "next": null },
  "meta": {}
}
```

> No definition with this name: `404 Not Found`

```json
{
  "code": "data_point_definition_not_found",
  "message": "No data point definition with this name."
}
```

Each item has the same fields as [one version of a data point definition](#reference-data-v2-beta-get-data-point-definitions-name-versions-version): label, description, constraint and the data type in full. A response uses one version of each definition; this list shows the others too.

Other outcomes:

| Status          | Code                              | When |
|-----------------|-----------------------------------|------|
| `404 Not Found` | `data_point_definition_not_found` | There is no definition with this name. |

## GET /data-point-definitions/{name}/versions/{version}

Returns what the data point means, its limits, and its data type in full.

This endpoint accepts no filters.

```shell
curl https://api.gresb.com/api/v2/data-point-definitions/leadership.decision-maker.health-and-safety.person/versions/1 \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "name": "leadership.decision-maker.health-and-safety.person",
  "version": 1,
  "label": "Health and safety decision-maker",
  "description": "The name and job title of the most senior individual accountable for health and safety — the prevention of harm to the workforce, to contractors and to the people around the asset. Captured as a single name-and-title pair because the title is what makes the name interpretable: it is the evidence of seniority, not a decorative attribute. Only populated when health and safety is selected as a topic with an accountable decision-maker; the same individual may appear in more than one topic branch. This is personal data about a named employee and is not part of the public benchmark output.",
  "constraint": null,
  "data_type": {
    "name": "EmployeeNameJobTitle",
    "version": 1,
    "kind": "tuple",
    "description": "Employee name + job title.",
    "element_types": [
      { "name": "text", "version": 1 },
      { "name": "text", "version": 1 }
    ]
  }
}
```

> A value of this data point:

```json
["Jane Doe", "Head of Health and Safety"]
```

The example is a definition whose data type is a tuple: the name and job title of the person accountable for health and safety.

- `label` is the display name of the definition and can be empty.
- `constraint` is a rule on the value written as an expression, such as `"value >= 0"`. It is `null` when there is none.
- `data_type` has the same fields as [one version of a data type](#reference-data-v2-beta-get-data-types-name-versions-version).
