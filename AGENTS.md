# Project Rules

- Keep public property listings in the static catalogue in `src/data/wulfri.ts` so browsing remains independent of database availability.
- Create profile records in the auth signup trigger and keep authorization roles in `user_roles`; server-side ownership rules keep account data private.