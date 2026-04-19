# First Object: `ZSTUDENT_LEAVE`

## Create In Eclipse ADT

1. Open Eclipse ADT.
2. Expand your ABAP Cloud project.
3. Right-click package `ZCAPSTONE_ABAP`.
4. Choose `New > Other ABAP Repository Object`.
5. Search for `Database Table`.
6. Select `Dictionary > Database Table`.
7. Click `Next`.
8. Fill these values:
   - Name: `ZSTUDENT_LEAVE`
   - Description: `Student Leave Requests`
   - Package: `ZCAPSTONE_ABAP`
9. Click `Next`.
10. Select or create a transport request if ADT asks.
11. Click `Finish`.
12. Replace the generated table source with the contents of `../objects/ZSTUDENT_LEAVE.table.abap`.
13. Save with `Ctrl + S`.
14. Activate with `Ctrl + F3`.

## Technical Settings

- Object type: Database Table
- Table category: Transparent Table
- Delivery class: `#A`
- Data maintenance: `#RESTRICTED`
- Enhancement category: `#NOT_EXTENSIBLE`
- Language version: ABAP for Cloud Development

## Fields

| Field | Key | Data Type | Purpose |
|---|---:|---|---|
| `CLIENT` | Yes | `abap.clnt` | SAP client field; must be first |
| `REQUEST_ID` | Yes | `abap.char(10)` | Unique leave request ID |
| `STUDENT_ID` | No | `abap.char(10)` | Student roll number or ID |
| `STUDENT_NAME` | No | `abap.char(60)` | Student full name |
| `LEAVE_TYPE` | No | `abap.char(20)` | Type of leave |
| `FROM_DATE` | No | `abap.dats` | Leave start date |
| `TO_DATE` | No | `abap.dats` | Leave end date |
| `REASON` | No | `abap.char(255)` | Reason for leave |
| `STATUS` | No | `abap.char(10)` | Request status |

## Activation Mistakes To Avoid

- Keep `CLIENT` as the first field.
- Use `abap.clnt`, not `abap.char(3)`, for `CLIENT`.
- Keep only `CLIENT` and `REQUEST_ID` as key fields.
- Keep `not null` on both key fields.
- Do not use `string` for `REASON`.
- Do not add RAP, CDS, service definition, or service binding objects yet.
- Do not create a separate `MANDT` field.
- If activation fails, check spelling, semicolons, and `define table zstudent_leave`.
