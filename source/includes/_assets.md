# Asset Data

Asset data can be posted via the `assets` endpoint. The data consists
of building characteristics and annual data. Building characteristics are
constant over time, whereas annual data changes annually. Some data is only
valid for the most current of the two reporting years, other data is valid for
both years.

**Building characteristics:**

  - gresb asset identifier
  - asset characteristics (e.g. name, size, construction year, ownership, and property type)
  - location specifics (e.g. city, address, latitude)
  - building certifications and energy ratings
  - embodied carbon of New Construction and Major Renovation projects

**Annual data:**

  - efficiency measures
  - reporting characteristics
  - energy consumption
  - ghg emissions
  - water consumption
  - waste disposal

You may submit data for any number of buildings (assets) for your user. The respondent may also provide data on other assets or for the same assets but in different sections. The data you access through the API is not specific to your application and include data on the respondent's other assets or sections. In other words, you can access assets from a common pool - as long as the assets are part of the same entity. It is the responsibility of the respondent to make sure that data submitted from multiple API partners does not conflict with each other. This API is designed to meet the needs of applications that upload data to GRESB in real-time or as a batch.

<aside class="notice">
In line with the data partner letter distributed earlier in December 2024, four 
new data points have been added to the asset dataset to assess the quality of 
renewable energy procurement for the 2024 reporting year. These fields are subject 
to validation starting from 2024. The validation logic applies only when an asset's `ncmr_status` is set to "Standing Investment" or, in cases of "New Construction" or "Major Renovation," when the period defined by `ncmr_from` and `ncmr_to` does not span the entire [calendar, fiscal] year. Refer to the example in the first GET method for clarity. Full definitions of these fields, along with their accepted string values, are available in the [Data Dictionary](#data-dictionary).
</aside>

