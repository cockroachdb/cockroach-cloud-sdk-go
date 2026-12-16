# ScimSchemaAttribute

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**CanonicalValues** | Pointer to **[]string** |  | [optional] 
**CaseExact** | Pointer to **bool** |  | [optional] 
**Description** | Pointer to **string** |  | [optional] 
**MultiValued** | Pointer to **bool** |  | [optional] 
**Mutability** | Pointer to **string** |  | [optional] 
**Name** | Pointer to **string** |  | [optional] 
**ReferenceTypes** | Pointer to **[]string** |  | [optional] 
**Required** | Pointer to **bool** |  | [optional] 
**Returned** | Pointer to **string** |  | [optional] 
**SubAttributes** | Pointer to [**[]ScimSchemaAttribute**](ScimSchemaAttribute.md) |  | [optional] 
**Type** | Pointer to **string** |  | [optional] 
**Uniqueness** | Pointer to **string** |  | [optional] 

## Methods

### NewScimSchemaAttribute

`func NewScimSchemaAttribute() *ScimSchemaAttribute`

NewScimSchemaAttribute instantiates a new ScimSchemaAttribute object.
This constructor will only assign default values to properties that have it
defined. The API never accepts ScimSchemaAttribute as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### GetCanonicalValues

`func (o *ScimSchemaAttribute) GetCanonicalValues() []string`

GetCanonicalValues returns the CanonicalValues field if non-nil, zero value otherwise.

### SetCanonicalValues

`func (o *ScimSchemaAttribute) SetCanonicalValues(v []string)`

SetCanonicalValues sets CanonicalValues field to given value.

### GetCaseExact

`func (o *ScimSchemaAttribute) GetCaseExact() bool`

GetCaseExact returns the CaseExact field if non-nil, zero value otherwise.

### SetCaseExact

`func (o *ScimSchemaAttribute) SetCaseExact(v bool)`

SetCaseExact sets CaseExact field to given value.

### GetDescription

`func (o *ScimSchemaAttribute) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### SetDescription

`func (o *ScimSchemaAttribute) SetDescription(v string)`

SetDescription sets Description field to given value.

### GetMultiValued

`func (o *ScimSchemaAttribute) GetMultiValued() bool`

GetMultiValued returns the MultiValued field if non-nil, zero value otherwise.

### SetMultiValued

`func (o *ScimSchemaAttribute) SetMultiValued(v bool)`

SetMultiValued sets MultiValued field to given value.

### GetMutability

`func (o *ScimSchemaAttribute) GetMutability() string`

GetMutability returns the Mutability field if non-nil, zero value otherwise.

### SetMutability

`func (o *ScimSchemaAttribute) SetMutability(v string)`

SetMutability sets Mutability field to given value.

### GetName

`func (o *ScimSchemaAttribute) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### SetName

`func (o *ScimSchemaAttribute) SetName(v string)`

SetName sets Name field to given value.

### GetReferenceTypes

`func (o *ScimSchemaAttribute) GetReferenceTypes() []string`

GetReferenceTypes returns the ReferenceTypes field if non-nil, zero value otherwise.

### SetReferenceTypes

`func (o *ScimSchemaAttribute) SetReferenceTypes(v []string)`

SetReferenceTypes sets ReferenceTypes field to given value.

### GetRequired

`func (o *ScimSchemaAttribute) GetRequired() bool`

GetRequired returns the Required field if non-nil, zero value otherwise.

### SetRequired

`func (o *ScimSchemaAttribute) SetRequired(v bool)`

SetRequired sets Required field to given value.

### GetReturned

`func (o *ScimSchemaAttribute) GetReturned() string`

GetReturned returns the Returned field if non-nil, zero value otherwise.

### SetReturned

`func (o *ScimSchemaAttribute) SetReturned(v string)`

SetReturned sets Returned field to given value.

### GetSubAttributes

`func (o *ScimSchemaAttribute) GetSubAttributes() []ScimSchemaAttribute`

GetSubAttributes returns the SubAttributes field if non-nil, zero value otherwise.

### SetSubAttributes

`func (o *ScimSchemaAttribute) SetSubAttributes(v []ScimSchemaAttribute)`

SetSubAttributes sets SubAttributes field to given value.

### GetType

`func (o *ScimSchemaAttribute) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### SetType

`func (o *ScimSchemaAttribute) SetType(v string)`

SetType sets Type field to given value.

### GetUniqueness

`func (o *ScimSchemaAttribute) GetUniqueness() string`

GetUniqueness returns the Uniqueness field if non-nil, zero value otherwise.

### SetUniqueness

`func (o *ScimSchemaAttribute) SetUniqueness(v string)`

SetUniqueness sets Uniqueness field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


