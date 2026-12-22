# abap-mm-uom-explain

Trace a quantity through material-specific ratios and rounding.

**[Try the Unit Conversion Explorer in your browser](https://abap-business.github.io/app-mm-uom-explorer/)** with editable sample data.
The [abap2UI5 app](https://github.com/abap-business/app-mm-uom-explorer) runs separately from the library.

## Use in ABAP

Install this repository with abapGit. The core in `src/` has no application dependencies.
See the [executable examples](src/zcl_bus_mm_uom_explain.clas.testclasses.abap) for input types and assertions.
Always check `result-error` before consuming a result.

Each ratio gives base units per alternative unit for one material.
Multiply by the source ratio and divide by the target ratio. The two intermediate
values are displayed to six decimals. Only the final conversion rounds to
the selected precision (0–3 places, nearest with ties away from zero).

```abap
DATA(result) = zcl_bus_mm_uom_explain=>convert(
  quantity = 25 places = 2
  source = VALUE #( code = 'EA' numerator = 1 denominator = 1 )
  target = VALUE #( code = 'BOX' numerator = 12 denominator = 1 ) ).
```

25 pieces give 2.08 boxes. Input has three decimals and absolute value up to
999999. Ratio terms are positive integers up to 99999. The scaled numerator
must fit the browser's safe integer range. The precision is explicit, independent
of transaction-specific customizing.

## Mapping SAP data

Pass authorized material unit records to `zcl_bus_mm_uom_explain_api=>from_units`.
Map MATNR, MEINH, UMREZ and UMREN from your data provider into `ty_units`.
Use consistent internal keys. Missing or duplicate requested units produce an error.

The library accepts caller-provided data. It does not read SAP tables or perform
authorization checks. Verify the mapping on your SAP release before use.
See the [mapping test](src/zcl_bus_mm_uom_explain_api.clas.testclasses.abap).

## Checks

With Node.js 22, run `npm ci` and `npm test`. CI runs abaplint on the core
with Standard, Cloud and 7.02 settings and executes transpiled ABAP Unit tests.
These checks do not certify an SAP release.
