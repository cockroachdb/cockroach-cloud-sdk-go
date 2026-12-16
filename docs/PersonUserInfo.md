# PersonUserInfo

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Email** | Pointer to **string** | email is an email address. | [optional] 
**Id** | **string** | id is the user id. | 

## Methods

### NewPersonUserInfo

`func NewPersonUserInfo() *PersonUserInfo`

NewPersonUserInfo instantiates a new PersonUserInfo object.
This constructor will only assign default values to properties that have it
defined. The API never accepts PersonUserInfo as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### NewPersonUserInfoWithDefaults

`func NewPersonUserInfoWithDefaults() *PersonUserInfo`

NewPersonUserInfoWithDefaults instantiates a new PersonUserInfo object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetEmail

`func (o *PersonUserInfo) GetEmail() string`

GetEmail returns the Email field if non-nil, zero value otherwise.

### SetEmail

`func (o *PersonUserInfo) SetEmail(v string)`

SetEmail sets Email field to given value.

### GetId

`func (o *PersonUserInfo) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### SetId

`func (o *PersonUserInfo) SetId(v string)`

SetId sets Id field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