<aside class="notice">
The asset characteristics include six embodied carbon fields. They are required
for assets whose `ncmr_status` in the most recent reporting year is
"New Construction Project" or "Major Renovation Project".
See [Embodied carbon](#asset-data-embodied-carbon) for the rules and examples.
</aside>

<aside class="notice">
From the 2027 reporting year, `is_part_of_net_zero_targets` is required in the
annual data of the most recent reporting year for assets whose `ncmr_status` is
"Standing Investment". A `null` value is stored as `null`, not as `false`.
See [Net Zero target](#asset-data-net-zero-target) for the rules and an example.
</aside>

## GET /entities/{entity_id}/assets
```shell
curl https://api.gresb.com/api/v1/entities/{entity_id}/assets \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```
Returns the assets of the entity specified in the URL, along with any annual data (if available).

### Pagination
This endpoint is paginated, information about the pagination can be found in three of the response headers:

| Header title | Explanation |
|--------------|-------------|
| `per-page`     | The number of results that are returned per page, the default is 25 |
| `total`        | The total number of results |
| `link`         | Navigation related to pagination, depending on where you are this contains one or more of `first`, `prev`, `next` & `last`. |

The parameters `page` and `per_page` can be used to navigate the results. Where `page` takes a page number and `per_page` the results per page with a maximum of `100`.

So for example `https://api.gresb.com/api/v1/entities/{entity_id}/assets?per_page=50&page=5` would return the 5th page with 50 assets per page.

> Response:

```json
[
    {
        "gresb_asset_id": {asset_id},
        "name": "API Created Asset",
        "country": "NL",
        "state_province": "North Holland",
        "city": "Amsterdam",
        "address": "Barbara Strozzilaan 374",
        "partners_id": 123456,
        "construction_year": 1800,
        "size": 5000,
        "ownership": 55,
        "property_type_code": "HTL",
        "embodied_carbon_measured": null,
        "embodied_carbon_measurement_scope": null,
        "embodied_carbon_measurement_stage": null,
        "embodied_carbon_absolute": null,
        "embodied_carbon_epd_share": null,
        "embodied_carbon_offsets": null,
        "certifications":    [
            {
            "id": {unique_id},
            "certification_id": 598,
            "name": "BCA Green Mark/Existing Buildings",
            "level": "Platinum",
            "size": 230,
            "year": 2017,
            "_validations": {"errors": {}}
            }
        ],
        "annual_data":    [
            {
                "year": {reporting_year - 1},
                "en_tot_wd": 4000,
                "en_tot_we": 900,
                "en_tot_wf": 100,
                "ghg_tot_s3_w": 5000,
                "ncmr_status": "Standing Investment",
                "en_ren_ofs_pbl": 900,
                "en_ren_ofs_claim": "BUN",
                "en_ren_ofs_proc_type": "SGF",
                "en_ren_ofs_vin_gen": "PEY",
                "tenant_ctrl": true,
                "was_pcov": 0,
                "wat_tot_w": 5000,
                "whole_building": true,
                "asset_vacancy":0,
                "_validations": {
                    "errors": {}}
            }
        ],
        "_outliers": [],
        "created_at": {date},
        "updated_at": {date},
    },
    {
        "gresb_asset_id": {asset_id_2},
        "name": "The White House",
        "country": "US",
        "state_province": "DC",
        "city": "Washington, DC",
        "address": "1900 Pennsylvania Avenue NW",
        "partners_id": 123456,
        "construction_year": 1792,
        "size": 5000,
        "ownership": null,
        "property_type_code": "HTL",
        "embodied_carbon_measured": null,
        "embodied_carbon_measurement_scope": null,
        "embodied_carbon_measurement_stage": null,
        "embodied_carbon_absolute": null,
        "embodied_carbon_epd_share": null,
        "embodied_carbon_offsets": null,
        "certifications": [
            {
                "id": {unique_id_2},
                "certification_id": 1140,
                "name": "2000-Watt/Site - Operational",
                "level": null,
                "size": 123,
                "year": 2017,
                "_validations": {
                    "errors": {}
                }
            }
        ],
        "size": 5000.0,
        "annual_data": [
            {
                "year": {reporting_year - 1},
                "asset_vacancy": 0,
                "en_tot_wd": 4000,
                "en_tot_we": 900,
                "en_tot_wf": 100,
                "ghg_tot_s3_w": 5000,
                "ncmr_status": "Standing Investment",
                "tenant_ctrl": true,
                "was_pcov": 0,
                "wat_tot_w": 5000,
                "whole_building": true
            },
            {
                "year": {reporting_year - 2},
                "asset_vacancy": 0,
                "en_tot_lc_te": 112.4,
                "en_tot_wd": 4000,
                "en_tot_we": 900,
                "en_tot_wf": 100,
                "ghg_tot_s3_w": 5000,
                "ncmr_status": "Standing Investment",
                "tenant_ctrl": true,
                "was_pcov": 0,
                "wat_tot_w": 5000,
                "whole_building": true
            }
        ],
        "_outliers": [],
        "created_at": {date},
        "updated_at": {date}
    }
]
```

## GET /entities/{entity_id}/assets/{asset_id}
```shell
curl https://api.gresb.com/api/v1/entities/{entity_id}/assets/{asset_id} \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```
Returns the asset specified in the URL, along with its annual data (if available).

> Response

```json
{
    "gresb_asset_id": {asset_id},
    "name": "API Created Asset",
    "country": "NL",
    "state_province": "North Holland",
    "city": "Amsterdam",
    "address": "Barbara Strozzilaan 374",
    "partners_id": 123456,
    "construction_year": 1800,
    "size": 5000,
    "ownership": 55,
    "property_type_code": "HTL",
    "embodied_carbon_measured": null,
    "embodied_carbon_measurement_scope": null,
    "embodied_carbon_measurement_stage": null,
    "embodied_carbon_absolute": null,
    "embodied_carbon_epd_share": null,
    "embodied_carbon_offsets": null,
    "certifications": [
        {
            "id": {unique_id},
            "certification_id": 598,
            "name": "BCA Green Mark/Existing Buildings",
            "level": "Platinum",
            "size": 230,
            "year": 2017
        }
        ],
    "annual_data": [
        {
            "year": {reporting_year - 1},
            "en_tot_wd": 4000,
            "en_tot_we": 900,
            "en_tot_wf": 100,
            "ghg_tot_s3_w": 5000,
            "ncmr_status": "Standing Investment",
            "tenant_ctrl": true,
            "was_pcov": 0,
            "wat_tot_w": 5000,
            "whole_building": true,
            "asset_vacancy":0
        },
        {
            "year": {reporting_year - 2},
            "en_tot_wd": 4000,
            "en_tot_we": 900,
            "en_tot_wf": 100,
            "ghg_tot_s3_w": 5000,
            "ncmr_status": "Standing Investment",
            "tenant_ctrl": true,
            "was_pcov": 0,
            "wat_tot_w": 5000,
            "whole_building": true,
            "asset_vacancy":0,
            "en_tot_lc_te": 112.4
        }
    ]
}
```


## POST /entities/{entity_id}/assets

Creates a new asset for the specified entity in the URL. Returns the created
asset, along with any validation errors and warnings.

Some validation errors will prevent the asset from being created. Check the `gresb_asset_id` to verify that an asset is created and has unique ID assigned.

`name`, `country`, `state_province`, `city`, and `ownership` are the 5 fields required to create an asset and are all posted year agnostically. The fields `size` and `property_type_code` also exist outside the `annual_data` object. They are considered for the most recent reporting year (meaning it won't affect historical data submissions if these are changed in a following year).

If no record for that year is available, a new one will be created. Old records will be updated but won't have any effect on past surveys and rankings.
**You can update data for up to 5 years prior to the Assessment year.**

For certifications we require the _certification_id_ and the _size_ (the size of your asset that received the certification). If a certification is divided in multiple _levels_, we also require the level.

<aside class="notice">
  Notice the <code>gresb_asset_id</code> in the response. This is a unique ID
  generated from the API, if the asset is complete (no validation errors).
  It's highly recommended to keep this ID in your database, as it's the only
  way to identify the new asset. You don't have to provide it in the request,
  in fact it is ignored, if you do.
</aside>

<aside class="warning">
Beware that if the asset we are trying to create or update raises any validation errors due to our request, then the request will not be processed. For it to be processed regardless of the validation errors that may arise, we need to use always_create or always_update methods in the /batches endpoint.
</aside>

For a complete list of fields, and their meaning, see the
[Data Dictionary](#asset-data-dictionary).

To bulk-create more than a few assets, please submit a
[Batch Operation](#asset-batch-operations).

```shell
curl -X POST https://api.gresb.com/api/v1/entities/{entity_id}/assets \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d @- <<JSON
```

> Request:

```json
{
    "name": "API Created Asset",
    "country": "NL",
    "state_province": "North Holland",
    "city": "Amsterdam",
    "address": "Barbara Strozzilaan 374",
    "partners_id": 123456,
    "construction_year": 1800,
    "size": 5000,
    "ownership": 55,
    "ownership_from": '1990-11-10',
    "ownership_to": '2030-01-30',
    "property_type_code": "HTL",
    "certifications": [
        {
            "id": {unique_id},
            "certification_id": 598,
            "name": "BCA Green Mark/Existing Buildings",
            "level": "Platinum",
            "size": 230,
            "year": 2017
        }
        ],
    "annual_data": [
        {
            "year": {reporting_year - 1},
            "en_tot_wd": 4000,
            "en_tot_we": 900,
            "en_tot_wf": 100,
            "ghg_tot_s3_w": 5000,
            "ncmr_status": "Standing Investment",
            "tenant_ctrl": true,
            "was_pcov": 0,
            "wat_tot_w": 5000,
            "whole_building": true,
            "asset_vacancy":0
        },
        {
            "year": {reporting_year - 2},
            "en_tot_wd": 4000,
            "en_tot_we": 900,
            "en_tot_wf": 100,
            "ghg_tot_s3_w": 5000,
            "ncmr_status": "Standing Investment",
            "tenant_ctrl": true,
            "was_pcov": 0,
            "wat_tot_w": 5000,
            "whole_building": true,
            "asset_vacancy":0,
            "en_tot_lc_te": 112.4
        }
    ]
}
```

> Response:

```json
{
    "gresb_asset_id": {asset_id},
    "name": "API Created Asset",
    "country": "NL",
    "state_province": "North Holland",
    "city": "Amsterdam",
    "address": "Barbara Strozzilaan 374",
    "partners_id": 123456,
    "construction_year": 1800,
    "size": 5000,
    "ownership": 55,
    "ownership_from": '1990-11-10',
    "ownership_to": '2030-01-30',
    "property_type_code": "HTL",
    "embodied_carbon_measured": null,
    "embodied_carbon_measurement_scope": null,
    "embodied_carbon_measurement_stage": null,
    "embodied_carbon_absolute": null,
    "embodied_carbon_epd_share": null,
    "embodied_carbon_offsets": null,
    "certifications": [
        {
            "id": {unique_id},
            "certification_id": 598,
            "name": "BCA Green Mark/Existing Buildings",
            "level": "Platinum",
            "size": 230,
            "year": 2017,
            "_validations": {
                "errors": {}
            }
        }
        ],
    "annual_data": [
        {
            "year": {reporting_year - 1},
            "en_tot_wd": 4000,
            "en_tot_we": 900,
            "en_tot_wf": 100,
            "ghg_tot_s3_w": 5000,
            "ncmr_status": "Standing Investment",
            "tenant_ctrl": true,
            "was_pcov": 0,
            "wat_tot_w": 5000,
            "whole_building": true,
            "asset_vacancy":0,
            "_validations": {
                "errors": {}
            }
        },
        {
            "year": {reporting_year - 2},
            "en_tot_wd": 4000,
            "en_tot_we": 900,
            "en_tot_wf": 100,
            "ghg_tot_s3_w": 5000,
            "ncmr_status": "Standing Investment",
            "tenant_ctrl": true,
            "was_pcov": 0,
            "wat_tot_w": 5000,
            "whole_building": true,
            "asset_vacancy":0,
            "en_tot_lc_te": 112.4,
            "_validations": {
                "errors": {}
            }
        }
        ],
    "_outliers": [],
    "created_at": {date},
    "updated_at": {date},
    "_validations": {
        "errors": {}
    }
}
```

## PATCH /entities/{entity_id}/assets/{asset_id}

Updates the asset specified in the URL. This endpoint allows partial updates,
meaning you only need to provide the changes you want to apply and they are
merged with the existing asset fields. To clear an existing value, you need to
explicitly set it to `null`. The changed asset is validated and is only saved
if there are no validation errors. In all cases, you get a response with all
the asset fields and any validation errors/warnings.

In the example shown on the right, we attempt to increase `size` from *5000* to *6000*; however, the requested update does not get recorded due to the new value having introduced validation errors. Make note of the HTTP status informing the user of the unprocessed content when there is such a case.

For a complete list of fields, and their meaning, see the
[Data Dictionary](#asset-data-dictionary).

To bulk-update more than a few assets, please submit a
[Batch Operation](#asset-batch-operations).

```shell
curl -X PATCH https://api.gresb.com/api/v1/entities/{entity_id}/assets/{asset_id} \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d @- <<JSON
```
> Request:

```json
{
    "gresb_asset_id": {asset_id},
    "size": 6000,

}
```
> Response:

```json
{
    "gresb_asset_id": {asset_id},
    "country": "NL",
    "state_province": "North Holland",
    "city": "Amsterdam",
    "address": "Barbara Strozzilaan 374",
    "partners_id": 123456,
    "construction_year": 1800,
    "size": 6000,
    "ownership": 60,
    "property_type_code": "HTL",
    "embodied_carbon_measured": null,
    "embodied_carbon_measurement_scope": null,
    "embodied_carbon_measurement_stage": null,
    "embodied_carbon_absolute": null,
    "embodied_carbon_epd_share": null,
    "embodied_carbon_offsets": null,
    "certifications": [
        {
            "id": {unique_id},
            "certification_id": 598,
            "name": "BCA Green Mark/Existing Buildings",
            "level": "Platinum",
            "size": 230,
            "year": 2017,
            "_validations": {
                "errors": {}
            }
        }
        ],
    "annual_data": [
        {
            "year": {reporting_year - 1},
            "en_tot_wd": 4000,
            "en_tot_we": 900,
            "en_tot_wf": 100,
            "ghg_tot_s3_w": 5000,
            "ncmr_status": "Standing Investment",
            "tenant_ctrl": true,
            "was_pcov": 0,
            "wat_tot_w": 5000,
            "whole_building": true,
            "asset_vacancy":50,
            "_validations": {
                "errors": {
                    "ghg_tot_s3_w": [
                        "Must be less than or equal to size",
                        "Must be equal to size if the whole building is tenant controlled"
                    ],
                    "en_tot_wf": [
                        "Must be less than or equal to size"
                    ],
                    "wat_tot_w": [
                        "must be equal to size"
                    ]
                }
            }
        },
        {
            "year": {reporting_year - 2},
            "en_tot_wd": 4000,
            "en_tot_we": 900,
            "en_tot_wf": 100,
            "ghg_tot_s3_w": 5000,
            "ncmr_status": "Standing Investment",
            "tenant_ctrl": true,
            "was_pcov": 0,
            "wat_tot_w": 5000,
            "whole_building": true,
            "asset_vacancy":50,
            "_validations": {
                "errors": {
                    "ghg_tot_s3_w": [
                        "Must be less than or equal to size",
                        "Must be equal to size if the whole building is tenant controlled"
                    ],
                    "en_tot_wf": [
                        "Must be less than or equal to size"
                    ],
                    "wat_tot_w": [
                        "must be equal to size"
                    ]
                }
            }
        }
        ],
    "_outliers": [],
    "created_at": {date},
    "updated_at": {date},
    "_validations": {
        "errors": {}
    }
}
```

## Embodied carbon

The six `embodied_carbon_*` fields are asset characteristics: they are posted
per asset, next to `size` and `property_type_code`, not inside `annual_data`.
They can be sent with every endpoint that creates or updates assets, including
the [Batch Operations](#asset-batch-operations).

They are required for an asset whose `ncmr_status` in the annual data of the
most recent reporting year is "New Construction Project" or
"Major Renovation Project". For other assets they are optional, stored as sent,
and not validated.

For a New Construction or Major Renovation asset:

  - `embodied_carbon_measured` must be `true` or `false`. `null` means the
    question is not answered: it is never treated as `false`, and the asset is
    invalid until it is answered. Report `false` when the measurement does not
    meet at least the Reduced scope.
  - When `embodied_carbon_measured` is `true`, the scope, stage, absolute value
    and EPD share are required. `embodied_carbon_offsets` is optional.
  - When `embodied_carbon_measured` is `false`, the other five fields are not
    required.
  - Unless `embodied_carbon_measured` is `false`, `embodied_carbon_absolute`
    must be greater than 0, `embodied_carbon_epd_share` must be between 0 and
    100, and `embodied_carbon_offsets` must be 0 or more.

`embodied_carbon_measurement_scope` and `embodied_carbon_measurement_stage` only
accept the codes listed in the [Data Dictionary](#asset-data-dictionary). Any
other value is rejected with HTTP status 400 before the asset is validated, and
nothing is saved.

To clear a value, set it to `null`. Changing the asset's `ncmr_status` never
clears the embodied carbon values.

```shell
curl -X PATCH https://api.gresb.com/api/v1/entities/{entity_id}/assets/{asset_id} \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d @- <<JSON
```

> Request, for a New Construction asset:

```json
{
    "embodied_carbon_measured": true,
    "embodied_carbon_measurement_scope": "full",
    "embodied_carbon_measurement_stage": "as_built_measurement",
    "embodied_carbon_absolute": 4250,
    "embodied_carbon_epd_share": 80,
    "embodied_carbon_offsets": 10
}
```

> Request with only `embodied_carbon_measured`. It is not saved, and the response
> has HTTP status 422 with these asset errors:

```json
{
    "embodied_carbon_measured": true
}
```

```json
{
    "_validations": {
        "errors": {
            "embodied_carbon_measurement_scope": ["must be Full or Reduced"],
            "embodied_carbon_measurement_stage": ["can't be blank"],
            "embodied_carbon_absolute": ["can't be blank"],
            "embodied_carbon_epd_share": ["can't be blank"]
        }
    }
}
```

> Request with a scope that isn't accepted. The response has HTTP status 400:

```json
{
    "embodied_carbon_measurement_scope": "other"
}
```

```json
{
    "error": "400 - Bad request: Invalid parameters",
    "messages": [
        "embodied_carbon_measurement_scope does not have a valid value"
    ]
}
```

## Net Zero target

`is_part_of_net_zero_targets` is part of the annual data. Send `true` if the
asset is in the scope of the fund's Net Zero target, or `false` if it is not or
the fund has no Net Zero target.

From the 2027 reporting year, it is required in the annual data of the most
recent reporting year when that year's `ncmr_status` is "Standing Investment".
It stays optional for New Construction and Major Renovation projects and for
earlier years.

`null` means the question is not answered: it is stored as `null` in every
reporting year and never treated as `false`. A Standing Investment without an
answer is invalid until it is answered, so `create` and `update` reject it,
while `always_create` and `always_update` in the
[Batch Operations](#asset-batch-operations) save it and return the error in its
`_validations`.

```shell
curl -X PATCH https://api.gresb.com/api/v1/entities/{entity_id}/assets/{asset_id} \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d @- <<JSON
```

> Request for a Standing Investment without an answer. It is not saved, and the
> response has HTTP status 422 with this error in its annual data:

```json
{
    "annual_data": [
        {
            "year": {reporting_year - 1},
            "ncmr_status": "Standing Investment",
            "is_part_of_net_zero_targets": null
        }
    ]
}
```

```json
{
    "annual_data": [
        {
            "year": {reporting_year - 1},
            "_validations": {
                "errors": {
                    "is_part_of_net_zero_targets": [
                        "is_part_of_net_zero_targets must be present if the asset is a Standing Investment in the current reporting year"
                    ]
                }
            }
        }
    ]
}
```

## DELETE /entities/{entity_id}/assets/{asset_id}
Deletes the asset specified in the URL. Returns the deleted asset if the
operation is successful.

```shell
curl -X DELETE https://api.gresb.com/api/v1/entities/{entity_id}/assets/{asset_id} \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response:

```json
{
    "gresb_asset_id": {asset_id},
    "country": "NL",
    "state_province": "North Holland",
    "city": "Amsterdam",
    "address": "Barbara Strozzilaan 374",
    "partners_id": 123456,
    "construction_year": 1800,
    "ownership": 60,
    "certifications": [],
    "size": 5000.0,
    "annual_data": [],
    "_outliers": [],
    "created_at": {date},
    "updated_at": {date}
}
```

## POST /entities/{entity_id}/asset_spreadsheet_export
Exports all the entity's assets to a XSLX spreadsheet and sends a POST request to the provided callback URL containing the file URL. It will be accessible for 15 minutes.

```shell
curl -X POST https://api.gresb.com/api/v1/entities/{entity_id}/asset_spreadsheet_export \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -d "callback_url=https://your.callback.url"
```

> Callback request:

```json
{
    "url": "https://gresb-prd-private.s3.amazonaws.com/production/asset-excels/..."
}
```

