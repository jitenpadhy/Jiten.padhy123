@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface CDS for Sales header'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZJIT_icds_SO
  as select from zjit_dt_so as hd
  
  association [1..*] to ZJIT_ICDS_SOIT as _item
  on hd.soid = _item.Soid
  association [1..1] to zjit_icds_cust as _Cust
  on hd.buyer = _Cust.CustId
{
  key soid               as Soid,
      buyer              as Buyer,
      sales_person       as SalesPerson,
      sales_timestamp    as SalesTimestamp,
      sales_manager      as SalesManager,
      approval_timestamp as ApprovalTimestamp,
      created_by         as CreatedBy,
      created_on         as CreatedOn,
      changed_by         as ChangedBy,
      changed_on         as ChangedOn,
      url                as Url,
      _item,
      _Cust
}
