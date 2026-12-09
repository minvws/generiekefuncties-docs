# Temporary local template

Since IG Publisher 3.0.10 (9 December 2026), the HL7 ci-build requires the content security policy as the first element in `<head>` and rejects event handlers (`on*` attributes). The base template `fhir2.base.template` does not do this yet. This template extends it with the fixed files from its branch [`2026-12-gg-fixes`](https://github.com/HL7/ig-template-base2/tree/2026-12-gg-fixes):

- `content/searchform.html`: the content security policy;
- `includes/fragment-resourceTable.html` and `includes/fragment-pageTable.html`: `data-fhir-action="toggle-changes"` instead of `onchange`.

Remove this folder, set `template = fhir2.base.template#current` in `ig.ini` again, and remove the `local-template` volume from the `Makefile`, once that branch is merged into the template's `main` branch.
