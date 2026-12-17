# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [12.0.0] - 2026-12-17

### Added

- Add cluster security settings operations (`GetClusterSecuritySettings` and `UpdateClusterSecuritySettings`) for setting a cluster's TLS policy, with `SecuritySettings` on `CreateClusterSpecification`, the `SECURITY_SETTINGS_UPDATE_RUNNING` cluster status, and the `UPDATE_CLUSTER_SECURITY_SETTINGS` audit log action.
- Add Preview online restore support with `OnlineRestore` on `RestoreOpts` and the `DOWNLOADING` and `PAUSED` restore statuses.
- Add `PauseReason` to `Restore`, returned when an online restore's background download is paused.
- Add Limited Access warm SQL pod configuration for host clusters with `WarmSqlPods` on host cluster create and update.
- Add `WarmPool` to `HostClusterConfig`, returned with a host cluster's warm SQL pod count and each region's target.

### Changed

- Breaking Change: Constructors for models the API only returns, such as `NewCluster` and `NewRestore`, no longer take arguments. Required properties are set by decoding a response, and the signatures no longer change when the API adds a property to a response. Properties added to these models are listed individually in the changelog, which is the signal for callers that build them by hand. Consumers must update imports from `/v11` to `/v12`.

## [11.0.0] - 2026-12-03

### Added

- Add Limited Access service account IP allowlist operations (`ListServiceAccountIPAllowlistEntries`, `AddServiceAccountIPAllowlistEntry`, `UpdateServiceAccountIPAllowlistEntry`, and `DeleteServiceAccountIPAllowlistEntry`).
- Add the `CONVERT_ORG_TO_CONTINUUM` audit log action.
- Add decoding of the HTTP 429 response `CreateVirtualCluster` returns, with a `Retry-After` header, when the host cluster has no capacity for a new virtual cluster.

### Changed

- Breaking Change: Make `Rule` on `AddEgressRuleResponse`, `EditEgressRuleResponse`, and `DeleteEgressRuleResponse`, `User` on `GetPersonUsersByEmailResponse`, and `RegionName` on `PrivateEndpointConnection` required values rather than pointers, and take them as constructor arguments. Consumers must update imports from `/v10` to `/v11`.
- Promote service account, API key, and service account credential management operations to GA.
- Document the status values `UpdatePhysicalReplicationStream` accepts, and tie failover and replication timestamps to the stream reporting a `replicated_time`.
- Document `CurrencyType` and `NetworkVisibilityType` values, including the default PRIVATE network visibility for Mission Critical clusters in Continuum organizations.
- Point documentation links at docs.cockroachlabs.com.

## [10.2.0] - 2026-11-12

### Added

- Add `ContextWithHeader` for sending a request header on individual calls rather than on every request from a client.

## [10.1.0] - 2026-10-27

### Added

- Add the `Cc-Client` header, sent on every request so the CockroachDB Cloud API can attribute usage to the SDK.
- Add invoice daily usage reporting through `ListInvoiceDailyUsage`, with charge category, cluster, and line-item models.
- Add OTLP metric export operations (`EnableOtlpMetricExport`, `GetOtlpMetricExportInfo`, and `DeleteOtlpMetricExport`) and their configuration and status models.
- Add `egress_private_endpoint_principal` to `Cluster` for identifying clusters to services reached through egress private endpoints.
- Add audit log actions for disconnecting Aegis connectors and adding, editing, deleting, or being blocked by service account IP allowlists.

### Changed

- Clarify cloud account identifiers and mark heterogeneous machine configuration fields as Limited Access.
- Group virtual cluster create and update operations with the other cluster operations in generated documentation.

### Fixed

- Fix a default header adding a second value when the request already set that header, rather than replacing it.
- Fix `AddDefaultHeader` treating header keys as case-sensitive.

## [10.0.0] - 2026-09-15

### Added

