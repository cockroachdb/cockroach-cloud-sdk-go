# ServiceAccountIPAllowlistEntry

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**CidrIp** | **string** | cidr_ip is the IP address component of the CIDR block (IPv4 or IPv6). | 
**CidrMask** | **int32** | cidr_mask is the prefix length of the CIDR block (0-32 for IPv4, 0-128 for IPv6). | 
**CreatedAt** | Pointer to **time.Time** | created_at is the time at which this entry was added to the allowlist. Output only; set by the server. | [optional] 
**Name** | Pointer to **string** | name is an optional human-readable label for this entry. | [optional] 
**UpdatedAt** | Pointer to **time.Time** | updated_at is the time at which this entry was last modified. Output only; set by the server. | [optional] 

## Methods

### NewServiceAccountIPAllowlistEntry

`func NewServiceAccountIPAllowlistEntry(cidrIp string, cidrMask int32, ) *ServiceAccountIPAllowlistEntry`

NewServiceAccountIPAllowlistEntry instantiates a new ServiceAccountIPAllowlistEntry object.
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed.

### NewServiceAccountIPAllowlistEntryWithDefaults

`func NewServiceAccountIPAllowlistEntryWithDefaults() *ServiceAccountIPAllowlistEntry`

NewServiceAccountIPAllowlistEntryWithDefaults instantiates a new ServiceAccountIPAllowlistEntry object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetCidrIp

`func (o *ServiceAccountIPAllowlistEntry) GetCidrIp() string`

GetCidrIp returns the CidrIp field if non-nil, zero value otherwise.

### SetCidrIp

`func (o *ServiceAccountIPAllowlistEntry) SetCidrIp(v string)`

SetCidrIp sets CidrIp field to given value.

### GetCidrMask

`func (o *ServiceAccountIPAllowlistEntry) GetCidrMask() int32`

GetCidrMask returns the CidrMask field if non-nil, zero value otherwise.

### SetCidrMask

`func (o *ServiceAccountIPAllowlistEntry) SetCidrMask(v int32)`

SetCidrMask sets CidrMask field to given value.

### GetCreatedAt

`func (o *ServiceAccountIPAllowlistEntry) GetCreatedAt() time.Time`

GetCreatedAt returns the CreatedAt field if non-nil, zero value otherwise.

### SetCreatedAt

`func (o *ServiceAccountIPAllowlistEntry) SetCreatedAt(v time.Time)`

SetCreatedAt sets CreatedAt field to given value.

### GetName

`func (o *ServiceAccountIPAllowlistEntry) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### SetName

`func (o *ServiceAccountIPAllowlistEntry) SetName(v string)`

SetName sets Name field to given value.

### GetUpdatedAt

`func (o *ServiceAccountIPAllowlistEntry) GetUpdatedAt() time.Time`

GetUpdatedAt returns the UpdatedAt field if non-nil, zero value otherwise.

### SetUpdatedAt

`func (o *ServiceAccountIPAllowlistEntry) SetUpdatedAt(v time.Time)`

SetUpdatedAt sets UpdatedAt field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


