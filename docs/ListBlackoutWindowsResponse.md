# ListBlackoutWindowsResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**BlackoutWindows** | Pointer to [**[]BlackoutWindow**](BlackoutWindow.md) |  | [optional] 
**Pagination** | Pointer to [**KeysetPaginationResponse**](KeysetPaginationResponse.md) |  | [optional] 

## Methods

### NewListBlackoutWindowsResponse

`func NewListBlackoutWindowsResponse() *ListBlackoutWindowsResponse`

NewListBlackoutWindowsResponse instantiates a new ListBlackoutWindowsResponse object.
This constructor will only assign default values to properties that have it
defined. The API never accepts ListBlackoutWindowsResponse as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### GetBlackoutWindows

`func (o *ListBlackoutWindowsResponse) GetBlackoutWindows() []BlackoutWindow`

GetBlackoutWindows returns the BlackoutWindows field if non-nil, zero value otherwise.

### SetBlackoutWindows

`func (o *ListBlackoutWindowsResponse) SetBlackoutWindows(v []BlackoutWindow)`

SetBlackoutWindows sets BlackoutWindows field to given value.

### GetPagination

`func (o *ListBlackoutWindowsResponse) GetPagination() KeysetPaginationResponse`

GetPagination returns the Pagination field if non-nil, zero value otherwise.

### SetPagination

`func (o *ListBlackoutWindowsResponse) SetPagination(v KeysetPaginationResponse)`

SetPagination sets Pagination field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


