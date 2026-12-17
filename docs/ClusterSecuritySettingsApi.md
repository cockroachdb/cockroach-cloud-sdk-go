# ClusterSecuritySettings

All URIs are relative to *https://cockroachlabs.cloud*

Method | HTTP request | Description
------------- | ------------- | -------------
[**GetClusterSecuritySettings**](ClusterSecuritySettingsApi.md#GetClusterSecuritySettings) | **Get** /api/v1/clusters/{cluster_id}/security-settings | Get the security settings of a cluster. These are the settings last requested: while a change is rolling out, the cluster&#39;s operation_status is SECURITY_SETTINGS_UPDATE_RUNNING and some nodes may still run with the previous settings.
[**UpdateClusterSecuritySettings**](ClusterSecuritySettingsApi.md#UpdateClusterSecuritySettings) | **Patch** /api/v1/clusters/{cluster_id}/security-settings | Update the security settings of a cluster. Only the fields included in the request body are changed. Setting a field to its current value changes nothing and does not restart the cluster. A change that rolling-restarts the cluster is reported as the cluster&#39;s operation_status SECURITY_SETTINGS_UPDATE_RUNNING until every node runs with it.



## GetClusterSecuritySettings

> ClusterSecuritySettings GetClusterSecuritySettings(ctx, clusterId).Execute()

Get the security settings of a cluster. These are the settings last requested: while a change is rolling out, the cluster's operation_status is SECURITY_SETTINGS_UPDATE_RUNNING and some nodes may still run with the previous settings.

Can be used by the following roles assigned at the organization, folder or cluster scope:
- CLUSTER_ADMIN
- CLUSTER_OPERATOR_WRITER
- CLUSTER_DEVELOPER
- AUDITOR
- CLUSTER_DATA_ACCESSOR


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
    clusterId := "clusterId_example" // string | cluster_id is the ID of the cluster whose security settings are returned.

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ClusterSecuritySettingsApi.GetClusterSecuritySettings(context.Background(), clusterId).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ClusterSecuritySettingsApi.GetClusterSecuritySettings``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `GetClusterSecuritySettings`: ClusterSecuritySettings
    fmt.Fprintf(os.Stdout, "Response from `ClusterSecuritySettingsApi.GetClusterSecuritySettings`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**clusterId** | **string** | cluster_id is the ID of the cluster whose security settings are returned. | 

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**ClusterSecuritySettings**](ClusterSecuritySettings.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)


## UpdateClusterSecuritySettings

> ClusterSecuritySettings UpdateClusterSecuritySettings(ctx, clusterId).ClusterSecuritySettingsUpdate(clusterSecuritySettingsUpdate).Execute()

Update the security settings of a cluster. Only the fields included in the request body are changed. Setting a field to its current value changes nothing and does not restart the cluster. A change that rolling-restarts the cluster is reported as the cluster's operation_status SECURITY_SETTINGS_UPDATE_RUNNING until every node runs with it.

Can be used by the following roles assigned at the organization, folder or cluster scope:
- CLUSTER_ADMIN
- CLUSTER_OPERATOR_WRITER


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
    clusterId := "clusterId_example" // string | cluster_id is the ID of the cluster whose security settings are updated.
    clusterSecuritySettingsUpdate := *openapiclient.NewClusterSecuritySettingsUpdate() // ClusterSecuritySettingsUpdate | security_settings holds the new values. Only the fields present in the request body are changed; omitted fields keep their current values. A request that sets no field, or sets tls_policy to UNSPECIFIED, is rejected with InvalidArgument.

    configuration := openapiclient.NewConfiguration()
    api_client := openapiclient.NewClient(configuration)
    resp, r, err := api_client.ClusterSecuritySettingsApi.UpdateClusterSecuritySettings(context.Background(), clusterId).ClusterSecuritySettingsUpdate(clusterSecuritySettingsUpdate).Execute()
    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `ClusterSecuritySettingsApi.UpdateClusterSecuritySettings``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
    }
    // response from `UpdateClusterSecuritySettings`: ClusterSecuritySettings
    fmt.Fprintf(os.Stdout, "Response from `ClusterSecuritySettingsApi.UpdateClusterSecuritySettings`: %v\n", resp)
}
```

### Path Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**clusterId** | **string** | cluster_id is the ID of the cluster whose security settings are updated. | 

### Other Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **clusterSecuritySettingsUpdate** | [**ClusterSecuritySettingsUpdate**](ClusterSecuritySettingsUpdate.md) | security_settings holds the new values. Only the fields present in the request body are changed; omitted fields keep their current values. A request that sets no field, or sets tls_policy to UNSPECIFIED, is rejected with InvalidArgument. | 

### Return type

[**ClusterSecuritySettings**](ClusterSecuritySettings.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to README]](../README.md)

