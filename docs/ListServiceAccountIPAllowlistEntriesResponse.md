# ListServiceAccountIPAllowlistEntriesResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Entries** | [**[]ServiceAccountIPAllowlistEntry**](ServiceAccountIPAllowlistEntry.md) | entries is the page of IP allowlist entries for the service account. | 
**Pagination** | Pointer to [**KeysetPaginationResponse**](KeysetPaginationResponse.md) |  | [optional] 

## Methods

### NewListServiceAccountIPAllowlistEntriesResponse

`func NewListServiceAccountIPAllowlistEntriesResponse() *ListServiceAccountIPAllowlistEntriesResponse`

NewListServiceAccountIPAllowlistEntriesResponse instantiates a new ListServiceAccountIPAllowlistEntriesResponse object.
This constructor will only assign default values to properties that have it
defined. The API never accepts ListServiceAccountIPAllowlistEntriesResponse as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### NewListServiceAccountIPAllowlistEntriesResponseWithDefaults

`func NewListServiceAccountIPAllowlistEntriesResponseWithDefaults() *ListServiceAccountIPAllowlistEntriesResponse`

NewListServiceAccountIPAllowlistEntriesResponseWithDefaults instantiates a new ListServiceAccountIPAllowlistEntriesResponse object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetEntries

`func (o *ListServiceAccountIPAllowlistEntriesResponse) GetEntries() []ServiceAccountIPAllowlistEntry`

GetEntries returns the Entries field if non-nil, zero value otherwise.

### SetEntries

`func (o *ListServiceAccountIPAllowlistEntriesResponse) SetEntries(v []ServiceAccountIPAllowlistEntry)`

SetEntries sets Entries field to given value.

### GetPagination

`func (o *ListServiceAccountIPAllowlistEntriesResponse) GetPagination() KeysetPaginationResponse`

GetPagination returns the Pagination field if non-nil, zero value otherwise.

### SetPagination

`func (o *ListServiceAccountIPAllowlistEntriesResponse) SetPagination(v KeysetPaginationResponse)`

SetPagination sets Pagination field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


