-- ============================================================
-- MIST BRAIN — Supabase Database Schema
-- Run this in your Supabase SQL editor to set up the database
-- ============================================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ── NOTES ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS notes (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  content TEXT DEFAULT '',
  course_id TEXT,
  topic_id TEXT,
  tags TEXT[] DEFAULT '{}',
  pinned BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX notes_user_id_idx ON notes(user_id);
CREATE INDEX notes_course_id_idx ON notes(course_id);

-- ── COURSE MARKS ──────────────────────────────────────────
CREATE TABLE IF NOT EXISTS course_marks (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  course_id TEXT NOT NULL,
  course_type TEXT NOT NULL CHECK (course_type IN ('theory', 'sessional')),
  credits NUMERIC NOT NULL,
  -- Theory marks
  ct1 NUMERIC,
  ct2 NUMERIC,
  ct3 NUMERIC,
  attendance NUMERIC,
  class_performance NUMERIC,
  -- Sessional marks
  lab_report NUMERIC,
  quiz NUMERIC,
  viva NUMERIC,
  sessional_attendance NUMERIC,
  sessional_class_perf NUMERIC,
  lab_final NUMERIC,
  -- Final
  final_exam NUMERIC,
  predicted_final NUMERIC,
  -- Computed
  percentage NUMERIC,
  grade_point NUMERIC,
  grade TEXT,
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, course_id)
);

-- ── TASKS ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS tasks (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  course_id TEXT,
  topic_id TEXT,
  due_date DATE,
  priority TEXT CHECK (priority IN ('low', 'medium', 'high', 'urgent')) DEFAULT 'medium',
  status TEXT CHECK (status IN ('todo', 'in-progress', 'done')) DEFAULT 'todo',
  type TEXT CHECK (type IN ('assignment', 'revision', 'exam-prep', 'lab', 'other')) DEFAULT 'other',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── EXAM SCHEDULES ────────────────────────────────────────
CREATE TABLE IF NOT EXISTS exam_schedules (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  course_id TEXT NOT NULL,
  course_name TEXT NOT NULL,
  exam_type TEXT NOT NULL CHECK (exam_type IN ('ct1', 'ct2', 'ct3', 'final', 'viva', 'lab-final')),
  exam_date DATE NOT NULL,
  venue TEXT,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── RESOURCES ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS resources (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  type TEXT NOT NULL CHECK (type IN ('pdf', 'image', 'link', 'youtube', 'drive', 'note')),
  url TEXT,
  file_path TEXT,
  file_size BIGINT,
  course_id TEXT,
  topic_id TEXT,
  tags TEXT[] DEFAULT '{}',
  uploaded_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── STUDY SESSIONS ────────────────────────────────────────
CREATE TABLE IF NOT EXISTS study_sessions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  session_date DATE NOT NULL,
  duration_minutes INTEGER NOT NULL,
  course_id TEXT,
  topic_id TEXT,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── TOPIC PROGRESS ────────────────────────────────────────
CREATE TABLE IF NOT EXISTS topic_progress (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  course_id TEXT NOT NULL,
  chapter_id TEXT NOT NULL,
  topic_id TEXT NOT NULL,
  progress TEXT CHECK (progress IN ('not-started', 'in-progress', 'completed', 'needs-revision')) DEFAULT 'not-started',
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, topic_id)
);

-- ── RLS POLICIES ─────────────────────────────────────────
ALTER TABLE notes ENABLE ROW LEVEL SECURITY;
ALTER TABLE course_marks ENABLE ROW LEVEL SECURITY;
ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE exam_schedules ENABLE ROW LEVEL SECURITY;
ALTER TABLE resources ENABLE ROW LEVEL SECURITY;
ALTER TABLE study_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE topic_progress ENABLE ROW LEVEL SECURITY;

-- Users can only access their own data
CREATE POLICY "Users own notes" ON notes FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users own marks" ON course_marks FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users own tasks" ON tasks FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users own exams" ON exam_schedules FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users own resources" ON resources FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users own sessions" ON study_sessions FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users own progress" ON topic_progress FOR ALL USING (auth.uid() = user_id);

-- ── STORAGE BUCKETS ───────────────────────────────────────
-- Run these in the Supabase dashboard or via CLI:
-- supabase storage create resources-bucket --public=false
-- supabase storage create notes-images --public=false

-- ── TRIGGERS (auto-update timestamps) ────────────────────
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER notes_updated_at BEFORE UPDATE ON notes FOR EACH ROW EXECUTE FUNCTION update_updated_at();
CREATE TRIGGER course_marks_updated_at BEFORE UPDATE ON course_marks FOR EACH ROW EXECUTE FUNCTION update_updated_at();
CREATE TRIGGER tasks_updated_at BEFORE UPDATE ON tasks FOR EACH ROW EXECUTE FUNCTION update_updated_at();
CREATE TRIGGER topic_progress_updated_at BEFORE UPDATE ON topic_progress FOR EACH ROW EXECUTE FUNCTION update_updated_at();
