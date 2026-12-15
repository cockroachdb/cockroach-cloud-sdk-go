# TLSPolicyType

## Enum
>  - DEFAULT: DEFAULT applies no TLS restriction beyond CockroachDB defaults.  - TLS_1_3_ONLY: TLS_1_3_ONLY refuses SQL, RPC and HTTP connections that do not use TLS 1.3. Requires a CockroachDB version that supports it; setting it on, or changing the cluster to, an unsupported version is rejected.

* `DEFAULT` (value: `"DEFAULT"`)

* `TLS_1_3_ONLY` (value: `"TLS_1_3_ONLY"`)


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


