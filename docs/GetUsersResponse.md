# GetUsersResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Resources** | Pointer to [**[]ScimUser**](ScimUser.md) |  | [optional] 
**ItemsPerPage** | Pointer to **int32** |  | [optional] 
**Schemas** | **[]string** |  | 
**StartIndex** | Pointer to **int32** |  | [optional] 
**TotalResults** | **int32** |  | 

## Methods

### NewGetUsersResponse

`func NewGetUsersResponse() *GetUsersResponse`

NewGetUsersResponse instantiates a new GetUsersResponse object.
This constructor will only assign default values to properties that have it
defined. The API never accepts GetUsersResponse as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### NewGetUsersResponseWithDefaults

`func NewGetUsersResponseWithDefaults() *GetUsersResponse`

NewGetUsersResponseWithDefaults instantiates a new GetUsersResponse object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetResources

`func (o *GetUsersResponse) GetResources() []ScimUser`

GetResources returns the Resources field if non-nil, zero value otherwise.

### SetResources

`func (o *GetUsersResponse) SetResources(v []ScimUser)`

SetResources sets Resources field to given value.

### GetItemsPerPage

`func (o *GetUsersResponse) GetItemsPerPage() int32`

GetItemsPerPage returns the ItemsPerPage field if non-nil, zero value otherwise.

### SetItemsPerPage

`func (o *GetUsersResponse) SetItemsPerPage(v int32)`

SetItemsPerPage sets ItemsPerPage field to given value.

### GetSchemas

`func (o *GetUsersResponse) GetSchemas() []string`

GetSchemas returns the Schemas field if non-nil, zero value otherwise.

### SetSchemas

`func (o *GetUsersResponse) SetSchemas(v []string)`

SetSchemas sets Schemas field to given value.

### GetStartIndex

`func (o *GetUsersResponse) GetStartIndex() int32`

GetStartIndex returns the StartIndex field if non-nil, zero value otherwise.

### SetStartIndex

`func (o *GetUsersResponse) SetStartIndex(v int32)`

SetStartIndex sets StartIndex field to given value.

### GetTotalResults

`func (o *GetUsersResponse) GetTotalResults() int32`

GetTotalResults returns the TotalResults field if non-nil, zero value otherwise.

### SetTotalResults

`func (o *GetUsersResponse) SetTotalResults(v int32)`

SetTotalResults sets TotalResults field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


