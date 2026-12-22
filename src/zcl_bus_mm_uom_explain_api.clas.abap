CLASS zcl_bus_mm_uom_explain_api DEFINITION PUBLIC FINAL CREATE PRIVATE.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_unit_row,
             matnr TYPE string,
             meinh TYPE string,
             umrez TYPE i,
             umren TYPE i,
           END OF ty_unit_row,
           ty_units TYPE STANDARD TABLE OF ty_unit_row WITH DEFAULT KEY.
    CLASS-METHODS from_units
      IMPORTING units TYPE ty_units material TYPE string
                source TYPE string target TYPE string
                quantity TYPE zcl_bus_mm_uom_explain=>ty_quantity places TYPE i DEFAULT 3
      RETURNING VALUE(result) TYPE zcl_bus_mm_uom_explain=>ty_result.
ENDCLASS.

CLASS zcl_bus_mm_uom_explain_api IMPLEMENTATION.
  METHOD from_units.
    DATA row TYPE ty_unit_row.
    DATA src TYPE zcl_bus_mm_uom_explain=>ty_unit.
    DATA dst TYPE zcl_bus_mm_uom_explain=>ty_unit.
    IF material IS INITIAL OR source IS INITIAL OR target IS INITIAL.
      result-error = 'Supply material and both units.'.
      RETURN.
    ENDIF.
    LOOP AT units INTO row WHERE matnr = material.
      IF row-meinh = source.
        IF src-code IS NOT INITIAL.
          result-error = 'Duplicate source unit.'.
          RETURN.
        ENDIF.
        src-code = source.
        src-numerator = row-umrez.
        src-denominator = row-umren.
      ENDIF.
      IF row-meinh = target.
        IF dst-code IS NOT INITIAL.
          result-error = 'Duplicate target unit.'.
          RETURN.
        ENDIF.
        dst-code = target.
        dst-numerator = row-umrez.
        dst-denominator = row-umren.
      ENDIF.
    ENDLOOP.
    IF src-code IS INITIAL OR dst-code IS INITIAL.
      result-error = 'Missing material unit.'.
      RETURN.
    ENDIF.
    result = zcl_bus_mm_uom_explain=>convert( quantity = quantity places = places source = src target = dst ).
  ENDMETHOD.
ENDCLASS.
