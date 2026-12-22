CLASS ltcl_mapping DEFINITION FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS map_rows FOR TESTING.
ENDCLASS.
CLASS ltcl_mapping IMPLEMENTATION.
  METHOD map_rows.
    DATA units TYPE zcl_bus_mm_uom_explain_api=>ty_units.
    DATA row TYPE zcl_bus_mm_uom_explain_api=>ty_unit_row.
    DATA r TYPE zcl_bus_mm_uom_explain=>ty_result.
    row-matnr = 'A'.
    row-meinh = 'EA'.
    row-umrez = 1.
    row-umren = 1.
    APPEND row TO units.
    row-meinh = 'BOX'.
    row-umrez = 12.
    APPEND row TO units.
    r = zcl_bus_mm_uom_explain_api=>from_units( units = units material = 'A' source = 'BOX' target = 'EA' quantity = 2 ).
    cl_abap_unit_assert=>assert_equals( act = r-converted exp = 24 ).
    APPEND row TO units.
    r = zcl_bus_mm_uom_explain_api=>from_units( units = units material = 'A' source = 'BOX' target = 'EA' quantity = 2 ).
    cl_abap_unit_assert=>assert_not_initial( r-error ).
  ENDMETHOD.
ENDCLASS.
