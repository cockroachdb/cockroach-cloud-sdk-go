# ListRestoresResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Pagination** | Pointer to [**KeysetPaginationResponse**](KeysetPaginationResponse.md) |  | [optional] 
**Restores** | [**[]Restore**](Restore.md) |  | 

## Methods

### NewListRestoresResponse

`func NewListRestoresResponse() *ListRestoresResponse`

NewListRestoresResponse instantiates a new ListRestoresResponse object.
This constructor will only assign default values to properties that have it
defined. The API never accepts ListRestoresResponse as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### NewListRestoresResponseWithDefaults

`func NewListRestoresResponseWithDefaults() *ListRestoresResponse`

NewListRestoresResponseWithDefaults instantiates a new ListRestoresResponse object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetPagination

`func (o *ListRestoresResponse) GetPagination() KeysetPaginationResponse`

GetPagination returns the Pagination field if non-nil, zero value otherwise.

### SetPagination

`func (o *ListRestoresResponse) SetPagination(v KeysetPaginationResponse)`

SetPagination sets Pagination field to given value.

### GetRestores

`func (o *ListRestoresResponse) GetRestores() []Restore`

GetRestores returns the Restores field if non-nil, zero value otherwise.

### SetRestores

`func (o *ListRestoresResponse) SetRestores(v []Restore)`

SetRestores sets Restores field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


