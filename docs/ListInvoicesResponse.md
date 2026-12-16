# ListInvoicesResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Invoices** | [**[]Invoice**](Invoice.md) | invoices are sorted by period_start time. | 

## Methods

### NewListInvoicesResponse

`func NewListInvoicesResponse() *ListInvoicesResponse`

NewListInvoicesResponse instantiates a new ListInvoicesResponse object.
This constructor will only assign default values to properties that have it
defined. The API never accepts ListInvoicesResponse as input, so required properties
are not arguments and the signature stays stable as the API adds them.

### NewListInvoicesResponseWithDefaults

`func NewListInvoicesResponseWithDefaults() *ListInvoicesResponse`

NewListInvoicesResponseWithDefaults instantiates a new ListInvoicesResponse object.
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set.

### GetInvoices

`func (o *ListInvoicesResponse) GetInvoices() []Invoice`

GetInvoices returns the Invoices field if non-nil, zero value otherwise.

### SetInvoices

`func (o *ListInvoicesResponse) SetInvoices(v []Invoice)`

SetInvoices sets Invoices field to given value.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


