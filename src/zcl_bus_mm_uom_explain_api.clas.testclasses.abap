CLASS ltcl_mapping DEFINITION FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS read_slice FOR TESTING.
    METHODS map_rows FOR TESTING.
ENDCLASS.
CLASS ltcl_mapping IMPLEMENTATION.
  METHOD read_slice.
    DATA reader TYPE REF TO zcl_bus_uom_memory.
    DATA r TYPE zcl_bus_mm_uom_explain=>ty_result.
    CREATE OBJECT reader.
    DATA unit TYPE zif_bus_uom_reader=>ty_s_marm.
    unit-matnr = 'A'.
    unit-meinh = 'EA'.
    unit-umrez = 1.
    unit-umren = 1.
    APPEND unit TO reader->t_marm.
    unit-meinh = 'BOX'.
    unit-umrez = 12.
    APPEND unit TO reader->t_marm.
    unit-matnr = 'B'.
    APPEND unit TO reader->t_marm.
    r = zcl_bus_mm_uom_explain_api=>read( reader = reader material = 'A' source = 'BOX' target = 'EA' quantity = 2 ).
    cl_abap_unit_assert=>assert_initial( r-error ).
    cl_abap_unit_assert=>assert_equals( act = r-converted exp = 24 ).
    r = zcl_bus_mm_uom_explain_api=>read( reader = reader material = 'B' source = 'BOX' target = 'EA' quantity = 2 ).
    cl_abap_unit_assert=>assert_not_initial( r-error ).
  ENDMETHOD.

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
