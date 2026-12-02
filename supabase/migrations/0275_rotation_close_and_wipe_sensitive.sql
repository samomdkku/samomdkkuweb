-- Migration 0275: Close ระบบแลก Rotation and wipe all sensitive GPA & contact data.
--
-- Owner requested closing the swap round after full local archival, removing
-- every student's GPA, GPA audit history, and contact info from the server so
-- no sensitive data remains online.

update public.rotation_rounds
   set swaps_open = false,
       gpa_rule   = 'off',
       updated_at = now()
 where swaps_open is true or gpa_rule <> 'off';

update public.rotation_students
   set gpa                = null,
       gpa_updated_at     = null,
       contact            = null,
       contact_updated_at = null,
       updated_at         = now()
 where gpa is not null
    or gpa_updated_at is not null
    or contact is not null
    or contact_updated_at is not null;

truncate table public.rotation_gpa_audit;
