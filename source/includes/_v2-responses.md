# Responses (v2 beta)

<aside class="notice">
Version 2 is in <strong>beta</strong>. Its contract can still change until it is stable. Lists are paged as described in <a href="#basic-operations-paging">Paging</a>.
</aside>

An entity's assessment response. Surveys themselves are not exposed: everything starts from an entity's response.

## GET /entities/{entity_uuid}/responses

Returns the entity's responses.

| Filter          | Type      | Accepted values                | Default | Limit |
|-----------------|-----------|--------------------------------|---------|-------|
| `year`          | integer   |                                |         |       |
| `status`        | string    | `open`, `submitted`, `scored`  |         |       |
| `updated_since` | timestamp |                                |         |       |
| `cursor`        | string    |                                |         |       |
| `limit`         | integer   |                                | 15      | 100   |

```shell
curl "https://api.gresb.com/api/v2/entities/5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13/responses?year=2026&status=open&limit=20" \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "data": [
    {
      "uuid": "c4a7e2d9-6b13-4f58-9e0a-7d21f3b8c645",
      "title": "2026 Real Estate Assessment",
      "year": 2026,
      "status": "open",
      "selected_components": [
        { "uuid": "3f6a1c84-b2d9-4e07-a5c3-9d8e0f12b7a6", "title": "Management" },
        { "uuid": "0e9d4b61-2a7c-4f3e-b8d5-61c0a2e7f934", "title": "Performance" }
      ],
      "percentage_complete": 64,
      "submitted_at": null,
      "created_at": "2026-04-01T08:00:00Z",
      "updated_at": "2026-11-20T14:02:11Z"
    }
  ],
  "links": { "next": null },
  "meta": {}
}
```

`selected_components` lists the components the entity has selected in the browser. It is empty until they do, and until then most data points are hidden. Preview and deleted responses are not listed.

## GET /entities/{entity_uuid}/responses/{response_uuid}

Returns the response: its status, selected components and entity.

This endpoint accepts no filters.

```shell
curl https://api.gresb.com/api/v2/entities/5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13/responses/c4a7e2d9-6b13-4f58-9e0a-7d21f3b8c645 \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "uuid": "c4a7e2d9-6b13-4f58-9e0a-7d21f3b8c645",
  "title": "2026 Real Estate Assessment",
  "year": 2026,
  "status": "open",
  "selected_components": [
    { "uuid": "3f6a1c84-b2d9-4e07-a5c3-9d8e0f12b7a6", "title": "Management" },
    { "uuid": "0e9d4b61-2a7c-4f3e-b8d5-61c0a2e7f934", "title": "Performance" }
  ],
  "entity": { "uuid": "5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13", "name": "Harbour Office Fund" }
}
```

## GET /entities/{entity_uuid}/responses/{response_uuid}/structure

Returns the whole survey behind the response, as a tree of components, sections and questions.

This endpoint accepts no filters.

