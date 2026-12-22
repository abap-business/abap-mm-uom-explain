" Adapted from business-api (MIT). See LICENSES-THIRD-PARTY.txt.
CLASS zcl_bus_uom_memory DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_bus_uom_reader.
    DATA t_marm TYPE zif_bus_uom_reader=>ty_t_marm.
ENDCLASS.

CLASS zcl_bus_uom_memory IMPLEMENTATION.
  METHOD zif_bus_uom_reader~read_units.
    DATA ls_marm TYPE zif_bus_uom_reader=>ty_s_marm.
    DATA lv_meinh TYPE c LENGTH 3.
    lv_meinh = iv_meinh.
    CONDENSE lv_meinh.
    TRANSLATE lv_meinh TO UPPER CASE.
    CLEAR: et_marm, ev_is_error.
    LOOP AT t_marm INTO ls_marm.
      IF ls_marm-matnr NOT IN it_matnr
          OR ( lv_meinh IS NOT INITIAL AND ls_marm-meinh <> lv_meinh ).
        CONTINUE.
      ENDIF.
      INSERT ls_marm INTO TABLE et_marm.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
