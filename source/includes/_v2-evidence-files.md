# Evidence Files (v2 beta)

<aside class="notice">
Version 2 is in <strong>beta</strong>. Its contract can still change until it is stable. Lists are paged as described in <a href="#basic-operations-paging">Paging</a>.
</aside>

Files belong to the entity, not to a response.

> An evidence data point's value with one file attached:

```json
[
  {
    "type": "file",
    "file_uuid": "9c2e7b14-3d0a-4f61-8a5e-b7d1c4f09e23",
    "description": "Social risk policy, section 3",
    "shared_with_investors": false
  }
]
```

A file is attached to a data point by putting its UUID in that data point's value, using the endpoints in [Data Point Values (v2 beta)](#data-point-values-v2-beta). Which kinds of evidence a data point accepts, and whether each item needs a description, is in the `evidence_rules` of the [structure](#responses-v2-beta-get-entities-entity_uuid-responses-response_uuid-structure).

## POST /entities/{entity_uuid}/evidence-files

Uploads a file (multipart). Returns it with the malware scan pending.

This endpoint accepts no filters. It accepts an `Idempotency-Key` header, so that the request can be retried safely.

```shell
curl -X POST https://api.gresb.com/api/v2/entities/5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13/evidence-files \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H "Idempotency-Key: 8e3a51c0-energy-policy-upload" \
  -F "file=@energy-policy-2026.pdf;type=application/pdf"
```

> Response: `201 Created`, with the header `Location: /api/v2/entities/5b0e8c3a-…/evidence-files/9c2e7b14-3d0a-4f61-8a5e-b7d1c4f09e23`

```json
{
  "uuid": "9c2e7b14-3d0a-4f61-8a5e-b7d1c4f09e23",
  "file_name": "energy-policy-2026.pdf",
  "size_bytes": 482113,
  "scan_status": "pending",
  "translation_status": null,
  "original_language": null,
  "uploaded_at": "2026-11-27T09:28:12Z",
  "download_url": null,
  "download_url_expires_at": null
}
```

The file is sent as `multipart/form-data`, in a part named `file`.

## GET /entities/{entity_uuid}/evidence-files

Lists the entity's files with their scan and translation status, each with a pre-signed download link.

| Filter               | Type      | Accepted values                  | Default | Limit |
|----------------------|-----------|----------------------------------|---------|-------|
| `translation_status` | string    | `pending`, `completed`, `failed` |         |       |
| `updated_since`      | timestamp |                                  |         |       |
| `cursor`             | string    |                                  |         |       |
| `limit`              | integer   |                                  | 15      | 100   |

```shell
curl "https://api.gresb.com/api/v2/entities/5b0e8c3a-1f4d-4a92-8e17-2c6b9d0f4a13/evidence-files?limit=50" \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "data": [
    {
      "uuid": "9c2e7b14-3d0a-4f61-8a5e-b7d1c4f09e23",
      "file_name": "energy-policy-2026.pdf",
      "size_bytes": 482113,
      "scan_status": "clean",
      "translation_status": "completed",
      "original_language": "nl",
      "uploaded_at": "2026-11-27T09:28:12Z",
      "download_url": "https://<evidence-bucket>.s3.amazonaws.com/…?X-Amz-Expires=300&X-Amz-Signature=…",
      "download_url_expires_at": "2026-12-07T10:05:00Z"
    }
  ],
  "links": { "next": null },
  "meta": {}
}
```

Each file carries a pre-signed `download_url` for the original file, valid for 5 minutes (`download_url_expires_at`). It is `null` while the malware scan is pending and when malware was found.

## GET /entities/{entity_uuid}/evidence-files/{file_uuid}

Returns one file, with its scan and translation status and a pre-signed download link.

This endpoint accepts no filters.

```shell
curl https://api.gresb.com/api/v2/entities/{entity_uuid}/evidence-files/9c2e7b14-3d0a-4f61-8a5e-b7d1c4f09e23 \
  -H "Authorization: Bearer $ACCESS_TOKEN"
```

> Response: `200 OK`

```json
{
  "uuid": "9c2e7b14-3d0a-4f61-8a5e-b7d1c4f09e23",
  "file_name": "energy-policy-2026.pdf",
  "size_bytes": 482113,
  "scan_status": "clean",
  "translation_status": "completed",
  "original_language": "nl",
  "uploaded_at": "2026-11-27T09:28:12Z",
  "download_url": "https://<evidence-bucket>.s3.amazonaws.com/…?X-Amz-Expires=300&X-Amz-Signature=…",
  "download_url_expires_at": "2026-12-07T10:05:00Z"
}
```

> Unknown file, or one that belongs to another entity: `404 Not Found`

```json
{
  "code": "evidence_file_not_found",
  "message": "No evidence file with this UUID is available to you."
}
```

`download_url` is a pre-signed link to the original file, valid for 5 minutes. Call the endpoint again for a fresh one. Clients must not send their `Authorization` header to it. It is `null` while the malware scan is pending and when malware was found.

Translated files can't be downloaded through the API; `translation_status` and `original_language` are for information only.

Other outcomes:

| Status          | Code                      | When |
|-----------------|---------------------------|------|
| `404 Not Found` | `evidence_file_not_found` | The file is unknown, or belongs to another entity. |