```shell
curl https://api.gresb.com/api/v2/entities/5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13/responses/c4a7e2d9-6b13-4f58-9e0a-7d21f3b8c645/structure \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "response_uuid": "c4a7e2d9-6b13-4f58-9e0a-7d21f3b8c645",
  "components": [
    {
      "uuid": "0183fa5a-a5f8-44b8-b909-ef9a66d48c17",
      "title": "Management",
      "sections": [
        {
          "uuid": "95c61c77-c26f-4511-bd6f-00ab56b75119",
          "title": "Reporting",
          "sections": [
            {
              "uuid": "27640931-5355-41fa-a7ca-fa78bc585ec1",
              "title": "RP1",
              "pre_validation_eligible": true,
              "sections": [],
              "questions": [
                {
                  "uuid": "49565b8c-bfe4-4044-a7ca-329016890d49",
                  "title": "Does the entity disclose its sustainability actions and/or performance?",
                  "description": null,
                  "answer": {
                    "uuid": "8f6dc8a4-26ee-46e6-9e3d-3013f556df06",
                    "type": { "code": "single_option", "label": "Single choice" },
                    "data_point": { "name": "reporting.disclosure.exists", "version": 1 },
                    "data_type": { "name": "YesNo", "version": 1, "kind": "enumeration" },
                    "options": ["Yes", "No"]
                  },
                  "show_rules": [
                    { "value": "Yes", "shows": ["2699c41a-c40a-447d-9a1e-b084d87739dd"] }
                  ],
                  "questions": [
                    {
                      "uuid": "2699c41a-c40a-447d-9a1e-b084d87739dd",
                      "title": "Please select all applicable options (multiple answers possible)",
                      "description": null,
                      "answer": {
                        "uuid": "57f74a0e-7ca7-49fc-86fd-ae6762f7e35f",
                        "type": { "code": "multi_option", "label": "Multiple choice" },
                        "data_point": { "name": "reporting.disclosure.channels", "version": 1 },
                        "data_type": { "name": "DisclosureChannels", "version": 1, "kind": "set" },
                        "options": [
                          "Section in Annual Report",
                          "Stand-alone sustainability report",
                          "Integrated report",
                          "Entity's website",
                          "Other"
                        ],
                        "min_answers": 1
                      },
                      "show_rules": [
                        { "value": "Section in Annual Report", "shows": ["7488077d-dd57-4f96-a8b3-98c0263bb2db"] }
                      ],
                      "questions": [
                        {
                          "uuid": "7488077d-dd57-4f96-a8b3-98c0263bb2db",
                          "title": "Disclosure is third-party reviewed",
                          "description": null,
                          "answer": {
                            "uuid": "94c3a68d-75d0-4233-9c00-f672b3d69d79",
                            "type": { "code": "single_option", "label": "Single choice" },
                            "data_point": { "name": "reporting.disclosure.annual-report.review.exists", "version": 1 },
                            "data_type": { "name": "YesNo", "version": 1, "kind": "enumeration" },
                            "options": ["Yes", "No"]
                          },
                          "show_rules": [
                            { "value": "Yes", "shows": ["9555fe14-b8e9-45ec-a222-bb043d9243dc"] }
                          ],
                          "questions": [
                            {
                              "uuid": "9555fe14-b8e9-45ec-a222-bb043d9243dc",
                              "title": "Select the level of third-party review",
                              "description": null,
                              "answer": {
                                "uuid": "e5097cff-0b94-4b06-8d70-2a00a2299a75",
                                "type": { "code": "single_option", "label": "Single choice" },
                                "data_point": { "name": "reporting.disclosure.annual-report.review.type", "version": 1 },
                                "data_type": { "name": "ReviewLevel", "version": 1, "kind": "enumeration" },
                                "options": ["Externally checked", "Externally verified", "Externally assured"]
                              },
                              "show_rules": [
                                { "value": "Externally verified", "shows": ["63841b97-292d-4a4d-a3de-412fa3d39582"] },
                                { "value": "Externally assured", "shows": ["49b20d9a-e196-467c-9d9b-0875c307add1"] }
                              ],
                              "questions": [
                                {
                                  "uuid": "63841b97-292d-4a4d-a3de-412fa3d39582",
                                  "title": "Select the scheme used for the external verification",
                                  "description": null,
                                  "answer": {
                                    "uuid": "d686f90a-f5d0-430e-a92e-7065dd9e11ce",
                                    "type": { "code": "single_option", "label": "Single choice" },
                                    "data_point": { "name": "reporting.disclosure.annual-report.review.verified.scheme", "version": 1 },
                                    "data_type": { "name": "AssuranceScheme", "version": 1, "kind": "enumeration" },
                                    "options": ["AA1000AS", "ISAE 3000", "ISO 14064-3", "Other"]
                                  },
                                  "show_rules": [],
                                  "questions": [
                                    {
                                      "uuid": "b3e07c52-91d4-4a6f-8c2e-5f1a9d7e0b48",
                                      "title": "Provide the verification statement",
                                      "description": null,
                                      "answer": {
                                        "uuid": "6a2f9e17-4c08-4b3d-a5e1-0d7c8b2f6e93",
                                        "type": { "code": "multi_evidence", "label": "Multiple evidence" },
                                        "data_point": { "name": "reporting.disclosure.annual-report.review.verified.evidences", "version": 1 },
                                        "data_type": { "name": "Evidences", "version": 1, "kind": "set" },
                                        "evidence_rules": {
                                          "accepted_types": ["file", "hyperlink"],
                                          "description_required": true
                                        }
                                      },
                                      "show_rules": [],
                                      "questions": []
                                    }
                                  ]
                                },
                                {
                                  "uuid": "49b20d9a-e196-467c-9d9b-0875c307add1",
                                  "title": "Select the scheme used for the external assurance",
                                  "description": null,
                                  "answer": {
                                    "uuid": "036fe1a1-1c32-4cb7-af45-9a6960707f7c",
                                    "type": { "code": "single_option", "label": "Single choice" },
                                    "data_point": { "name": "reporting.disclosure.annual-report.review.assured.scheme", "version": 1 },
                                    "data_type": { "name": "AssuranceScheme", "version": 1, "kind": "enumeration" },
                                    "options": ["AA1000AS", "ISAE 3000", "ISO 14064-3", "Other"]
                                  },
                                  "show_rules": [],
                                  "questions": []
                                }
                              ]
                            }
                          ]
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          ],
          "questions": []
        }
      ],
      "questions": []
    }
  ]
}
```

