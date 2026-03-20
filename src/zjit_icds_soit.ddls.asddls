@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface CDS for Sales item'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZJIT_ICDS_SOIT
  as select from zjit_dt_soit as Item
  association [1..1] to zjit_icds_prod as _Prod
  on Item.product = _Prod.ProdId
  
{
  key soid               as Soid,
  key item_id            as ItemId,
      product            as Product,
      @Semantics.amount.currencyCode: 'Currency'
      amount             as Amount,
      currency           as Currency,
      sales_person       as SalesPerson,
      sales_timestamp    as SalesTimestamp,
      sales_manager      as SalesManager,
      approval_timestamp as ApprovalTimestamp,
      changed_by         as ChangedBy,
      changed_on         as ChangedOn,
      image_item         as ImageItem,
      _Prod
}
