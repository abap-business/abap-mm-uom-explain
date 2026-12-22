CLASS zcl_bus_uom_standard DEFINITION PUBLIC ABSTRACT CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_bus_uom_reader.
  PROTECTED SECTION.
    " Implement the business authorization check for the current user.
    METHODS authorized ABSTRACT
      IMPORTING material TYPE string
      RETURNING VALUE(allowed) TYPE abap_bool.
ENDCLASS.

CLASS zcl_bus_uom_standard IMPLEMENTATION.
  METHOD zif_bus_uom_reader~read_units.
    DATA matnr_key LIKE LINE OF it_matnr.
    DATA unit TYPE c LENGTH 3.
    CLEAR et_marm.
    ev_is_error = abap_true.
    CHECK lines( it_matnr ) = 1.
    READ TABLE it_matnr INDEX 1 INTO matnr_key.
    CHECK matnr_key-sign = 'I' AND matnr_key-option = 'EQ' AND matnr_key-low IS NOT INITIAL.
    CHECK authorized( CONV string( matnr_key-low ) ) = abap_true.
    CHECK strlen( iv_meinh ) <= 3.
    unit = iv_meinh.
    CONDENSE unit.
    TRANSLATE unit TO UPPER CASE.
    TRY.
        SELECT matnr, meinh, umrez, umren FROM marm
          WHERE matnr = @matnr_key-low
          INTO CORRESPONDING FIELDS OF TABLE @et_marm.
        IF unit IS NOT INITIAL.
          DELETE et_marm WHERE meinh <> unit.
        ENDIF.
        ev_is_error = abap_false.
      CATCH cx_sy_open_sql_db.
        CLEAR et_marm.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
