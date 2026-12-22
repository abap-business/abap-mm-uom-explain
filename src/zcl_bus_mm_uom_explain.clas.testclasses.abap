CLASS ltcl_logic DEFINITION FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS boxes FOR TESTING.
    METHODS fractions FOR TESTING.
ENDCLASS.

CLASS ltcl_logic IMPLEMENTATION.
  METHOD boxes.
    DATA src TYPE zcl_bus_mm_uom_explain=>ty_unit.
    DATA dst TYPE zcl_bus_mm_uom_explain=>ty_unit.
    DATA r TYPE zcl_bus_mm_uom_explain=>ty_result.
    src-code = 'EA'.
    src-numerator = 1.
    src-denominator = 1.
    dst = src.
    dst-code = 'BOX'.
    dst-numerator = 12.
    r = zcl_bus_mm_uom_explain=>convert( quantity = 25 source = src target = dst places = 2 ).
    cl_abap_unit_assert=>assert_equals( act = r-converted exp = '2.08' ).
    r = zcl_bus_mm_uom_explain=>convert( quantity = -6 source = src target = dst places = 0 ).
    cl_abap_unit_assert=>assert_equals( act = r-converted exp = -1 ).
    r = zcl_bus_mm_uom_explain=>convert( quantity = 3 source = dst target = src ).
    cl_abap_unit_assert=>assert_equals( act = r-converted exp = 36 ).
  ENDMETHOD.
  METHOD fractions.
    DATA src TYPE zcl_bus_mm_uom_explain=>ty_unit.
    DATA dst TYPE zcl_bus_mm_uom_explain=>ty_unit.
    DATA r TYPE zcl_bus_mm_uom_explain=>ty_result.
    src-code = 'A'.
    src-numerator = 1.
    src-denominator = 3.
    dst = src.
    dst-code = 'B'.
    dst-denominator = 2.
    r = zcl_bus_mm_uom_explain=>convert( quantity = 1 source = src target = dst ).
    cl_abap_unit_assert=>assert_equals( act = r-converted exp = '0.667' ).
    dst-denominator = 0.
    r = zcl_bus_mm_uom_explain=>convert( quantity = 1 source = src target = dst ).
    cl_abap_unit_assert=>assert_not_initial( r-error ).
  ENDMETHOD.
ENDCLASS.
