# API Authorization

The GRESB API requires an access token to make requests to the several endpoints. These access tokens are created through your data partner account in the GRESB Portal and are unique to your application. The process for creating access token is outlined below.

## Manage data partner account

Before you will be able to create access tokens, a GRESB data partner account has to be assigned to your GRESB Portal user account. In order to verify if this is the case you will have to login to https://portal.gresb.com/ and confirm that you have the 'Data Partners' tab on the navigation menu.

<img src="images/authorization_flow/data-partner-go-to-account.png" alt="access data partner account">

Your data partner account is where you manage your tokens and users. Any user associated with this account can access the page.

<img src="images/authorization_flow/data-partner-account-page.png" alt="data partner page">

When you generate a new token you can give it a name and expiration date. An access token can at most be valid for 1 year.

<img src="images/authorization_flow/data-partner-generate-new-token.png" alt="generate new token">

Once generated be sure to copy your access token.

<img src="images/authorization_flow/data-partner-copy-token.png" alt="copy token">

After generating a number of tokens you'll see an overview in your data partner account. You can delete tokens at any moment in time. After the expiration date they automatically get deactivated.

<img src="images/authorization_flow/data-partner-token-overview.png" alt="see tokens">

## Provide access to data partner

Once you have your data partner account set up your clients need to provide you with access. This is done through their user accounts. When they login they will see an overview of their GRESB reporting entities. For each entity they will need to provide your data partner account with access. This is done one at a time.

<img src="images/authorization_flow/participant-entities-page.png" alt="participant entities">

Once they clicked on one of their reporting entities the will need to go to the 'Data Partner Access Rights' tab.

<img src="images/authorization_flow/participant-responses-page.png" alt="participant responses">

In this page they can grant access to a data partner by selecting the data partner from the list. They can also revoke access at any given time.

<img src="images/authorization_flow/participant-grant-data-partner-access.png" alt="grant access">

<img src="images/authorization_flow/participant-select-data-partner.png" alt="select data partner">

<img src="images/authorization_flow/participant-granted-data-partner-access.png" alt="granted access">

## OAuth flow

<aside class="warning">
The OAuth flow is <strong>deprecated</strong>. OAuth tokens stop working after <strong>31 December 2026</strong>. Use an access token instead, as described in <a href="#api-authorization-manage-data-partner-account">Manage data partner account</a>.
</aside>

The OAuth flow let a data partner ask a user of the GRESB Portal to sign in and approve access for the partner's application. The partner registered an OAuth application in their data partner account, sent the user to an approval screen, and received an access token for the entities that belonged both to that user and to the data partner. That token expired after 2 hours, after which the user had to approve the application again.

To access the API, create an access token in your data partner account, as described in [Manage data partner account](#api-authorization-manage-data-partner-account), and ask your clients to give your data partner account access to their entities, as described in [Provide access to data partner](#api-authorization-provide-access-to-data-partner).

## View-only UI

After you have been given access to a reporting entity you will have view-only access to the data forms in the UI. This allows you to see the data uploaded through the API endpoints, as the client would see it. This is especially helpful for the Real Estate assessment, since our current portfolio endpoint does not respond with validation. As such when you access your user account you will see an overview of reporting entities.

<aside class="notice">
  <strong>NOTE:</strong> Reporting entities you have created yourself will allow view & edit UI access.
  Next to the ones where you have view-only UI access. This will mostly occur during testing where you create
  reporting entities yourself.
</aside>

<img src="images/authorization_flow/data-partner-entities-page.png" alt="data partner entities">

When you click on one of the reporting entities you will be able to access the 'Asset Portal' and 'Response'. The asset portal is for viewing the asset data, whereas the response of the GRESB Assessment is for viewing the portfolio data.

<img src="images/authorization_flow/data-partner-response-asset-view.png" alt="view-only data forms">
