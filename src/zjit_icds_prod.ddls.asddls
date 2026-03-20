@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface CDS for Product'
@Metadata.ignorePropagatedAnnotations: true
define view entity zjit_icds_prod as select from zjit_dt_prod
{
    key prod_id as ProdId,
    descpt as Descpt,
    @Semantics.amount.currencyCode: 'Currency'
    price as Price,
    currency as Currency
}
