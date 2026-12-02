-- Migration 0276: Wipe all ระบบแลก Rotation data while keeping schema/structure for next year.
--
-- Removes all student names, rosters, swap moves, requests, chains, wishes,
-- events, GPA audit records, and rounds from production. Tables, triggers,
-- RLS policies, and RPCs stay intact so next year's cohort can reuse them.

truncate table
  public.rotation_gpa_audit,
  public.rotation_events,
  public.rotation_moves,
  public.rotation_chain_legs,
  public.rotation_chains,
  public.rotation_requests,
  public.rotation_wishes,
  public.rotation_students,
  public.rotation_rounds
restart identity cascade;
