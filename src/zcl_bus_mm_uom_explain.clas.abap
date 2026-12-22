CLASS zcl_bus_mm_uom_explain DEFINITION PUBLIC FINAL CREATE PRIVATE.
  PUBLIC SECTION.
    TYPES ty_quantity TYPE p LENGTH 10 DECIMALS 3.
    TYPES: BEGIN OF ty_unit,
             code TYPE string,
             numerator TYPE i,
             denominator TYPE i,
           END OF ty_unit,
           BEGIN OF ty_result,
             base_quantity TYPE p LENGTH 13 DECIMALS 6,
             before_rounding TYPE p LENGTH 15 DECIMALS 6,
             converted TYPE ty_quantity,
             error TYPE string,
             source TYPE ty_unit,
             target TYPE ty_unit,
           END OF ty_result.
    CLASS-METHODS convert IMPORTING quantity TYPE ty_quantity source TYPE ty_unit
                                   target TYPE ty_unit places TYPE i DEFAULT 3
                         RETURNING VALUE(result) TYPE ty_result.
ENDCLASS.

CLASS zcl_bus_mm_uom_explain IMPLEMENTATION.
  METHOD convert.
    DATA scale TYPE i.
    DATA ratio TYPE p LENGTH 8 DECIMALS 0.
    CONSTANTS limit TYPE p LENGTH 10 DECIMALS 0 VALUE '9007199254740991'.
    DATA dividend TYPE p LENGTH 16 DECIMALS 0.
    DATA divisor TYPE p LENGTH 16 DECIMALS 0.
    DATA whole TYPE p LENGTH 16 DECIMALS 0.
    IF source-code IS INITIAL OR target-code IS INITIAL OR places < 0 OR places > 3.
      result-error = 'Supply two units and a precision of 0 to 3.'.
      RETURN.
    ENDIF.
    IF source-numerator NOT BETWEEN 1 AND 99999 OR source-denominator NOT BETWEEN 1 AND 99999
       OR target-numerator NOT BETWEEN 1 AND 99999 OR target-denominator NOT BETWEEN 1 AND 99999.
      result-error = 'Ratio terms must be integers between 1 and 99999.'.
      RETURN.
    ENDIF.
    ratio = source-numerator * target-denominator.
    IF source-code = target-code AND ratio <> target-numerator * source-denominator.
      result-error = 'The same unit cannot have conflicting ratios.'.
      RETURN.
    ENDIF.
    IF abs( quantity ) > 999999.
      result-error = 'Quantity exceeds 999999.'.
      RETURN.
    ENDIF.
    result-source = source.
    result-target = target.
    scale = 1.
    DO places TIMES.
      scale = scale * 10.
    ENDDO.
    " Each ratio expresses base units per unit. Never round the intermediate base quantity.
    dividend = abs( quantity ) * 1000 * source-numerator * target-denominator.
    divisor = 1000 * source-denominator * target-numerator.
    IF dividend > limit DIV scale.
      result-error = 'Conversion exceeds the portable integer range.'.
      RETURN.
    ENDIF.
    result-base_quantity = quantity * source-numerator / source-denominator.
    result-before_rounding = dividend / divisor.
    dividend = dividend * scale.
    whole = dividend DIV divisor.
    IF ( dividend MOD divisor ) * 2 >= divisor.
      whole = whole + 1.
    ENDIF.
    result-converted = whole / scale.
    IF quantity < 0.
      result-before_rounding = 0 - result-before_rounding.
      result-converted = 0 - result-converted.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
