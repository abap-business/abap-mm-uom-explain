CLASS zcl_bus_mm_uom_explain_api DEFINITION PUBLIC FINAL CREATE PRIVATE.
  PUBLIC SECTION.
    CLASS-METHODS read
      IMPORTING
        api TYPE REF TO zabaputil_if_bus_mm_mat
        material TYPE string
        source TYPE string
        target TYPE string
        quantity TYPE zcl_bus_mm_uom_explain=>ty_quantity
        places TYPE i DEFAULT 3
      RETURNING VALUE(result) TYPE zcl_bus_mm_uom_explain=>ty_result.
ENDCLASS.

CLASS zcl_bus_mm_uom_explain_api IMPLEMENTATION.
  METHOD read.
    " Caller supplies an authorized reader and internal SAP keys.
    TYPES ty_key TYPE c LENGTH 40.
    DATA keys TYPE RANGE OF ty_key.
    IF api IS NOT BOUND OR material IS INITIAL OR strlen( material ) > 40
       OR source IS INITIAL OR target IS INITIAL OR strlen( source ) > 3 OR strlen( target ) > 3.
      result-error = 'Supply a material, internal units and an authorized reader.'.
      RETURN.
    ENDIF.
    keys = VALUE #( ( sign = 'I' option = 'EQ' low = material ) ).
    api->read_units( EXPORTING it_matnr = keys
                     IMPORTING et_marm = DATA(units) ev_is_error = DATA(failed) ).
    IF failed = abap_true.
      result-error = 'Could not read the material units.'.
      RETURN.
    ENDIF.
    READ TABLE units WITH KEY matnr = material meinh = source INTO DATA(src).
    IF sy-subrc <> 0.
      result-error = 'Source unit missing.'.
      RETURN.
    ENDIF.
    READ TABLE units WITH KEY matnr = material meinh = target INTO DATA(dst).
    IF sy-subrc <> 0.
      result-error = 'Target unit missing.'.
      RETURN.
    ENDIF.
    result = zcl_bus_mm_uom_explain=>convert(
      quantity = quantity places = places
      source = VALUE #( code = src-meinh numerator = src-umrez denominator = src-umren )
      target = VALUE #( code = dst-meinh numerator = dst-umrez denominator = dst-umren ) ).
  ENDMETHOD.
ENDCLASS.
