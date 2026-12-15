# UsageLimits

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**CommittedVirtualCpus** | Pointer to **int32** | CONTINUUM (Limited Access): committed_virtual_cpus is the committed vCPU baseline of a Continuum Standard cluster: the vCPUs kept continuously available. Zero means the cluster can scale to zero vCPUs when idle. It does not apply to non-Continuum clusters, which use provisioned_virtual_cpus. On a Continuum Standard cluster it is the same value as provisioned_virtual_cpus; on create and update set either, not both. | [optional] 
**MaxVirtualCpus** | Pointer to **int32** | CONTINUUM (Limited Access): max_virtual_cpus is the ceiling a Continuum Standard cluster can autoscale up to; it is never below committed_virtual_cpus. The cluster does not autoscale when max_virtual_cpus equals committed_virtual_cpus or is unset (it defaults to committed_virtual_cpus). It does not apply to non-Continuum clusters. | [optional] 
**ProvisionedVirtualCpus** | Pointer to **int64** | provisioned_virtual_cpus is the maximum number of vCPUs that the cluster can use. Once this limit is reached, operation latency may increase due to throttling. It is an error for this to be zero. | [optional] 
**RequestUnitLimit** | Pointer to **int64** | request_unit_limit is the maximum number of request units that the cluster can consume during the month. If this limit is exceeded, then the cluster is disabled until the limit is increased, or until the beginning of the next month when more free request units are granted. It is an error for this to be zero. | [optional] 
**StorageMibLimit** | Pointer to **int64** | storage_mib_limit is the maximum number of Mebibytes of storage that the cluster can have at any time during the month. If this limit is exceeded, then the cluster is throttled; only one SQL connection is allowed at a time, with the expectation that it is used to delete data to reduce storage usage. It is an error for this to be zero. | [optional] 

## Methods

### NewUsageLimits

`func NewUsageLimits() *UsageLimits`

NewUsageLimits instantiates a new UsageLimits object.
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed.

### GetCommittedVirtualCpus

`func (o *UsageLimits) GetCommittedVirtualCpus() int32`

GetCommittedVirtualCpus returns the CommittedVirtualCpus field if non-nil, zero value otherwise.

### SetCommittedVirtualCpus

`func (o *UsageLimits) SetCommittedVirtualCpus(v int32)`

SetCommittedVirtualCpus sets CommittedVirtualCpus field to given value.

### GetMaxVirtualCpus

`func (o *UsageLimits) GetMaxVirtualCpus() int32`

GetMaxVirtualCpus returns the MaxVirtualCpus field if non-nil, zero value otherwise.

### SetMaxVirtualCpus

`func (o *UsageLimits) SetMaxVirtualCpus(v int32)`

SetMaxVirtualCpus sets MaxVirtualCpus field to given value.

### GetProvisionedVirtualCpus

`func (o *UsageLimits) GetProvisionedVirtualCpus() int64`

GetProvisionedVirtualCpus returns the ProvisionedVirtualCpus field if non-nil, zero value otherwise.

### SetProvisionedVirtualCpus

`func (o *UsageLimits) SetProvisionedVirtualCpus(v int64)`

SetProvisionedVirtualCpus sets ProvisionedVirtualCpus field to given value.

### GetRequestUnitLimit

`func (o *UsageLimits) GetRequestUnitLimit() int64`

GetRequestUnitLimit returns the RequestUnitLimit field if non-nil, zero value otherwise.

### SetRequestUnitLimit

`func (o *UsageLimits) SetRequestUnitLimit(v int64)`

SetRequestUnitLimit sets RequestUnitLimit field to given value.

### GetStorageMibLimit

`func (o *UsageLimits) GetStorageMibLimit() int64`

GetStorageMibLimit returns the StorageMibLimit field if non-nil, zero value otherwise.

### SetStorageMibLimit

`func (o *UsageLimits) SetStorageMibLimit(v int64)`

SetStorageMibLimit sets StorageMibLimit field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


