# Release readiness and growth checklist

## Internationalization
- Inventory operator labels, property names, enum labels, tooltips, reports and dynamic messages.
- Use Blender's translation API; preserve RNA identifiers, enum values and stored properties.
- Verify English and Simplified Chinese UI, language switching, registration and unregistration.
- Do not advertise native English UI until tested.

## Performance benchmark protocol
Use synthetic meshes, not confidential client data. Record Blender version, OS, CPU, RAM, mesh vertices/faces, topology and scene units. Test approximately 1M, 5M and 10M faces where memory permits. Record actual counts.

For each size, run one warm-up and five measured repetitions. Report median and range for measurement and resizing separately, peak process memory, target circumference error, and vertex/edge/face counts before and after. Record failures and timeouts rather than omitting them. Test arbitrary sections, open sections and connected falloff.

No benchmark results are claimed yet.

## Release gate
- Run existing packaging and Blender regression tests.
- Verify clean installation, upgrade, uninstall, undo and unit handling.
- Verify archive contents, license, checksums and manifest where applicable.
- Review Blender Extensions submission requirements before publishing.
- Record actual supported versions and known limitations.

## Discoverability
- Add descriptive repository summary and relevant topics in GitHub settings.
- Capture a real short workflow demonstration with a non-sensitive sample mesh.
- Track GitHub traffic, release downloads, stars and issue feedback weekly; distinguish exposure from conversion.
- Compare against alternative Blender workflows using the same sample mesh and task.
