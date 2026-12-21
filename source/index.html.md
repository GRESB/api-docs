---
title: API Reference

toc_footers:
  - Have Questions?
  - <a href='https://gresb.com/contact'>Use the contact form</a>
  - <a href='https://github.com/GRESB/api-docs'>Or file an issue</a>
  - <a href='http://github.com/tripit/slate'>Documentation Powered by Slate</a>

# Labels shown next to menu entries, listed by heading id.
# Headings ending in "(v2 beta)" get the "v2 beta" label without being listed.
toc_labels:
  beta:
    - basic-operations-paging
  legacy:
    - reporting-entities
  deprecated: []

includes:

  - protocol.md
  - oauth2.md
  - reporting-entities.md
  - v2-entities.md
  - assets.md
  - batch-operations.md
  - outliers.md
  - validation-endpoint.md
  - data-dictionary.md.erb
  - certifications.md
  - energy-ratings.md
  - v2-reference-data.md
  - v2-responses.md
  - v2-data-point-values.md
  - v2-evidence-files.md
  - portfolio.md
  - evidence.md
  - versioning.md.erb

search: true
---

# Introduction

The GRESB API is used to submit data for the GRESB Real Estate assessment.
Applications can receive historical data when authorised by a given entity.
Data needs to be submitted for the asset and portfolio. Asset data is aggregated to the portfolio level (Real Estate assessment) where subsequently evidence is added to support the submitted data.
Asset data consists of utility data reflecting the performance of the portfolio. Provided per building, across energy, GHG, water, and waste, **for the last two years of data**.
Portfolio data consists of Management, Performance, Development, and Residential indicators which consist of checkboxes, radiobuttons, text fields, and evidence.
See the <a href='https://documents.gresb.com/index.html'>Real Estate Reference Guide</a> for more information.

Version 2 of the API, which reads and writes an assessment response per data point, is available in **beta**. Its sections are marked "(v2 beta)" and are listed under [Endpoints](#basic-operations-endpoints).

For testing the API, we suggest using one of the following tools:

- [Postman](https://www.getpostman.com/)
- [Insomnia REST Client](https://insomnia.rest/)
- [HTTPie](https://httpie.org/)

For the data mapping exercise on the portfolio level, you can make use of [Real Estate Assessment variables](https://gresb-prd-public.s3.us-east-1.amazonaws.com/2026/data_partners/2026_real_estate_variables.xlsx). This file presents most of the variables of a response along with their description, data type, and accepted values.
