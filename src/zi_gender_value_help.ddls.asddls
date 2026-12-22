@EndUserText.label: 'GenderValue Help'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_06_GENDER_VALUE_HELP'
define custom entity ZI_GENDER_VALUE_HELP

{
  key GenderCode : abap.char(1);
  GenderText : abap.char(20);
  
}