This is the structure of the whole survey, not of this response: every question and answer is listed, whatever the entity has answered, hidden or left out. It is the same for every response to that survey. Use the [accessible data points](#data-point-values-v2-beta) and the [progress](#responses-v2-beta-get-entities-entity_uuid-responses-response_uuid-progress) for what applies to this response.

The example is cut down to one branch of one indicator (`RP1`). The data type names, the option lists and the evidence question in it are illustrative.

**Answers**

Each question has exactly one `answer`. It names its data point and carries its `data_type` as `{ name, version, kind }`; see [Reference Data (v2 beta)](#reference-data-v2-beta-get-data-types-name-versions-version) for the full shape.

- Single-choice and multiple-choice answers list their `options`: the choices picked for this question, in display order.
- A multiple-choice answer also gives `min_answers`, the fewest choices that must be ticked.
- Evidence answers (`single_evidence`, one item; `multi_evidence`, a list) give their `evidence_rules`. `accepted_types` is `["file"]`, `["hyperlink"]` or both. `description_required` says whether each item needs a description. In a multiple-evidence answer, two items can't have the same file or link together with the same description.
- Answers of other types leave out `options` and `evidence_rules`.

**Pre-validation**

The innermost sections, the ones that hold an indicator's questions (`RP1` in the example), carry `pre_validation_eligible`: whether pre-validation can apply to the indicator, meaning last year's review outcome may be carried over. Every such section has the field, set to `true` or `false`. It is set on the survey and is the same for every response. It does not say whether this response's indicator has been pre-validated; the API does not expose that. Components and outer sections leave the field out.

**Show rules**

Each question lists its `show_rules`: which of its own sub-questions each choice of its answer shows. Each rule has one `value`, which is one of the question's `options`, and `shows`, the UUIDs of the sub-questions that appear when that value is picked, or, for a multiple-choice answer, ticked.

In the example, picking "Yes" on "Does the entity disclose…" shows "Please select all applicable options", and the two choices of "Select the level of third-party review" show different scheme questions, so only one of them can be visible at a time.

A rule only ever depends on the question's own answer and only shows its direct sub-questions. A question that is hidden hides everything below it, whatever its rules say. `show_rules` is empty when the question has no rules.

## GET /entities/{entity_uuid}/responses/{response_uuid}/progress

Returns the status of the response, which accessible data points are complete and incomplete, the overall progress, the requirements that only some assessments have, and whether the response as a whole is valid.

This endpoint accepts no filters.

```shell
curl https://api.gresb.com/api/v2/entities/5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13/responses/c4a7e2d9-6b13-4f58-9e0a-7d21f3b8c645/progress \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "status": "open",
  "year": 2026,
  "entity": { "uuid": "5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13", "name": "Harbour Office Fund" },
  "accessible_data_points": {
    "incomplete": [
      {
        "data_point": { "name": "risk-management.social-risk.design.evidences", "version": 1 },
        "required": true,
        "errors": []
      },
      {
        "data_point": { "name": "risk-management.social-risk.design.not-assessed-reason", "version": 1 },
        "required": false,
        "errors": []
      },
      {
        "data_point": { "name": "landlord_energy_consumption", "version": 3 },
        "required": true,
        "errors": [
          { "code": "must_be_positive", "message": "Energy consumption must be 0 or more." }
        ]
      }
    ],
    "complete": [
      {
        "data_point": { "name": "risk-management.social-risk.design.assessment", "version": 1 },
        "required": true
      }
    ]
  },
  "progress": 64,
  "additional_requirements": [
    { "code": "real_estate_asset_aggregation", "label": "Asset-level data adds up", "met": true },
    { "code": "partner_account_connection", "label": "Partner account is connected", "met": true }
  ],
  "valid": false
}
```

- The `accessible_data_points` lists use the same data points as the [accessible data points](#data-point-values-v2-beta) of the response, visible ones only. `incomplete` have no value yet, or have a value that is not valid. `complete` have a valid value.
- Each item says whether it is `required` before submitting.
- `errors` is empty for a blank data point and lists what is wrong when a value is present but not valid. A missing value is not an error.
- `valid` says whether the response as a whole passes validation.
- `progress` is the percentage complete (0–100).
- `additional_requirements` lists checks that only some assessments have and that must be met before submitting, each with a stable `code`, a `label` and whether it is `met`. For a real estate response, `real_estate_asset_aggregation` says whether the entity's asset-level data adds up correctly, and `partner_account_connection` says whether a partner account is connected, which is needed to submit.
