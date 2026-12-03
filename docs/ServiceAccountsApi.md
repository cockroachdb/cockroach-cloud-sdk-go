# ServiceAccounts

All URIs are relative to *https://cockroachlabs.cloud*

Method | HTTP request | Description
------------- | ------------- | -------------
[**AddServiceAccountIPAllowlistEntry**](ServiceAccountsApi.md#AddServiceAccountIPAllowlistEntry) | **Post** /api/v1/service-accounts/{service_account_id}/ip-allowlist | Add a new CIDR address to the service account IP allowlist.
[**CreateServiceAccount**](ServiceAccountsApi.md#CreateServiceAccount) | **Post** /api/v1/service-accounts | Create a service account
[**CreateServiceAccountCredential**](ServiceAccountsApi.md#CreateServiceAccountCredential) | **Post** /api/v1/service-accounts/{service_account_id}/credentials | Create an OAuth credential for a service account
[**DeleteServiceAccount**](ServiceAccountsApi.md#DeleteServiceAccount) | **Delete** /api/v1/service-accounts/{id} | Delete a service account
[**DeleteServiceAccountCredential**](ServiceAccountsApi.md#DeleteServiceAccountCredential) | **Delete** /api/v1/service-accounts/{service_account_id}/credentials/{credential_id} | Delete a service account&#39;s OAuth credential
[**DeleteServiceAccountIPAllowlistEntry**](ServiceAccountsApi.md#DeleteServiceAccountIPAllowlistEntry) | **Delete** /api/v1/service-accounts/{service_account_id}/ip-allowlist/{cidr_ip}/{cidr_mask} | Delete a service account IP allowlist entry.
[**GetServiceAccount**](ServiceAccountsApi.md#GetServiceAccount) | **Get** /api/v1/service-accounts/{id} | Get a service account by ID
[**ListServiceAccountCredentials**](ServiceAccountsApi.md#ListServiceAccountCredentials) | **Get** /api/v1/service-accounts/{service_account_id}/credentials | List a service account&#39;s OAuth credentials
[**ListServiceAccountIPAllowlistEntries**](ServiceAccountsApi.md#ListServiceAccountIPAllowlistEntries) | **Get** /api/v1/service-accounts/{service_account_id}/ip-allowlist | List the IP allowlist entries for a service account.
[**ListServiceAccounts**](ServiceAccountsApi.md#ListServiceAccounts) | **Get** /api/v1/service-accounts | List service accounts for an organization
[**UpdateServiceAccount**](ServiceAccountsApi.md#UpdateServiceAccount) | **Patch** /api/v1/service-accounts/{id} | Update a service account
[**UpdateServiceAccountIPAllowlistEntry**](ServiceAccountsApi.md#UpdateServiceAccountIPAllowlistEntry) | **Patch** /api/v1/service-accounts/{service_account_id}/ip-allowlist/{cidr_ip}/{cidr_mask} | Update a service account IP allowlist entry.



## AddServiceAccountIPAllowlistEntry

> ServiceAccountIPAllowlistEntry AddServiceAccountIPAllowlistEntry(ctx, serviceAccountId).AddServiceAccountIPAllowlistEntryBody(addServiceAccountIPAllowlistEntryBody).Execute()

Add a new CIDR address to the service account IP allowlist.

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    openapiclient "./openapi"
)

func main() {
    serviceAccountId := "serviceAccountId_example" // string | service_account_id identifies the service account to add the entry to.
    addServiceAccountIPAllowlistEntryBody := *openapiclient.NewAddServiceAccountIPAllowlistEntryBody("CidrIp_example", int32(123)) // AddServiceAccountIPAllowlistEntryBody | 

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.AddServiceAccountIPAllowlistEntry(context.Background(), serviceAccountId).AddServiceAccountIPAllowlistEntryBody(addServiceAccountIPAllowlistEntryBody).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.AddServiceAccountIPAllowlistEntry``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `AddServiceAccountIPAllowlistEntry`: ServiceAccountIPAllowlistEntry
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.AddServiceAccountIPAllowlistEntry`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**serviceAccountId** | **string** | service_account_id identifies the service account to add the entry to. | 

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **addServiceAccountIPAllowlistEntryBody** | [**AddServiceAccountIPAllowlistEntryBody**](AddServiceAccountIPAllowlistEntryBody.md) |  | 

### Return type

[**ServiceAccountIPAllowlistEntry**](ServiceAccountIPAllowlistEntry.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## CreateServiceAccount

> ServiceAccount CreateServiceAccount(ctx).CreateServiceAccountRequest(createServiceAccountRequest).Execute()

Create a service account

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN
- CLUSTER_ADMIN


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    openapiclient "./openapi"
)

func main() {
    createServiceAccountRequest := *openapiclient.NewCreateServiceAccountRequest("Description_example", "Name_example", []openapiclient.BuiltInRole{*openapiclient.NewBuiltInRole(openapiclient.OrganizationUserRole.Type("BILLING_COORDINATOR"), *openapiclient.NewResource(openapiclient.ResourceType.Type("ORGANIZATION")))}) // CreateServiceAccountRequest | 

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.CreateServiceAccount(context.Background()).CreateServiceAccountRequest(createServiceAccountRequest).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.CreateServiceAccount``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `CreateServiceAccount`: ServiceAccount
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.CreateServiceAccount`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createServiceAccountRequest** | [**CreateServiceAccountRequest**](CreateServiceAccountRequest.md) |  | 

### Return type

[**ServiceAccount**](ServiceAccount.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## CreateServiceAccountCredential

> ServiceAccountCredential CreateServiceAccountCredential(ctx, serviceAccountId).CreateServiceAccountCredentialBody(createServiceAccountCredentialBody).Execute()

Create an OAuth credential for a service account

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    "time"
    openapiclient "./openapi"
)

func main() {
    serviceAccountId := "38400000-8cf0-11bd-b23e-10b96e4ef00d" // string | The ID of the service account to create the credential for.
    createServiceAccountCredentialBody := *openapiclient.NewCreateServiceAccountCredentialBody(openapiclient.ServiceAccountCredentialAlgorithm.Type("RS256"), time.Now(), "ci signer", "-----BEGIN PUBLIC KEY-----
MIIBIjANBgkq...
-----END PUBLIC KEY-----
") // CreateServiceAccountCredentialBody | 

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.CreateServiceAccountCredential(context.Background(), serviceAccountId).CreateServiceAccountCredentialBody(createServiceAccountCredentialBody).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.CreateServiceAccountCredential``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `CreateServiceAccountCredential`: ServiceAccountCredential
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.CreateServiceAccountCredential`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**serviceAccountId** | **string** | The ID of the service account to create the credential for. | 

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **createServiceAccountCredentialBody** | [**CreateServiceAccountCredentialBody**](CreateServiceAccountCredentialBody.md) |  | 

### Return type

[**ServiceAccountCredential**](ServiceAccountCredential.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## DeleteServiceAccount

> ServiceAccount DeleteServiceAccount(ctx, id).Execute()

Delete a service account

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    openapiclient "./openapi"
)

func main() {
    id := "id_example" // string | the ID of the service account.

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.DeleteServiceAccount(context.Background(), id).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.DeleteServiceAccount``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `DeleteServiceAccount`: ServiceAccount
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.DeleteServiceAccount`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | the ID of the service account. | 

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**ServiceAccount**](ServiceAccount.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## DeleteServiceAccountCredential

> ServiceAccountCredential DeleteServiceAccountCredential(ctx, serviceAccountId, credentialId).Execute()

Delete a service account's OAuth credential

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    openapiclient "./openapi"
)

func main() {
    serviceAccountId := "38400000-8cf0-11bd-b23e-10b96e4ef00d" // string | The ID of the service account the credential belongs to.
    credentialId := "38400000-8cf0-11bd-b23e-10b96e4ef00d" // string | The ID of the credential to delete.

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.DeleteServiceAccountCredential(context.Background(), serviceAccountId, credentialId).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.DeleteServiceAccountCredential``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `DeleteServiceAccountCredential`: ServiceAccountCredential
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.DeleteServiceAccountCredential`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**serviceAccountId** | **string** | The ID of the service account the credential belongs to. | 
**credentialId** | **string** | The ID of the credential to delete. | 

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------



### Return type

[**ServiceAccountCredential**](ServiceAccountCredential.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## DeleteServiceAccountIPAllowlistEntry

> ServiceAccountIPAllowlistEntry DeleteServiceAccountIPAllowlistEntry(ctx, serviceAccountId, cidrIp, cidrMask).Execute()

Delete a service account IP allowlist entry.

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    openapiclient "./openapi"
)

func main() {
    serviceAccountId := "serviceAccountId_example" // string | service_account_id identifies the service account that owns the entry.
    cidrIp := "cidrIp_example" // string | cidr_ip is the IP address component of the CIDR block to delete (IPv4 or IPv6).
    cidrMask := int32(56) // int32 | cidr_mask is the prefix length of the CIDR block to delete.

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.DeleteServiceAccountIPAllowlistEntry(context.Background(), serviceAccountId, cidrIp, cidrMask).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.DeleteServiceAccountIPAllowlistEntry``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `DeleteServiceAccountIPAllowlistEntry`: ServiceAccountIPAllowlistEntry
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.DeleteServiceAccountIPAllowlistEntry`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**serviceAccountId** | **string** | service_account_id identifies the service account that owns the entry. | 
**cidrIp** | **string** | cidr_ip is the IP address component of the CIDR block to delete (IPv4 or IPv6). | 
**cidrMask** | **int32** | cidr_mask is the prefix length of the CIDR block to delete. | 

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------




### Return type

[**ServiceAccountIPAllowlistEntry**](ServiceAccountIPAllowlistEntry.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## GetServiceAccount

> ServiceAccount GetServiceAccount(ctx, id).Execute()

Get a service account by ID

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN
- CLUSTER_ADMIN
- AUDITOR


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    openapiclient "./openapi"
)

func main() {
    id := "id_example" // string | The ID of the service account.

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.GetServiceAccount(context.Background(), id).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.GetServiceAccount``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `GetServiceAccount`: ServiceAccount
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.GetServiceAccount`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The ID of the service account. | 

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**ServiceAccount**](ServiceAccount.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## ListServiceAccountCredentials

> ListServiceAccountCredentialsResponse ListServiceAccountCredentials(ctx, serviceAccountId).PaginationPage(paginationPage).PaginationLimit(paginationLimit).PaginationAsOfTime(paginationAsOfTime).PaginationSortOrder(paginationSortOrder).StatusFilter(statusFilter).Execute()

List a service account's OAuth credentials

Sort order: created_at

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN
- CLUSTER_ADMIN
- AUDITOR


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    "time"
    openapiclient "./openapi"
)

func main() {
    serviceAccountId := "38400000-8cf0-11bd-b23e-10b96e4ef00d" // string | The ID of the service account whose credentials to list.
    paginationPage := "paginationPage_example" // string |  (optional)
    paginationLimit := int32(56) // int32 |  (optional)
    paginationAsOfTime := time.Now() // time.Time |  (optional)
    paginationSortOrder := "paginationSortOrder_example" // string |  - ASC: Sort in ascending order. This is the default unless otherwise specified.  - DESC: Sort in descending order. (optional)
    statusFilter := "statusFilter_example" // string | Optional filter by credential status. Defaults to returning all credentials, active and disabled.   - ACTIVE: Only active (not disabled) credentials.  - DISABLED: Only disabled credentials. (optional)

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.ListServiceAccountCredentials(context.Background(), serviceAccountId).PaginationPage(paginationPage).PaginationLimit(paginationLimit).PaginationAsOfTime(paginationAsOfTime).PaginationSortOrder(paginationSortOrder).StatusFilter(statusFilter).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.ListServiceAccountCredentials``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `ListServiceAccountCredentials`: ListServiceAccountCredentialsResponse
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.ListServiceAccountCredentials`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**serviceAccountId** | **string** | The ID of the service account whose credentials to list. | 

### Other Parameters

Optional parameters can be passed through a pointer to the ListServiceAccountCredentialsOptions struct.

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **paginationPage** | **string** |  | 
 **paginationLimit** | **int32** |  | 
 **paginationAsOfTime** | **time.Time** |  | 
 **paginationSortOrder** | **string** |  - ASC: Sort in ascending order. This is the default unless otherwise specified.  - DESC: Sort in descending order. | 
 **statusFilter** | **string** | Optional filter by credential status. Defaults to returning all credentials, active and disabled.   - ACTIVE: Only active (not disabled) credentials.  - DISABLED: Only disabled credentials. | 

### Return type

[**ListServiceAccountCredentialsResponse**](ListServiceAccountCredentialsResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## ListServiceAccountIPAllowlistEntries

> ListServiceAccountIPAllowlistEntriesResponse ListServiceAccountIPAllowlistEntries(ctx, serviceAccountId).PaginationPage(paginationPage).PaginationLimit(paginationLimit).PaginationAsOfTime(paginationAsOfTime).PaginationSortOrder(paginationSortOrder).Execute()

List the IP allowlist entries for a service account.

Sort order: CIDR address

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN
- CLUSTER_ADMIN
- AUDITOR


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    "time"
    openapiclient "./openapi"
)

func main() {
    serviceAccountId := "serviceAccountId_example" // string | service_account_id identifies the service account whose IP allowlist is being listed.
    paginationPage := "paginationPage_example" // string |  (optional)
    paginationLimit := int32(56) // int32 |  (optional)
    paginationAsOfTime := time.Now() // time.Time |  (optional)
    paginationSortOrder := "paginationSortOrder_example" // string |  - ASC: Sort in ascending order. This is the default unless otherwise specified.  - DESC: Sort in descending order. (optional)

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.ListServiceAccountIPAllowlistEntries(context.Background(), serviceAccountId).PaginationPage(paginationPage).PaginationLimit(paginationLimit).PaginationAsOfTime(paginationAsOfTime).PaginationSortOrder(paginationSortOrder).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.ListServiceAccountIPAllowlistEntries``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `ListServiceAccountIPAllowlistEntries`: ListServiceAccountIPAllowlistEntriesResponse
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.ListServiceAccountIPAllowlistEntries`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**serviceAccountId** | **string** | service_account_id identifies the service account whose IP allowlist is being listed. | 

### Other Parameters

Optional parameters can be passed through a pointer to the ListServiceAccountIPAllowlistEntriesOptions struct.

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **paginationPage** | **string** |  | 
 **paginationLimit** | **int32** |  | 
 **paginationAsOfTime** | **time.Time** |  | 
 **paginationSortOrder** | **string** |  - ASC: Sort in ascending order. This is the default unless otherwise specified.  - DESC: Sort in descending order. | 

### Return type

[**ListServiceAccountIPAllowlistEntriesResponse**](ListServiceAccountIPAllowlistEntriesResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## ListServiceAccounts

> ListServiceAccountsResponse ListServiceAccounts(ctx).PaginationPage(paginationPage).PaginationLimit(paginationLimit).PaginationAsOfTime(paginationAsOfTime).PaginationSortOrder(paginationSortOrder).ServiceAccountName(serviceAccountName).Roles(roles).Execute()

List service accounts for an organization

Sort order: Service account name

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN
- CLUSTER_ADMIN
- AUDITOR


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    "time"
    openapiclient "./openapi"
)

func main() {
    paginationPage := "paginationPage_example" // string |  (optional)
    paginationLimit := int32(56) // int32 |  (optional)
    paginationAsOfTime := time.Now() // time.Time |  (optional)
    paginationSortOrder := "paginationSortOrder_example" // string |  - ASC: Sort in ascending order. This is the default unless otherwise specified.  - DESC: Sort in descending order. (optional)
    serviceAccountName := "serviceAccountName_example" // string | Optional case-insensitive filter for service account name. (optional)
    roles := []string{"Roles_example"} // []string | If specified, only service accounts holding at least one of these roles (either directly or via a group) are returned.   - FOLDER_ADMIN: Preview: A folder admin role.  - FOLDER_MOVER: Preview: A folder mover role.  - AUDITOR: Limited Access: An auditor role with org-wide, read-only visibility into configuration, identity, authorization, audit logs, and cluster metadata.  - CLUSTER_DATA_ACCESSOR: Limited Access: A cluster data accessor role with SQL and data access to clusters (databases, SQL shell, DB Console) without cluster-management privileges. (optional)

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.ListServiceAccounts(context.Background()).PaginationPage(paginationPage).PaginationLimit(paginationLimit).PaginationAsOfTime(paginationAsOfTime).PaginationSortOrder(paginationSortOrder).ServiceAccountName(serviceAccountName).Roles(roles).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.ListServiceAccounts``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `ListServiceAccounts`: ListServiceAccountsResponse
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.ListServiceAccounts`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.

### Other Parameters

Optional parameters can be passed through a pointer to the ListServiceAccountsOptions struct.

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **paginationPage** | **string** |  | 
 **paginationLimit** | **int32** |  | 
 **paginationAsOfTime** | **time.Time** |  | 
 **paginationSortOrder** | **string** |  - ASC: Sort in ascending order. This is the default unless otherwise specified.  - DESC: Sort in descending order. | 
 **serviceAccountName** | **string** | Optional case-insensitive filter for service account name. | 
 **roles** | **[]string** | If specified, only service accounts holding at least one of these roles (either directly or via a group) are returned.   - FOLDER_ADMIN: Preview: A folder admin role.  - FOLDER_MOVER: Preview: A folder mover role.  - AUDITOR: Limited Access: An auditor role with org-wide, read-only visibility into configuration, identity, authorization, audit logs, and cluster metadata.  - CLUSTER_DATA_ACCESSOR: Limited Access: A cluster data accessor role with SQL and data access to clusters (databases, SQL shell, DB Console) without cluster-management privileges. | 

### Return type

[**ListServiceAccountsResponse**](ListServiceAccountsResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## UpdateServiceAccount

> ServiceAccount UpdateServiceAccount(ctx, id).UpdateServiceAccountSpecification(updateServiceAccountSpecification).Execute()

Update a service account

To manage roles associated with a service account after creation, pass the service_account_id instead of a user_id to any [Role Management endpoint](#tag--Role-Management).

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    openapiclient "./openapi"
)

func main() {
    id := "id_example" // string | The ID of the service account.
    updateServiceAccountSpecification := *openapiclient.NewUpdateServiceAccountSpecification() // UpdateServiceAccountSpecification | The service account fields to update. Omitted fields are left unchanged.

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.UpdateServiceAccount(context.Background(), id).UpdateServiceAccountSpecification(updateServiceAccountSpecification).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.UpdateServiceAccount``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `UpdateServiceAccount`: ServiceAccount
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.UpdateServiceAccount`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The ID of the service account. | 

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **updateServiceAccountSpecification** | [**UpdateServiceAccountSpecification**](UpdateServiceAccountSpecification.md) | The service account fields to update. Omitted fields are left unchanged. | 

### Return type

[**ServiceAccount**](ServiceAccount.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## UpdateServiceAccountIPAllowlistEntry

> ServiceAccountIPAllowlistEntry UpdateServiceAccountIPAllowlistEntry(ctx, serviceAccountId, cidrIp, cidrMask).UpdateServiceAccountIPAllowlistEntryBody(updateServiceAccountIPAllowlistEntryBody).Execute()

Update a service account IP allowlist entry.

Can be used by the following roles assigned at the organization scope:
- ORG_ADMIN


### Example

```go
package main

import (
    "context"
    "fmt"
    "os"
    openapiclient "./openapi"
)

func main() {
    serviceAccountId := "serviceAccountId_example" // string | service_account_id identifies the service account that owns the entry.
    cidrIp := "cidrIp_example" // string | cidr_ip is the IP address component of the CIDR block to update (IPv4 or IPv6).
    cidrMask := int32(56) // int32 | cidr_mask is the prefix length of the CIDR block to update.
    updateServiceAccountIPAllowlistEntryBody := *openapiclient.NewUpdateServiceAccountIPAllowlistEntryBody() // UpdateServiceAccountIPAllowlistEntryBody | 

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ServiceAccountsApi.UpdateServiceAccountIPAllowlistEntry(context.Background(), serviceAccountId, cidrIp, cidrMask).UpdateServiceAccountIPAllowlistEntryBody(updateServiceAccountIPAllowlistEntryBody).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ServiceAccountsApi.UpdateServiceAccountIPAllowlistEntry``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `UpdateServiceAccountIPAllowlistEntry`: ServiceAccountIPAllowlistEntry
    fmt.Fprintf(os.Stdout, "Response from `ServiceAccountsApi.UpdateServiceAccountIPAllowlistEntry`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**serviceAccountId** | **string** | service_account_id identifies the service account that owns the entry. | 
**cidrIp** | **string** | cidr_ip is the IP address component of the CIDR block to update (IPv4 or IPv6). | 
**cidrMask** | **int32** | cidr_mask is the prefix length of the CIDR block to update. | 

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------



 **updateServiceAccountIPAllowlistEntryBody** | [**UpdateServiceAccountIPAllowlistEntryBody**](UpdateServiceAccountIPAllowlistEntryBody.md) |  | 

### Return type

[**ServiceAccountIPAllowlistEntry**](ServiceAccountIPAllowlistEntry.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)

