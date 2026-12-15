# HostWarmPool

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**CountPerRegion** | **int32** | count_per_region is the number of warm SQL pods each region of the host keeps, set through warm_sql_pods; the same count applies to every region. It is 0 when none is set, in which case each region keeps a default based on its node count; region_targets shows each region&#39;s resulting value. | 
**RegionTargets** | **map[string]int32** | region_targets is read-only. It maps each region code to the number of warm SQL pods that region currently targets: count_per_region when it is set, otherwise the region&#39;s default. Cockroach Labs can override the warm pool size of a specific host; while it does, region_targets shows the override and count_per_region takes effect again once the override is removed. It is 0 while a region has no pool for new virtual clusters. | 

## Methods

### NewHostWarmPool

`func NewHostWarmPool(countPerRegion int32, regionTargets map[string]int32, ) *HostWarmPool`

NewHostWarmPool instantiates a new HostWarmPool object.
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed.

### NewHostWarmPoolWithDefaults

`func NewHostWarmPoolWithDefaults() *HostWarmPool`

NewHostWarmPoolWithDefaults instantiates a new HostWarmPool object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetCountPerRegion

`func (o *HostWarmPool) GetCountPerRegion() int32`

GetCountPerRegion returns the CountPerRegion field if non-nil, zero value otherwise.

### SetCountPerRegion

`func (o *HostWarmPool) SetCountPerRegion(v int32)`

SetCountPerRegion sets CountPerRegion field to given value.

### GetRegionTargets

`func (o *HostWarmPool) GetRegionTargets() map[string]int32`

GetRegionTargets returns the RegionTargets field if non-nil, zero value otherwise.

### SetRegionTargets

`func (o *HostWarmPool) SetRegionTargets(v map[string]int32)`

SetRegionTargets sets RegionTargets field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


