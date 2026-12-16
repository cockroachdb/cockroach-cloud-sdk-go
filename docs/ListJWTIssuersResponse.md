# ListJWTIssuersResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**JwtIssuers** | Pointer to [**[]JWTIssuer**](JWTIssuer.md) |  | [optional] 
**Pagination** | Pointer to [**KeysetPaginationResponse**](KeysetPaginationResponse.md) |  | [optional] 

## Methods

### NewListJWTIssuersResponse

`func NewListJWTIssuersResponse() *ListJWTIssuersResponse`

NewListJWTIssuersResponse instantiates a new ListJWTIssuersResponse object.
This constructor will only assign default values to properties that have it
defined. The API never accepts ListJWTIssuersResponse as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### GetJwtIssuers

`func (o *ListJWTIssuersResponse) GetJwtIssuers() []JWTIssuer`

GetJwtIssuers returns the JwtIssuers field if non-nil, zero value otherwise.

### SetJwtIssuers

`func (o *ListJWTIssuersResponse) SetJwtIssuers(v []JWTIssuer)`

SetJwtIssuers sets JwtIssuers field to given value.

### GetPagination

`func (o *ListJWTIssuersResponse) GetPagination() KeysetPaginationResponse`

GetPagination returns the Pagination field if non-nil, zero value otherwise.

### SetPagination

`func (o *ListJWTIssuersResponse) SetPagination(v KeysetPaginationResponse)`

SetPagination sets Pagination field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