- Add `EditionType` (`STANDARD`, `MISSION_CRITICAL`) and the `Edition` field on `Cluster` and `CreateClusterSpecification`. Editions are available only in Cockroach Continuum organizations, and a request that sets an edition from a non-Continuum organization is rejected. Within a Continuum organization every serverless and dedicated cluster carries an edition; virtual clusters do not.
- Add virtual cluster workspace operations (ListVirtualClusterWorkspaces, GetVirtualClusterWorkspace, UpdateVirtualClusterWorkspace) and virtual cluster operations (CreateVirtualCluster, UpdateVirtualCluster), with the `VirtualClusterWorkspace` and `VirtualClusterConfig` models and `Virtual` on `ClusterConfig`.
- Add host cluster support via `Host` on `ClusterConfig`, `CreateClusterSpecification`, and `UpdateClusterSpecification`, with the `HostClusterConfig`, `HostClusterCreateSpecification`, and `HostClusterUpdateSpecification` models.
- Add migration assistant operations (CreateMigrationAssistant, GetMigrationAssistant, DeleteMigrationAssistant) and source CA certificate operations (GetMigrationAssistantSourceCACert, UpdateMigrationAssistantSourceCACert, DeleteMigrationAssistantSourceCACert).
- Add the `COCKROACH_CREDITS` currency type.
- Add `CREATE_AEGIS_CONNECTOR`, `CREATE_VIRTUAL_CLUSTER_WORKSPACE`, `UPDATE_VIRTUAL_CLUSTER_WORKSPACE`, `DELETE_VIRTUAL_CLUSTER_WORKSPACE`, `UPDATE_MIGRATION_ASSISTANT_CA`, and `DELETE_MIGRATION_ASSISTANT_CA` audit log actions.

### Changed

- Breaking Change: `plan` is no longer required on `Cluster`. `Plan` is now a pointer and `NewCluster` no longer takes `plan`. Outside a Continuum organization nothing changes: every cluster still reports a plan. `plan` became a pointer only to represent Continuum clusters, which report an edition instead. The two are mutually exclusive, so a cluster reports one or the other, never both.

## [9.1.0] - 2026-08-26

### Added

- Add support for service account credential management operations (CreateServiceAccountCredential, ListServiceAccountCredentials, DeleteServiceAccountCredential) for JWT-bearer credentials.
- Add `CREATE_SA_CREDENTIAL` and `DELETE_SA_CREDENTIAL` audit log actions.
- Add `APPEND` update mode for client CA certificate updates, enabling no-downtime certificate rotation.
- Add the `CLUSTER_DATA_ACCESSOR` organization user role, which grants SQL and data access to clusters without cluster-management privileges.
- Add `ADD_DISPOSABLE_EMAIL_OVERRIDE` and `REMOVE_DISPOSABLE_EMAIL_OVERRIDE` audit log actions.
- Add the `AUDITOR` organization user role, which grants org-wide read-only access.

## [9.0.0] - 2026-08-07

### Added

- Add OTLP/HTTP log export support (`OTLP_HTTP`) with `OtlpEndpoint` and `OtlpHeaders`, plus log delivery health via `DeliveryStatus` and `DeliveryStatusMessage` on `LogExportClusterInfo`.
- Add Azure Log Analytics v2 log export support (`AZURE_LOG_ANALYTICS_V2`) with Azure workspace and Data Collection Rule configuration fields.
- Add per-cluster runtime scanning operations (EnableClusterRuntimeScanning, GetClusterRuntimeScanning, DisableClusterRuntimeScanning).
- Add `service_account_name` and `roles` filter query parameters to ListServiceAccounts.
- Add `UPDATE_BACKUP_CONFIGURATION` audit log action.

### Changed

