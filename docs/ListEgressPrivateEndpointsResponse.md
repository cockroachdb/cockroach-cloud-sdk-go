# ListEgressPrivateEndpointsResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**EgressPrivateEndpoints** | [**[]EgressPrivateEndpoint**](EgressPrivateEndpoint.md) | egress_private_endpoints are the egress private endpoints associated with the given cluster. | 
**Pagination** | Pointer to [**KeysetPaginationResponse**](KeysetPaginationResponse.md) |  | [optional] 

## Methods

### NewListEgressPrivateEndpointsResponse

`func NewListEgressPrivateEndpointsResponse() *ListEgressPrivateEndpointsResponse`

NewListEgressPrivateEndpointsResponse instantiates a new ListEgressPrivateEndpointsResponse object.
This constructor will only assign default values to properties that have it
defined. The API never accepts ListEgressPrivateEndpointsResponse as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### NewListEgressPrivateEndpointsResponseWithDefaults

`func NewListEgressPrivateEndpointsResponseWithDefaults() *ListEgressPrivateEndpointsResponse`

NewListEgressPrivateEndpointsResponseWithDefaults instantiates a new ListEgressPrivateEndpointsResponse object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetEgressPrivateEndpoints

`func (o *ListEgressPrivateEndpointsResponse) GetEgressPrivateEndpoints() []EgressPrivateEndpoint`

GetEgressPrivateEndpoints returns the EgressPrivateEndpoints field if non-nil, zero value otherwise.

### SetEgressPrivateEndpoints

`func (o *ListEgressPrivateEndpointsResponse) SetEgressPrivateEndpoints(v []EgressPrivateEndpoint)`

SetEgressPrivateEndpoints sets EgressPrivateEndpoints field to given value.

### GetPagination

`func (o *ListEgressPrivateEndpointsResponse) GetPagination() KeysetPaginationResponse`

GetPagination returns the Pagination field if non-nil, zero value otherwise.

### SetPagination

`func (o *ListEgressPrivateEndpointsResponse) SetPagination(v KeysetPaginationResponse)`

SetPagination sets Pagination field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


