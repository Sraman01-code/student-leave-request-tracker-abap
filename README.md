# Student Leave Request Tracker

SAP BTP ABAP Trial capstone project for managing student leave requests with a small RAP-based backend model.

## Project Objective

The objective of this capstone project is to build a simple student leave request tracker in SAP BTP ABAP Environment. The project demonstrates custom table creation, sample data generation, RAP object generation, and OData V4 service binding setup for a student leave request use case.

## Current Status

- Backend ABAP objects were created successfully in Eclipse ADT.
- Sample data insertion worked through an executable ABAP class.
- RAP objects and the OData V4 service binding were generated.
- Fiori preview/service discovery on the SAP BTP ABAP Trial system encountered backend publishing/memory-related issues, so the project does not claim a completed working Fiori preview.

## Tech Stack

- SAP BTP ABAP Trial
- ABAP Cloud / ABAP for Cloud Development
- Eclipse ADT
- RESTful ABAP Programming Model (RAP)
- Core Data Services (CDS)
- OData V4 service binding

## Package

```text
ZCAPSTONE_ABAP
```

## Created ABAP Objects

| Object | Type / Role | Purpose |
|---|---|---|
| `ZSTUDENT_LEAVE` | Database table | Stores student leave request records. |
| `ZSTUDENT_LEAVE_D` | Draft database table | Draft persistence table generated for RAP draft handling. |
| `ZCL_STUDENT_LEAVE_DATA_GEN` | Executable ABAP class | Inserts sample leave request data into `ZSTUDENT_LEAVE`. |
| `ZR_STUDENT_LEAVE` | RAP root/interface object | Root RAP object generated for the leave request model. |
| `ZC_STUDENT_LEAVE` | RAP projection/consumption object | Projection object generated for service exposure. |
| `ZBP_R_STUDENT_LEAVE` | Behavior pool | Behavior pool for `ZR_STUDENT_LEAVE`. |
| `ZBP_C_STUDENT_LEAVE` | Behavior pool | Behavior pool for `ZC_STUDENT_LEAVE`. |
| `ZUI_STUDENT_LEAVE_O4` | OData V4 service definition/binding | Service object generated for OData V4 exposure. |

## Sample Data

Sample data was inserted by running `ZCL_STUDENT_LEAVE_DATA_GEN` in Eclipse ADT as an ABAP Application. The class prepares five leave request rows, clears those same sample request IDs first to avoid duplicate-key errors on rerun, inserts the rows into `ZSTUDENT_LEAVE`, commits the work, and writes the inserted row count to the ADT console.

The sample request statuses include:

- `PENDING`
- `APPROVED`
- `REJECTED`

## Repository Layout

```text
.
+-- objects/
|   +-- ZSTUDENT_LEAVE.table.abap
|   +-- ZCL_STUDENT_LEAVE_DATA_GEN.class.abap
+-- ZCAPSTONE_ABAP/
|   +-- TRL_EN_1/
|       +-- .adt/
+-- docs/
|   +-- screenshots/
|   +-- first_object_zstudent_leave.md
|   +-- second_object_zcl_student_leave_data_gen.md
|   +-- progress_log.md
|   +-- project_spec.md
|   +-- trial_limitations.md
+-- PROJECT_STRUCTURE.md
+-- .gitignore
+-- README.md
```

## Important Limitation

The backend development reached object creation, activation, sample data insertion, RAP generation, and service binding generation. During trial-system validation, Fiori preview/service discovery for the OData V4 endpoint hit backend publishing/memory-related issues in the SAP BTP ABAP Trial environment. This repository documents that limitation instead of presenting the preview as fully completed.

## Notes For Review

- Review `PROJECT_STRUCTURE.md` for a file-by-file explanation.
- Review `docs/trial_limitations.md` before submission so the known trial-system issue is stated consistently.
- The `.gitignore` is configured to avoid committing archives, service key JSON files, credentials, logs, temp files, editor caches, and local ADT connection metadata.