- Breaking Change: `AuthPrincipal` is no longer required for `EnableLogExport`. `NewEnableLogExportBody` no longer takes `authPrincipal`, and `AuthPrincipal` is now a pointer.
- Update role management operation descriptions to reflect support for groups in addition to users and service accounts.
- Grant `CLUSTER_DEVELOPER` role read access to private endpoint operations (ListAwsEndpointConnections, ListEgressPrivateEndpoints, GetEgressPrivateEndpoint, ListPrivateEndpointConnections, ListPrivateEndpointServices).

### Deprecated

- Deprecate the `AZURE_LOG_ANALYTICS` log export type; use `AZURE_LOG_ANALYTICS_V2` instead.
- Deprecate `azure_shared_key` on log export configuration; use the Azure Log Analytics v2 (Data Collection Rule) fields instead.

### Fixed

- Fix the OpenAPI sync workflow's changelog generation step, which failed on large
  syncs by pre-generating the git diff instead of having Claude run it.

## [8.0.0] - 2026-07-06

### Added

- Add machine-level region configuration to dedicated clusters via `RegionMachineSpecs` on the
  cluster create/update specifications and `DiskIops`, `MachineType`, and `NumVirtualCpus` on the
  `Region` model.
- Add new audit log actions for MFA management (enable/disable enforcement, enroll, reset,
  regenerate recovery codes) and Migration Assistant lifecycle, plus new audit log sources
  (CC API, CLI, UI, internal, MCP, SSH gateway).
- Add `SystemActorName` to audit log entries to identify system-initiated actions.
- Add `EnableSendingQueue` option to log export configuration.
- Add `STATUS_STALE` private endpoint connection status.
- Added `sync-fork.yml`: on every push to upstream main (and via manual workflow_dispatch), pushes
  upstream main to `crl-gh-actions-pr-bot`'s fork main using the cockroachdb/actions `sync-fork`
  reusable workflow.
- Added automated workflow for OpenAPI spec synchronization from managed-service.
  Supports both `openapi-spec-changed` (creates/updates PRs) and `openapi-spec-merged`
  (updates PRs with exact merged commit) event types.
- Automated pending deploy branch management with two GitHub Actions workflows:
  - `pending-deploy-pr.yml`: Creates PRs from pending deploy branches to main (triggered via
    workflow_dispatch) and triggers a pending deploy check
  - `pending-deploy-check.yml`: Validates that SDK commits reference deployed managed-service changes
    before allowing merge
- Automated release workflow that creates release PRs when `automation/pending-deploy-*`
  branches are merged to main, updating the version number in all relevant files
- Added pending deploy branch management to release workflow to ensure automated
  PRs that remain open after an SDK release are retargeted to the latest pending
  deploy branch

### Changed

- Breaking Change: Rename request body types from `*Request` to `*Body` (for example
  `CreateSQLUserRequest` to `CreateSQLUserBody`, `UpdateDatabaseRequest` to `EditDatabaseBody`,
  `GetGroupRequest` to `GetGroup2Body`).
- Breaking Change: `machine_spec` is now optional on `DedicatedHardwareCreateSpecification`
  (exactly one of `machine_spec` or `region_machine_specs` must be provided). `MachineSpec` is
  now a pointer and `NewDedicatedHardwareCreateSpecification` no longer takes a `machineSpec`
  argument.
- Update the OpenAPI sync workflow to request the managed-service PR author as a
  reviewer on the generated SDK PR.
- Updated release workflow to trigger ccloud-private CLI sync using workflow_dispatch
  instead of repository_dispatch.

## [7.1.0] - 2026-04-14

### Added

- Added `S3VpcEndpointId` field to `Region` model. This is the ID of the AWS S3
  VPC gateway endpoint associated with a cluster region, used to configure S3
  bucket policies. Only populated for Advanced clusters on AWS.

## [7.0.0] - 2026-04-08

### Added

- Added `CockroachCloudServicePrincipals` field to `Organization` model, containing
  cloud provider service principal information (AWS, Azure, GCP).
