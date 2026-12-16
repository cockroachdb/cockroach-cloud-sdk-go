# FolderResourceList

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Pagination** | Pointer to [**KeysetPaginationResponse**](KeysetPaginationResponse.md) |  | [optional] 
**Resources** | Pointer to [**[]FolderResource**](FolderResource.md) |  | [optional] 

## Methods

### NewFolderResourceList

`func NewFolderResourceList() *FolderResourceList`

NewFolderResourceList instantiates a new FolderResourceList object.
This constructor will only assign default values to properties that have it
defined. The API never accepts FolderResourceList as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### GetPagination

`func (o *FolderResourceList) GetPagination() KeysetPaginationResponse`

GetPagination returns the Pagination field if non-nil, zero value otherwise.

### SetPagination

`func (o *FolderResourceList) SetPagination(v KeysetPaginationResponse)`

SetPagination sets Pagination field to given value.

### GetResources

`func (o *FolderResourceList) GetResources() []FolderResource`

GetResources returns the Resources field if non-nil, zero value otherwise.

### SetResources

`func (o *FolderResourceList) SetResources(v []FolderResource)`

SetResources sets Resources field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


