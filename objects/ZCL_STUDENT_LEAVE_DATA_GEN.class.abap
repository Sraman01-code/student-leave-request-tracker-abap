CLASS zcl_student_leave_data_gen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.


CLASS zcl_student_leave_data_gen IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lt_leave_requests TYPE STANDARD TABLE OF zstudent_leave WITH EMPTY KEY.

    lt_leave_requests = VALUE #(
      ( request_id   = 'REQ0000001'
        student_id   = 'STU001'
        student_name = 'Aarav Sharma'
        leave_type   = 'Sick'
        from_date    = '20260421'
        to_date      = '20260422'
        reason       = 'Fever and doctor visit'
        status       = 'PENDING' )
      ( request_id   = 'REQ0000002'
        student_id   = 'STU002'
        student_name = 'Meera Iyer'
        leave_type   = 'Personal'
        from_date    = '20260423'
        to_date      = '20260423'
        reason       = 'Family function'
        status       = 'APPROVED' )
      ( request_id   = 'REQ0000003'
        student_id   = 'STU003'
        student_name = 'Rahul Verma'
        leave_type   = 'Medical'
        from_date    = '20260424'
        to_date      = '20260426'
        reason       = 'Medical checkup'
        status       = 'PENDING' )
      ( request_id   = 'REQ0000004'
        student_id   = 'STU004'
        student_name = 'Ananya Rao'
        leave_type   = 'Emergency'
        from_date    = '20260427'
        to_date      = '20260427'
        reason       = 'Urgent travel'
        status       = 'REJECTED' )
      ( request_id   = 'REQ0000005'
        student_id   = 'STU005'
        student_name = 'Kabir Singh'
        leave_type   = 'Event'
        from_date    = '20260428'
        to_date      = '20260429'
        reason       = 'College sports event'
        status       = 'APPROVED' )
    ).

    DELETE FROM zstudent_leave
      WHERE request_id = 'REQ0000001'
         OR request_id = 'REQ0000002'
         OR request_id = 'REQ0000003'
         OR request_id = 'REQ0000004'
         OR request_id = 'REQ0000005'.

    INSERT zstudent_leave FROM TABLE @lt_leave_requests.
    DATA(inserted_count) = sy-dbcnt.

    COMMIT WORK.

    out->write( |Inserted { inserted_count } sample leave requests into ZSTUDENT_LEAVE.| ).
  ENDMETHOD.
ENDCLASS.
