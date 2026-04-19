# Project Structure

This repository contains the local export and documentation for the SAP BTP ABAP Trial capstone project `ZCAPSTONE_ABAP`.

## Root Files

| Path | Purpose |
|---|---|
| `README.md` | Main project overview for GitHub and capstone review. |
| `PROJECT_STRUCTURE.md` | Explains the repository folders and important ABAP objects/files. |
| `.gitignore` | Keeps generated archives, credentials, logs, temp files, editor caches, and local ADT connection metadata out of Git. |

## Source Folders

| Path | Purpose |
|---|---|
| `objects/` | Clean ABAP source snippets for the first manually documented objects. |
| `objects/ZSTUDENT_LEAVE.table.abap` | Source for the custom database table `ZSTUDENT_LEAVE`. |
| `objects/ZCL_STUDENT_LEAVE_DATA_GEN.class.abap` | Source for the executable sample data generator class. |
| `ZCAPSTONE_ABAP/TRL_EN_1/.adt/` | Eclipse ADT local export containing ABAP repository object metadata/source files from the trial system. |

## Documentation Folders

| Path | Purpose |
|---|---|
| `docs/project_spec.md` | Original project specification and constraints. |
| `docs/progress_log.md` | Chronological progress notes for the created objects. |
| `docs/first_object_zstudent_leave.md` | ADT creation notes for the table object. |
| `docs/second_object_zcl_student_leave_data_gen.md` | ADT creation and execution notes for the sample data generator class. |
| `docs/trial_limitations.md` | Documents the SAP BTP ABAP Trial OData V4 publishing/preview limitation. |
| `docs/screenshots/` | Screenshots captured during project development. |

## Important ABAP Objects

| Object | Where It Appears Locally | Description |
|---|---|---|
| `ZSTUDENT_LEAVE` | `objects/ZSTUDENT_LEAVE.table.abap` and ADT export under `ZCAPSTONE_ABAP/` | Main transparent table for student leave requests. |
| `ZSTUDENT_LEAVE_D` | ADT export under `ZCAPSTONE_ABAP/` | Draft table generated for RAP draft persistence. |
| `ZCL_STUDENT_LEAVE_DATA_GEN` | `objects/ZCL_STUDENT_LEAVE_DATA_GEN.class.abap` and ADT export under `ZCAPSTONE_ABAP/` | Executable class that inserts five sample leave requests. |
| `ZR_STUDENT_LEAVE` | Referenced by generated behavior pool metadata in the ADT export | RAP root/interface object for the leave request model. |
| `ZC_STUDENT_LEAVE` | Referenced by generated behavior pool metadata in the ADT export | RAP projection/consumption object for service exposure. |
| `ZBP_R_STUDENT_LEAVE` | ADT export under `ZCAPSTONE_ABAP/TRL_EN_1/.adt/classlib/classes/zbp_r_student_leave/` | Behavior pool for `ZR_STUDENT_LEAVE`. |
| `ZBP_C_STUDENT_LEAVE` | ADT export under `ZCAPSTONE_ABAP/TRL_EN_1/.adt/classlib/classes/zbp_c_student_leave/` | Behavior pool for `ZC_STUDENT_LEAVE`. |
| `ZUI_STUDENT_LEAVE_O4` | ADT export under `ZCAPSTONE_ABAP/TRL_EN_1/.adt/wbobj/businessservices/bindings/zui_student_leave_o4/` | Generated OData V4 service binding/service metadata. |

## Git Hygiene

The ADT export includes local workspace files such as destination properties and Eclipse settings. These are intentionally ignored because they can contain system URLs, user IDs, local paths, or editor state that should not be published in a public repository.

The ADT export also contained a local `ZCL_CAPSTONE_TEST` hello-world smoke-test class and the shared trial-system `ZLOCAL` package listing. These are ignored because they are not part of the `ZCAPSTONE_ABAP` capstone deliverable.

The capstone ABAP source and documentation remain available through `objects/`, `ZCAPSTONE_ABAP/`, and `docs/`.