- Added new models: `Aws`, `Azure`, `Gcp`, `CockroachCloudServicePrincipals`.
- Added `StartTime` and `EndTime` optional filters to `ListInvoicesOptions`.
- Added `PaginationSortBy` option to `ListClustersOptions`, supporting sorting by
  `NAME`, `CREATED_AT`, or `DELETED_AT`.
- Added new organization user roles: `METRICS_VIEWER`, `CLUSTER_MONITOR`, `BILLING_VIEWER`.
- Added new audit log actions: `UPDATE_CLUSTER_DISRUPTION`, `SET_CLUSTER_SETTING`,
  `EVICT_BYOC_CLUSTER`, `MCP_OAUTH_CONSENT`.
- Added new audit log source: `MCP`.
- Added release workflow that auto-tags from CHANGELOG and dispatches
  sdk-release events to ccloud-private. Requires a `CCLOUD_PRIVATE_DISPATCH_PAT`
  repository secret (fine-grained PAT with contents:write on
  cockroachdb/ccloud-private) and a corresponding `repository_dispatch`
  workflow in ccloud-private to handle the `sdk-release` event.

### Changed

- Breaking Change: `SetClusterVersionDeferral` now accepts a `ClusterVersionDeferralUpdate`
  request body instead of `ClusterVersionDeferral`.

## [6.10.0] - 2025-11-19

### Added

- Added new fields to `Restore` model: `BackupEndTime`, `ClientErrorCode`,
  `ClientErrorMessage`, `CompletedAt`, `CrdbJobId`, `SourceClusterName`,
  `DestinationClusterName`, `Objects`, `RestoreOpts`
- Added new audit log actions: `START_FAULT_TOLERANCE_DEMO`, `END_FAULT_TOLERANCE_DEMO`

## [6.9.0] - 2025-10-24

### Added

- Added `deferred_until` field to `ClusterVersionDeferral` endpoint.

## [6.8.0] - 2025-10-16

### Added

- Added `CreateBlackoutWindow`, `GetBlackoutWindow`, `UpdateBlackoutWindow`,
  `DeleteBlackoutWindow`, and `ListBlackoutWindows` endpoints.
- Added new options for patch deferral: `DEFERRAL_30_DAYS`, `DEFERRAL_60_DAYS`, `DEFERRAL_90_DAYS`.
- Added new RestoreOpts field, `SkipMissingViews`, for CreateRestore requests.

### Fixed

- Entries in the `objects` field in `CreateRestoreRequest` now serialize with
  lowercase JSON keys (`database`, `schema`, `table`), matching API
  requirements. Older SDK versions that send `Database`, `Schema`, `Table`
  remain incompatible - upgrade to this version to run TABLE and DATABASE
  restores successfully.

## [6.7.0] - 2025-10-01

### Added

- `UpdateEgressPrivateEndpoint` now returns a strongly-typed `EgressPrivateEndpoint` in LIMITED ACCESS.
- `EgressPrivateEndpoint` now contains a `DomainNamesState` type in LIMITED ACCESS.
- `ListInvoicesOptions` now contains an optional `status` filter.

### Removed

- Breaking Change: Removed `GetEgressPrivateEndpointResponse` from
  `GetEgressPrivateEndpoint` in LIMITED ACCESS. The private endpoint is now
  returned as a top-level object in the response.

## [6.6.0] - 2025-09-25

### Added

- Added new audit log actions: `CREATE_PHYSICAL_REPLICATION_STREAM`,
  `FAILOVER_PHYSICAL_REPLICATION_STREAM`, and `CANCEL_PHYSICAL_REPLICATION_STREAM`.
- Added new endpoint: `UpdateEgressPrivateEndpoint` in LIMITED ACCESS.
- Added new fields related to the Bring Your Own Cloud feature in LIMITED
  ACCESS: `CustomerCloudAccount` in `CreateClusterRequest` and `Cluster`.

### Deprecated

- Deprecated the `UpdateEgressPrivateEndpointDomainNames` endpoint. Prefer `UpdateEgressPrivateEndpoint`.

