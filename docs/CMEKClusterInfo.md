# CMEKClusterInfo

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**RegionInfos** | Pointer to [**[]CMEKRegionInfo**](CMEKRegionInfo.md) |  | [optional] 
**Status** | Pointer to [**CMEKStatus**](CMEKStatus.md) |  | [optional] 

## Methods

### NewCMEKClusterInfo

`func NewCMEKClusterInfo() *CMEKClusterInfo`

NewCMEKClusterInfo instantiates a new CMEKClusterInfo object.
This constructor will only assign default values to properties that have it
defined. The API never accepts CMEKClusterInfo as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### GetRegionInfos

`func (o *CMEKClusterInfo) GetRegionInfos() []CMEKRegionInfo`

GetRegionInfos returns the RegionInfos field if non-nil, zero value otherwise.

### SetRegionInfos

`func (o *CMEKClusterInfo) SetRegionInfos(v []CMEKRegionInfo)`

SetRegionInfos sets RegionInfos field to given value.

### GetStatus

`func (o *CMEKClusterInfo) GetStatus() CMEKStatus`

GetStatus returns the Status field if non-nil, zero value otherwise.

### SetStatus

`func (o *CMEKClusterInfo) SetStatus(v CMEKStatus)`

SetStatus sets Status field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


