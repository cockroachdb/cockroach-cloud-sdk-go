# AddServiceAccountIPAllowlistEntryBody

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**CidrIp** | **string** | cidr_ip is the IP address component of the CIDR block (IPv4 or IPv6). | 
**CidrMask** | **int32** | cidr_mask is the prefix length of the CIDR block (0-32 for IPv4, 0-128 for IPv6). | 
**Name** | Pointer to **string** | name is an optional human-readable label for this entry. | [optional] 

## Methods

### NewAddServiceAccountIPAllowlistEntryBody

`func NewAddServiceAccountIPAllowlistEntryBody(cidrIp string, cidrMask int32, ) *AddServiceAccountIPAllowlistEntryBody`

NewAddServiceAccountIPAllowlistEntryBody instantiates a new AddServiceAccountIPAllowlistEntryBody object.
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed.

### NewAddServiceAccountIPAllowlistEntryBodyWithDefaults

`func NewAddServiceAccountIPAllowlistEntryBodyWithDefaults() *AddServiceAccountIPAllowlistEntryBody`

NewAddServiceAccountIPAllowlistEntryBodyWithDefaults instantiates a new AddServiceAccountIPAllowlistEntryBody object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetCidrIp

`func (o *AddServiceAccountIPAllowlistEntryBody) GetCidrIp() string`

GetCidrIp returns the CidrIp field if non-nil, zero value otherwise.

### SetCidrIp

`func (o *AddServiceAccountIPAllowlistEntryBody) SetCidrIp(v string)`

SetCidrIp sets CidrIp field to given value.

### GetCidrMask

`func (o *AddServiceAccountIPAllowlistEntryBody) GetCidrMask() int32`

GetCidrMask returns the CidrMask field if non-nil, zero value otherwise.

### SetCidrMask

`func (o *AddServiceAccountIPAllowlistEntryBody) SetCidrMask(v int32)`

SetCidrMask sets CidrMask field to given value.

### GetName

`func (o *AddServiceAccountIPAllowlistEntryBody) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### SetName

`func (o *AddServiceAccountIPAllowlistEntryBody) SetName(v string)`

SetName sets Name field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


