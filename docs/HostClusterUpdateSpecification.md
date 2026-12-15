# HostClusterUpdateSpecification

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**CmekRegionSpecs** | Pointer to [**[]CMEKRegionSpecification**](CMEKRegionSpecification.md) | This field should contain the CMEK specs for newly added regions. If a CMEK spec is provided for an existing region, the request is invalid and will fail. | [optional] 
**Hardware** | Pointer to [**DedicatedHardwareUpdateSpecification**](DedicatedHardwareUpdateSpecification.md) |  | [optional] 
**RegionMachineSpecs** | Pointer to [**map[string]DedicatedMachineTypeSpecification**](DedicatedMachineTypeSpecification.md) | Limited Access: region_machine_specs updates machine types per region. Only regions named in this map are affected; unnamed regions retain their current machine type. Use this to add a new region with a distinct machine type or to resize an existing region independently of others. Mutually exclusive with hardware.machine_spec. | [optional] 
**RegionNodes** | Pointer to **map[string]int32** | Region keys should match the cloud provider&#39;s zone code. For example, for Oregon, set region_name to \&quot;us-west2\&quot; for GCP and \&quot;us-west-2\&quot; for AWS. Values represent the node count. | [optional] 
**WarmSqlPods** | Pointer to **int32** | Limited Access: warm_sql_pods sets how many warm SQL pods each region of the host keeps. A warm SQL pod is started ahead of need, so a virtual cluster that wakes up can use it instead of waiting for a new pod to start. Each warm SQL pod reserves about 1 GB of memory on the host&#39;s nodes in its region. The value is not checked against the host&#39;s capacity: pods that do not fit stay pending until nodes are added or the value is lowered.  Values from 3 to 500 are allowed. Omitting this field leaves the setting unchanged; passing 0 or null clears it back to the default, which is based on each region&#39;s node count. A request that sets warm_sql_pods cannot change anything else. | [optional] 

## Methods

### NewHostClusterUpdateSpecification

`func NewHostClusterUpdateSpecification() *HostClusterUpdateSpecification`

NewHostClusterUpdateSpecification instantiates a new HostClusterUpdateSpecification object.
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed.

### GetCmekRegionSpecs

`func (o *HostClusterUpdateSpecification) GetCmekRegionSpecs() []CMEKRegionSpecification`

GetCmekRegionSpecs returns the CmekRegionSpecs field if non-nil, zero value otherwise.

### SetCmekRegionSpecs

`func (o *HostClusterUpdateSpecification) SetCmekRegionSpecs(v []CMEKRegionSpecification)`

SetCmekRegionSpecs sets CmekRegionSpecs field to given value.

### GetHardware

`func (o *HostClusterUpdateSpecification) GetHardware() DedicatedHardwareUpdateSpecification`

GetHardware returns the Hardware field if non-nil, zero value otherwise.

### SetHardware

`func (o *HostClusterUpdateSpecification) SetHardware(v DedicatedHardwareUpdateSpecification)`

SetHardware sets Hardware field to given value.

### GetRegionMachineSpecs

`func (o *HostClusterUpdateSpecification) GetRegionMachineSpecs() map[string]DedicatedMachineTypeSpecification`

GetRegionMachineSpecs returns the RegionMachineSpecs field if non-nil, zero value otherwise.

### SetRegionMachineSpecs

`func (o *HostClusterUpdateSpecification) SetRegionMachineSpecs(v map[string]DedicatedMachineTypeSpecification)`

SetRegionMachineSpecs sets RegionMachineSpecs field to given value.

### GetRegionNodes

`func (o *HostClusterUpdateSpecification) GetRegionNodes() map[string]int32`

GetRegionNodes returns the RegionNodes field if non-nil, zero value otherwise.

### SetRegionNodes

`func (o *HostClusterUpdateSpecification) SetRegionNodes(v map[string]int32)`

SetRegionNodes sets RegionNodes field to given value.

### GetWarmSqlPods

`func (o *HostClusterUpdateSpecification) GetWarmSqlPods() int32`

GetWarmSqlPods returns the WarmSqlPods field if non-nil, zero value otherwise.

### SetWarmSqlPods

`func (o *HostClusterUpdateSpecification) SetWarmSqlPods(v int32)`

SetWarmSqlPods sets WarmSqlPods field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


