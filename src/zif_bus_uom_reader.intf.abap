" Adapted from business-api (MIT). See LICENSES-THIRD-PARTY.txt.
INTERFACE zif_bus_uom_reader PUBLIC.
  TYPES: BEGIN OF ty_s_marm,
           matnr TYPE c LENGTH 40,
           meinh TYPE c LENGTH 3,
           umrez TYPE p LENGTH 3 DECIMALS 0,
           umren TYPE p LENGTH 3 DECIMALS 0,
         END OF ty_s_marm,
         ty_t_marm TYPE STANDARD TABLE OF ty_s_marm WITH DEFAULT KEY.
  TYPES ty_r_matnr TYPE RANGE OF ty_s_marm-matnr.

  METHODS read_units
    IMPORTING
      it_matnr    TYPE ty_r_matnr
      iv_meinh    TYPE clike OPTIONAL
    EXPORTING
      et_marm     TYPE ty_t_marm
      ev_is_error TYPE abap_bool.
ENDINTERFACE.
