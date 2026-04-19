2026-04-18

- Added local source artifact for first ABAP object: `objects/ZSTUDENT_LEAVE.table.abap`.
- Added ADT implementation guide: `first_object_zstudent_leave.md`.
- At this initial step, no RAP, CDS, behavior, service definition, or service binding objects had been generated yet.
- Added local source artifact for second ABAP object: `objects/ZCL_STUDENT_LEAVE_DATA_GEN.class.abap`.
- Added ADT creation and run guide: `second_object_zcl_student_leave_data_gen.md`.
- The data generator inserts five sample rows and clears the same sample request IDs first to avoid duplicate-key errors on rerun.

2026-04-19

- RAP objects and OData V4 service binding were generated in Eclipse ADT for package `ZCAPSTONE_ABAP`.
- Exported ADT project content was preserved under `ZCAPSTONE_ABAP/`.
- Fiori preview/service discovery on the SAP BTP ABAP Trial environment encountered backend publishing/memory-related issues, so the repository does not claim a completed working preview.
