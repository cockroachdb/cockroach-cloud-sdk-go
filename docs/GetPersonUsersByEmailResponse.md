# GetPersonUsersByEmailResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**User** | [**PersonUserInfo**](PersonUserInfo.md) |  | 

## Methods

### NewGetPersonUsersByEmailResponse

`func NewGetPersonUsersByEmailResponse() *GetPersonUsersByEmailResponse`

NewGetPersonUsersByEmailResponse instantiates a new GetPersonUsersByEmailResponse object.
This constructor will only assign default values to properties that have it
defined. The API never accepts GetPersonUsersByEmailResponse as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### NewGetPersonUsersByEmailResponseWithDefaults

`func NewGetPersonUsersByEmailResponseWithDefaults() *GetPersonUsersByEmailResponse`

NewGetPersonUsersByEmailResponseWithDefaults instantiates a new GetPersonUsersByEmailResponse object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetUser

`func (o *GetPersonUsersByEmailResponse) GetUser() PersonUserInfo`

GetUser returns the User field if non-nil, zero value otherwise.

### SetUser

`func (o *GetPersonUsersByEmailResponse) SetUser(v PersonUserInfo)`

SetUser sets User field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


