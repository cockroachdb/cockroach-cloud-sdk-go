# RestoreStatusType

## Enum
>  - PENDING: The restore job is running and the restored data is not yet available. A restore with online_restore stays PENDING until the backup's files are linked into the cluster.  - SUCCESS: The restore is complete and can no longer be rolled back. A restore with online_restore reports SUCCESS once all of its data is downloaded, not when the data first becomes available to query.  - FAILED: The restore failed and the restored data is not available. A restore with online_restore can fail after its data became available to query, in which case the restored data is dropped.  - DOWNLOADING: The restored data is available to query and CockroachDB is downloading it in the background. Queries are slower until the download finishes. Reported only for restores with online_restore.  - PAUSED: The background download has paused; pause_reason says why. Data stays available to query unless its backup files cannot be read. Reported only for restores with online_restore.

* `PENDING` (value: `"PENDING"`)

* `SUCCESS` (value: `"SUCCESS"`)

* `FAILED` (value: `"FAILED"`)

* `DOWNLOADING` (value: `"DOWNLOADING"`)

* `PAUSED` (value: `"PAUSED"`)


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


