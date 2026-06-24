@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
@EndUserText: {
  label: 'Projection View for ZR_ABAP_BTP_GROCER'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZABAP_BTP_GROCER'
}
@AccessControl.authorizationCheck: #NOT_REQUIRED
define root view entity ZC_ABAP_BTP_GROCER
  provider contract transactional_query
  as projection on ZR_ABAP_BTP_GROCER
  association [1..1] to ZR_ABAP_BTP_GROCER as _BaseEntity on $projection.ID = _BaseEntity.ID
{
  key ID,
  @Search.defaultSearchElement: true
  Product,
  @Search.defaultSearchElement: true
  Category,
  @Search.defaultSearchElement: true
  Brand,
  @Semantics: {
    amount.currencyCode: 'Currency'
  }
  Price,
  @Consumption: {
    valueHelpDefinition: [ {
      entity.element: 'Currency', 
      entity.name: 'I_CurrencyStdVH', 
      useForValidation: true
    } ]
  }
  Currency,
  Quantity,
  Purchasedate,
  Expirationdate,
  Expired,
  Rating,
  Note,
  @Semantics: {
    user.createdBy: true
  }
  Createdby,
  Createdat,
  @Semantics: {
    user.lastChangedBy: true
  }
  Lastchangedby,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  Lastchangedat,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  Locallastchanged,
  _BaseEntity
}
