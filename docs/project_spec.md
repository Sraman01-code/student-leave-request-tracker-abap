Project Title: Student Leave Request Tracker

Environment:
- SAP BTP ABAP Trial
- Eclipse ADT
- ABAP Cloud Project
- Package: ZCAPSTONE_ABAP
- Language version: ABAP for Cloud Development

Goal:
Build a simple student leave request management project for capstone submission.

Main object idea:
A custom table for leave requests, a sample data generator class, and then a simple cloud-safe application flow suitable for ABAP Trial.

Main table:
ZSTUDENT_LEAVE

Proposed fields:
- CLIENT
- REQUEST_ID
- STUDENT_ID
- STUDENT_NAME
- LEAVE_TYPE
- FROM_DATE
- TO_DATE
- REASON
- STATUS

Constraints:
- Must be compatible with ABAP Cloud
- Keep it beginner-friendly
- Keep it small enough for a student capstone
- Avoid classic unsupported ECC-only approaches unless clearly safe in ABAP Cloud
- Generate one object at a time
- Explain where each object should be created in Eclipse ADT