## [6.5.0] - 2025-09-08

### Added

- Added new endpoint: `GetEgressPrivateEndpoint` in LIMITED ACCESS.

## [6.4.1] - 2025-08-13

### Fixed

- Add in a few files that were accidentally omitted

## [6.4.0] - 2025-08-12

### Added

- Added new endpoints: `ListBackups`, `CreateRestore`, `GetRestore`,
  `ListRestores`, `CreateEgressPrivateEndpoint`,
  `DeleteEgressPrivateEndpoint`, `ListEgressPrivateEndpoints`,
  `UpdateEgressPrivateEndpointDomainNames` in LIMITED ACCESS.
- Added new CMEK Key Type: `AZURE_KEY_VAULT`
- Added audit log actions: `CREATE_EGRESS_PRIVATE_ENDPOINT`,
  `DELETE_EGRESS_PRIVATE_ENDPOINT`, and `UPDATE_EGRESS_PRIVATE_ENDPOINT`.
- Added `Count` and `StartIndex` fields to GetGroupsRequest and GetUsersRequest.

### Changed

- Breaking Change: The SupportPhysicalClusterReplication field in
  DedicatedClusterCreateSpecification has been renamed to SupportsClusterVirtualization.

## [6.3.0] - 2025-07-10

### Added

- The Cluster object now contains the AzureClusterIdentityClientId field for Azure clusters.
- The SupportPhysicalClusterReplication field has been added to DedicatedClusterCreateSpecification.
- PhysicalReplicationStreams now have a CanceledAt field, and have a CANCELED status.
- The Invoice object now contains the Status field.
- AuditLogActions now include some actions related to plan migrations.

### Changed

- Breaking Change: The data type of the Payload field within AuditLogEntry has
  been changed from a map to a string.

### Removed

- Breaking Change: The ReplicationStream endpoints are now fully removed, after
  having previously been marked as deprecated. The PhysicalReplicationStream endpoints still exist.

## [6.2.0] - 2025-06-11

### Added

- Add CreatePhysicalReplicationStream, GetPhysicalReplicationStream,
  ListPhysicalReplicationStreams, UpdatePhysicalReplicationStream endpoints
- Add PatchGroup SCIM endpoint

### Deprecated

- Deprecate CreateReplicationStream, GetReplicationStream,
  ListReplicationStreams, UpdateReplicationStream endpoints

## [6.1.0] - 2025-04-25

### Added

- Add external_id support for log and metric export
  - Add `external_id` field to `CloudWatchMetricExportInfo` and `EnableCloudWatchMetricExportRequest`
  - Add `aws_external_id` field to `EnableLogExportRequest` and `LogExportClusterSpecification`
- Add `CREATE_LICENSES` to `AuditLogAction` enum

## [6.0.0] - 2025-04-18

### Added

- A Labels field was added to the Cluster and FolderResource models.
- CreateCluster, UpdateCluster, CreateFolder, UpdateFolder endpoints now accept
  an optional labels field to manage labels assigned to the specified resource.
- Cluster Disruption API is now in available in LIMITED ACCESS.
- Added PatchUser SCIM endpoint.
- The following updates were made to the GetUsers endpoint:
  - Added Count and StartIndex optional parameters to GetUsersRequest.
  - Added ItemsPerPage and StartIndex fields to GetUsersResponse.

### Changed

- Breaking Change: CreateUser endpoint returns CreateUserResponse instead of
  ScimUser. The fields within the response remained the same.
- Breaking Change: Marked certain fields in SCIM endpoints as required.

## [5.1.1] - 2025-02-18

### Added

- Added the list endpoint for PCR, which was previously accidentally omitted.

### Removed

- Breaking Change: The SupportPhysicalClusterReplication field has been removed
  from cluster creation. We are not bumping the major version since this flag
  was never moved out of preview.

