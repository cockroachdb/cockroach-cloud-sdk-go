# CMEKRegionInfo

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**KeyInfos** | Pointer to [**[]CMEKKeyInfo**](CMEKKeyInfo.md) |  | [optional] 
**Region** | Pointer to **string** |  | [optional] 
**Status** | Pointer to [**CMEKStatus**](CMEKStatus.md) |  | [optional] 

## Methods

### NewCMEKRegionInfo

`func NewCMEKRegionInfo() *CMEKRegionInfo`

NewCMEKRegionInfo instantiates a new CMEKRegionInfo object.
This constructor will only assign default values to properties that have it
defined. The API never accepts CMEKRegionInfo as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### GetKeyInfos

`func (o *CMEKRegionInfo) GetKeyInfos() []CMEKKeyInfo`

GetKeyInfos returns the KeyInfos field if non-nil, zero value otherwise.

### SetKeyInfos

`func (o *CMEKRegionInfo) SetKeyInfos(v []CMEKKeyInfo)`

SetKeyInfos sets KeyInfos field to given value.

### GetRegion

`func (o *CMEKRegionInfo) GetRegion() string`

GetRegion returns the Region field if non-nil, zero value otherwise.

### SetRegion

`func (o *CMEKRegionInfo) SetRegion(v string)`

SetRegion sets Region field to given value.

### GetStatus

`func (o *CMEKRegionInfo) GetStatus() CMEKStatus`

GetStatus returns the Status field if non-nil, zero value otherwise.

### SetStatus

`func (o *CMEKRegionInfo) SetStatus(v CMEKStatus)`

SetStatus sets Status field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


