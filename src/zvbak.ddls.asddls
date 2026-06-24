@AbapCatalog.sqlViewName: 'ZSQL_V1'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'sales order header view'
@Metadata.ignorePropagatedAnnotations: true
define view ZVBAK_ORDER as select from z001_grocery
{
   key cast('1' as abap.char(1)) as newfiedl1
}