## [5.1.0] - 2025-01-27

### Added

- Added endpoints for Physical Cluster Replication.

### Removed

- Breaking Change: The OIDC config API endpoints have been removed. Seeing as
  these endpoints were never moved out of private preview, we are not bumping the major version.

## [5.0.0] - 2024-11-14

### Added

- cidr_range for GCP Advanced tier clusters is added.
- support for API authentication via JWT is added.

### Changed

- Breaking Change: NewCluster constructor now includes cidr_range

## [4.1.0] - 2024-10-25

### Added

- audit log actions `CREATE_LICENSE` and `UPDATE_ORGANIZATION_NAME` were added.
- endpoints to manage cluster backup configurations.

## [4.0.0] - 2024-10-03

### Added

- Added CockroachVersion to UpdateClusterSpecification. It is now possible to
  upgrade or roll back a CockroachDB Cloud cluster by specifying its version.
- Added VCPU_HOURS to QuantityUnitType enum, used by billing and invoice endpoints.

### Removed

- Breaking Change: Removed IsRegex from JWTIssuerIdentityMapEntry. Regex token
  identities must start with a forward slash ('/') to be detected as regexes.

## [3.0.0] - 2024-09-18

### Added

- ProvisionedVirtualCpus was added to UsageLimits
- Add GIB and GIB_HOURS to QuantityUnit enum used in billing line items.

### Changed

- Breaking Change: RequestUnitLimit and StorageMibLimit inside UsageLimits
  became optional and have hence been updated to use pointers in the UsageLimits
  struct. This also changed the NewUsageLimits constructor which now has no required arguments.
- Breaking Change: Added UpgradeType to Add ServerlessClusterConfig.
  Technically a breaking change to the SDK because new required fields are added to the object constructor.
- Breaking Change: PlanType enum now consists of the new plan types: "BASIC", "STANDARD" and "ADVANCED".
- Breaking Change: Add new fields to the ClusterMajorVersion struct.
  Technically a breaking change to the SDK because new required fields are added to the object constructor.

### Removed

- Breaking Change: SpendLimit was removed as an optional value in
  ServerlessClusterConfig. UsageLimits should be used instead.

### Fixed

- fixed install path examples in README

## [2.0.1] - 2024-08-29

### Fixed

- Update module name for v2 rev

## [2.0.0] - 2024-08-29

### Added

- The private endpoint DNS url has been added to the Cluster resource.
- The LogExport endpoints now support Azure.
- Folders endpoints have moved from LIMITED ACCESS to PREVIEW.
- New audit log actions were added.
- Added new JWT Issuers resource.

### Changed

- Breaking Change: EnablePrometheusMetricExport no longer accepts a map as the
  3rd parameter. From now on, an attempt will be made to rev the major version
  whenever known breaking changes to the client are introduced.

### Deprecated

- ApiOidcConfig resource is deprecated and replaced with JWTIssuers resource.

### Fixed

- various docs and example fixes were brought in from the openapi spec.
- various api documentation template improvements including always showing ctx
  as a path param, fixing the name of the options struct, not showing an options
  struct when it doesn't exist.

## [1.11.0] - 2024-04-25

### Added

- New apis for managing service accounts and api keys.
- Setting DeleteProtection is now supported on Cluster Creation.

## [1.10.0] - 2024-04-19

### Added

- A ServiceName field was added to the PrivateEndpointConnection model.
- A DeleteProtection field was added to the Cluster model. This field can be
  set during cluster creation and updated with the UpdateCluster method.
  Requests to delete a cluster with DeleteProtection enabled will fail.
  Disablingthis field to false will allow the cluster to be deleted.

### Deprecated

- The Paths field on EgressRule has been deprecated. It will be removed in a future version.

## [1.9.0] - 2024-03-20

### Added

- The ListFolders endpoint was added. ListFolders can be used to fetch all
  folders or folders filtered by the path for an organization.

### Removed

