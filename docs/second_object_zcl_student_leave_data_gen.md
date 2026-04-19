# Second Object: `ZCL_STUDENT_LEAVE_DATA_GEN`

## Purpose

Create one executable ABAP class that inserts five sample records into the active table `ZSTUDENT_LEAVE`.

This object is only for sample data. Do not create RAP, CDS, behavior, service definition, or service binding objects yet.

## Create In Eclipse ADT

1. Open Eclipse ADT.
2. Expand your ABAP Cloud project.
3. Right-click package `ZCAPSTONE_ABAP`.
4. Choose `New > ABAP Class`.
5. Fill these values:
   - Name: `ZCL_STUDENT_LEAVE_DATA_GEN`
   - Description: `Generate sample student leave data`
   - Package: `ZCAPSTONE_ABAP`
6. Click `Next`.
7. Select or create a transport request if ADT asks.
8. Click `Finish`.
9. Replace the generated class source with the contents of `../objects/ZCL_STUDENT_LEAVE_DATA_GEN.class.abap`.
10. Save with `Ctrl + S`.
11. Activate with `Ctrl + F3`.

## Run In Eclipse ADT

1. Open class `ZCL_STUDENT_LEAVE_DATA_GEN`.
2. Right-click inside the class editor.
3. Choose `Run As > ABAP Application (Console)`.
4. Check the console output.
5. Expected output:

```text
Inserted 5 sample leave requests into ZSTUDENT_LEAVE.
```

## Sample Records Inserted

| Request ID | Student ID | Student Name | Leave Type | From Date | To Date | Status |
|---|---|---|---|---|---|---|
| `REQ0000001` | `STU001` | `Aarav Sharma` | `Sick` | `2026-04-21` | `2026-04-22` | `PENDING` |
| `REQ0000002` | `STU002` | `Meera Iyer` | `Personal` | `2026-04-23` | `2026-04-23` | `APPROVED` |
| `REQ0000003` | `STU003` | `Rahul Verma` | `Medical` | `2026-04-24` | `2026-04-26` | `PENDING` |
| `REQ0000004` | `STU004` | `Ananya Rao` | `Emergency` | `2026-04-27` | `2026-04-27` | `REJECTED` |
| `REQ0000005` | `STU005` | `Kabir Singh` | `Event` | `2026-04-28` | `2026-04-29` | `APPROVED` |

## Beginner Notes

- The class implements `IF_OO_ADT_CLASSRUN`, which makes it runnable from ADT.
- The class deletes only the five sample `REQUEST_ID` values before inserting them.
- This makes the class safe to run multiple times without duplicate-key errors.
- The `CLIENT` field is not manually filled; Open SQL handles the current client.
- `COMMIT WORK` saves the inserted rows.

## Activation Mistakes To Avoid

- Do not rename the class or interface method.
- Keep `INTERFACES if_oo_adt_classrun` in the public section.
- Keep the method name exactly `if_oo_adt_classrun~main`.
- Do not add `client` values manually to the sample records.
- Do not use date format `21-04-2026`; use internal date format `20260421`.
- Do not run the class before activating table `ZSTUDENT_LEAVE`.
- Do not create RAP objects in this step.
