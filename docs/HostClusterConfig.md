# HostClusterConfig

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**DiskIops** | **int32** | disk_iops is the number of disk I/O operations per second that are permitted on each node in the cluster. This value reflects the actual provisioned IOPS, which may differ from the value specified during cluster creation or update. Only AWS clusters support user-specified IOPS; for GCP and Azure clusters, IOPS is determined by the cloud provider based on disk size. A value of zero indicates the cloud provider-specific default. | 
**MachineType** | **string** | machine_type is the machine type identifier within the given cloud provider, ex. m5.xlarge, n2-standard-4. | 
**MemoryGib** | **float32** | memory_gib is the memory GiB per node in the cluster. | 
**NumVirtualCpus** | **int32** | num_virtual_cpus is the number of virtual CPUs per node in the cluster. | 
**StorageGib** | **int32** | storage_gib is the number of storage GiB per node in the cluster. | 
**WarmPool** | Pointer to [**HostWarmPool**](HostWarmPool.md) |  | [optional] 

## Methods

### NewHostClusterConfig

`func NewHostClusterConfig(diskIops int32, machineType string, memoryGib float32, numVirtualCpus int32, storageGib int32, ) *HostClusterConfig`

NewHostClusterConfig instantiates a new HostClusterConfig object.
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed.

### NewHostClusterConfigWithDefaults

`func NewHostClusterConfigWithDefaults() *HostClusterConfig`

NewHostClusterConfigWithDefaults instantiates a new HostClusterConfig object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetDiskIops

`func (o *HostClusterConfig) GetDiskIops() int32`

GetDiskIops returns the DiskIops field if non-nil, zero value otherwise.

### SetDiskIops

`func (o *HostClusterConfig) SetDiskIops(v int32)`

SetDiskIops sets DiskIops field to given value.

### GetMachineType

`func (o *HostClusterConfig) GetMachineType() string`

GetMachineType returns the MachineType field if non-nil, zero value otherwise.

### SetMachineType

`func (o *HostClusterConfig) SetMachineType(v string)`

SetMachineType sets MachineType field to given value.

### GetMemoryGib

`func (o *HostClusterConfig) GetMemoryGib() float32`

GetMemoryGib returns the MemoryGib field if non-nil, zero value otherwise.

### SetMemoryGib

`func (o *HostClusterConfig) SetMemoryGib(v float32)`

SetMemoryGib sets MemoryGib field to given value.

### GetNumVirtualCpus

`func (o *HostClusterConfig) GetNumVirtualCpus() int32`

GetNumVirtualCpus returns the NumVirtualCpus field if non-nil, zero value otherwise.

### SetNumVirtualCpus

`func (o *HostClusterConfig) SetNumVirtualCpus(v int32)`

SetNumVirtualCpus sets NumVirtualCpus field to given value.

### GetStorageGib

`func (o *HostClusterConfig) GetStorageGib() int32`

GetStorageGib returns the StorageGib field if non-nil, zero value otherwise.

### SetStorageGib

`func (o *HostClusterConfig) SetStorageGib(v int32)`

SetStorageGib sets StorageGib field to given value.

### GetWarmPool

`func (o *HostClusterConfig) GetWarmPool() HostWarmPool`

GetWarmPool returns the WarmPool field if non-nil, zero value otherwise.

### SetWarmPool

`func (o *HostClusterConfig) SetWarmPool(v HostWarmPool)`

SetWarmPool sets WarmPool field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