- Breaking Change: DEVELOPER and ADMIN were removed from the list of allowed
  roles. These roles have not been allowed since the release of fine grained
  access controls and now they are formally removed from the generated client.

### Fixed

- SCIM search endpoints are now available using POST. The previous version
  erroneously exposed them via PUT. See (Querying Resources Using HTTP
  POST)[https://www.rfc-editor.org/rfc/rfc7644.html#section-3.4.3] for more
  info. The PUT based methods are kept for backwards compatibility but marked
  deprecated and will be removed in a future version.
- Updated templates to include the deprecation notice in the service interface docs.

## [1.8.0] - 2024-03-08

### Added

- The private endpoint connections API is now cloud neutral.
- Various Audit Log Actions have been added. See [AuditLogActions](docs/AuditLogAction) for more details.
- various documentation fixes since the last version have been included.

### Changed

- Breaking Change: various schema model names have been changed to remove
  unintentional prefixing. For example NewCockroachCloudAddPrivateEndpointTrustedOwnerRequest has become
  NewAddPrivateEndpointTrustedOwnerRequest. In general, CockroachCloud has been
  removed from method names where it was unnecessary. Similar changes were made
  to methods and models prefixed with the word Api. For example, ApiDatabase was changed to Database.

## [1.7.0] - 2023-09-06

### Added

- Enhanced support for API OIDC Config Identity maps

## [1.6.0] - 2023-08-28

### Added

- Support for Private Endpoint Trusted Owners (Limited access)

## [1.5.0] - 2023-08-16

### Added

- API OIDC Config operations added (Limited access)

## [1.4.0] - 2023-08-09

### Added

- Folder operations added (Limited access)
- Log Export now supports omitted channels

### Changed

- Breaking Change: GetConnectionStringResponse now represents Params as a
  ConnectionStringParameters object instead of a string map. Both
  ConnectionString and Params are now required fields and no longer use pointers.

### Fixed

- Unmarshalling enum values in server responses no longer results in an error if the value is unrecognized.

## [1.3.0] - 2023-07-12

### Added

- Regions can be changed for Multi-Region Serverless clusters.

## [1.2.0] - 2023-05-23

### Added

- Service docs are now segmented by endpoint category.

### Removed

- Breaking Change: The following preview SCIM endpoints have been removed:
  - PatchUser
  - PatchGroup

## [1.1.0] - 2023-05-11

### Added

- Enum Docs now include the description field from the api spec
- Limited Access features now included in the SDK. Access must be requested for
  these features. Currently these include:
  - ListAuditLogs
  - Azure Cloud Provider
- SCIM

## [1.0.1] - 2023-04-21

### Fixed

- 64-bit integers were incorrectly represented as strings. Changed to int64.

## [1.0.0] - 2023-04-10

### Added

- GetPersonUsersByEmail method added.
- UsageLimits added to create and update Serverless cluster operations.

### Changed

- Breaking Change: The following enums have been renamed, adding a "Type" suffix:
  - ApiCloudProvider (renamed to CloudProviderType)
  - ApiDatadogSite (renamed to DatadogSiteType)
  - AwsEndpointConnectionStatus
  - ClusterMajorVersionSupportStatus
  - ClusterUpgradeStatus
  - Currency
  - EgressTrafficPolicy
  - LogLevel
  - MetricExportStatus
  - NetworkVisibility
  - NodeStatus
  - OrganizationUserRole
  - OperatingSystem
  - Plan
  - PrivateEndpointServiceStatus
- Breaking Change: CockroachCloudSetAwsEndpointConnectionStateRequest was
  renamed to SetAwsEndpointConnectionStateRequest, and now takes a
  SetAwsEndpointConnectionStateType enum, which contains the allowed subset of
  AwsEndpointConnectionStatusType values.

### Notes

- The Go SDK is now generally available with semantic versioning compatibility promises.
- Now using CC API version 2023-04-10.
