# GetAllRolesForUserResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**GroupRoles** | Pointer to [**[]BuiltInFromGroups**](BuiltInFromGroups.md) |  | [optional] 
**Roles** | Pointer to [**[]BuiltInRole**](BuiltInRole.md) |  | [optional] 

## Methods

### NewGetAllRolesForUserResponse

`func NewGetAllRolesForUserResponse() *GetAllRolesForUserResponse`

NewGetAllRolesForUserResponse instantiates a new GetAllRolesForUserResponse object.
This constructor will only assign default values to properties that have it
defined. The API never accepts GetAllRolesForUserResponse as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### GetGroupRoles

`func (o *GetAllRolesForUserResponse) GetGroupRoles() []BuiltInFromGroups`

GetGroupRoles returns the GroupRoles field if non-nil, zero value otherwise.

### SetGroupRoles

`func (o *GetAllRolesForUserResponse) SetGroupRoles(v []BuiltInFromGroups)`

SetGroupRoles sets GroupRoles field to given value.

### GetRoles

`func (o *GetAllRolesForUserResponse) GetRoles() []BuiltInRole`

GetRoles returns the Roles field if non-nil, zero value otherwise.

### SetRoles

`func (o *GetAllRolesForUserResponse) SetRoles(v []BuiltInRole)`

SetRoles sets Roles field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


