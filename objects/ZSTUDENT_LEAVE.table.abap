@EndUserText.label : 'Student Leave Requests'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zstudent_leave {

  key client     : abap.clnt not null;
  key request_id : abap.char(10) not null;

  student_id            : abap.char(10);
  student_name          : abap.char(60);
  leave_type            : abap.char(20);
  from_date             : abap.dats;
  to_date               : abap.dats;
  reason                : abap.char(255);
  status                : abap.char(10);
  created_by            : abp_creation_user;
  created_at            : abp_creation_tstmpl;
  last_changed_by       : abp_lastchange_user;
  last_changed_at       : abp_lastchange_tstmpl;
  local_last_changed_at : abp_locinst_lastchange_tstmpl;

}
