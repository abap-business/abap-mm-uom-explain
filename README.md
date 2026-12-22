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

## Read through the local business-api subset

The repository includes its own `zif_bus_uom_reader` and `zcl_bus_uom_memory`.
No other API repository, credentials or private downloads are needed.
The [executable reader test](src/zcl_bus_mm_uom_explain_api.clas.testclasses.abap)
uses the in-memory implementation and sample records.

The selected `read_units` method supplies MARM ratios. Both unit records
must be present. Pass internal material and unit codes.

```abap
DATA(result) = zcl_bus_mm_uom_explain_api=>read(
  reader = reader material = '000000000000001234'
  source = 'BOX' target = 'EA' quantity = 2 ).
```

`from_units` remains available for preloaded rows.

## Standard ABAP integration

The [optional reader](standard/zcl_bus_uom_standard.clas.abap) is outside the abapGit
source folder. Import the class and its XML separately on Standard ABAP 7.50+
and implement `authorized` in a local subclass using your business access
policy. Pass an instance as `reader` above. The implementation accepts
one exact key per filter and refuses access unless explicitly authorized.
The browser app uses manual sample data and never connects to this reader.
The SQL and business authorizations need verification on your SAP release.
For Cloud, supply a reader backed by released APIs for your system.

## Maintenance

[Source revision and selection](.github/business-api.json) · [MIT notice](LICENSES-THIRD-PARTY.txt)

The local contract retains the selected typed fields, relevant range filters
and error flag. The memory implementation takes caller-provided fixture rows.
Generic selection options, global fixture data and the BAPI message table
are omitted. This is a reduced interface with project-specific names.

Run `npm ci` and `npm test` with Node.js 22 for core lint (Standard, Cloud,
7.02), optional reader syntax checks and transpiled unit tests. The syntax
checks do not validate the system DDIC. Maintainers with a local upstream
checkout can run `python3 scripts/vendor.py /path/to/business-api --check`
to verify the pinned subset. To update, review the new commit, change the
manifest, run without `--check` and inspect the generated diff before testing.
