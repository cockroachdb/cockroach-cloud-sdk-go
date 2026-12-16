# ListAllowlistEntriesResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Allowlist** | [**[]AllowlistEntry**](AllowlistEntry.md) |  | 
**Pagination** | Pointer to [**KeysetPaginationResponse**](KeysetPaginationResponse.md) |  | [optional] 
**Propagating** | **bool** |  | 

## Methods

### NewListAllowlistEntriesResponse

`func NewListAllowlistEntriesResponse() *ListAllowlistEntriesResponse`

NewListAllowlistEntriesResponse instantiates a new ListAllowlistEntriesResponse object.
This constructor will only assign default values to properties that have it
defined. The API never accepts ListAllowlistEntriesResponse as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### NewListAllowlistEntriesResponseWithDefaults

`func NewListAllowlistEntriesResponseWithDefaults() *ListAllowlistEntriesResponse`

NewListAllowlistEntriesResponseWithDefaults instantiates a new ListAllowlistEntriesResponse object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetAllowlist

`func (o *ListAllowlistEntriesResponse) GetAllowlist() []AllowlistEntry`

GetAllowlist returns the Allowlist field if non-nil, zero value otherwise.

### SetAllowlist

`func (o *ListAllowlistEntriesResponse) SetAllowlist(v []AllowlistEntry)`

SetAllowlist sets Allowlist field to given value.

### GetPagination

`func (o *ListAllowlistEntriesResponse) GetPagination() KeysetPaginationResponse`

GetPagination returns the Pagination field if non-nil, zero value otherwise.

### SetPagination

`func (o *ListAllowlistEntriesResponse) SetPagination(v KeysetPaginationResponse)`

SetPagination sets Pagination field to given value.

### GetPropagating

`func (o *ListAllowlistEntriesResponse) GetPropagating() bool`

GetPropagating returns the Propagating field if non-nil, zero value otherwise.

### SetPropagating

`func (o *ListAllowlistEntriesResponse) SetPropagating(v bool)`

SetPropagating sets Propagating field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


