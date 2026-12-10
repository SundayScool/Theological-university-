# Theological University Portal — MVP

A self-paced, ecumenical systematic-theology learning portal scaffold.

## Academic starting point
The learner begins at **associate-level foundations**. Courses scaffold from introductory reading, writing, biblical literacy, and theological vocabulary toward bachelor's-level synthesis, master's-level research, and doctoral-level original inquiry.

## Stack
- Next.js App Router + TypeScript
- Supabase Auth + PostgreSQL
- Tailwind CSS

## Included
- Dashboard and academic progression view
- Course catalog and course detail route
- Lesson completion/progress model
- Supabase SQL schema with row-level security
- Seed curriculum outline
- Environment template

## Setup
1. Install Node.js 20+.
2. Create a Supabase project at https://supabase.com.
3. In Supabase SQL Editor, run `supabase/schema.sql`.
4. Copy `.env.example` to `.env.local` and add project URL and anon key.
5. Install dependencies: `npm install`
6. Run locally: `npm run dev`
7. Deploy to Vercel by importing this project and setting the same environment variables.

This is source code, not a deployed website. Supabase credentials and hosting account are intentionally not included.
