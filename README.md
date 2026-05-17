# 🎓 MIST Brain — Academic Management System

**Your academic second brain for MIST Mechanical Engineering**

A production-quality, full-featured academic management system built for MIST ME students, starting from Level 2 Term I onward.

---

## ✨ Features

### 📊 Dashboard
- Semester progress overview with GPA ring
- Upcoming exam countdown cards
- Task tracker
- Study streak tracker
- Degree progress timeline (L1T1 → L4T2)
- Recent notes quick access
- Motivational quotes

### 📚 Semester & Course System
- All 6 remaining semesters pre-loaded (L2T1 → L4T2)
- Real MIST ME curriculum courses with codes
- Individual course pages with full details
- Theory & sessional course support
- Chapter and topic hierarchy
- Progress tracking per topic
- Course difficulty ratings
- Study strategy guides

### 📐 Topic Pages
- Key concepts list
- Formula cards with variable definitions
- YouTube & website resource links
- Per-topic notes
- Progress status (Not Started → In Progress → Completed → Needs Revision)

### 🎯 GPA Calculator
- Theory course marking: CT1 + CT2 + CT3 + Attendance + Class Performance (40%) + Final (60%)
- Sessional marking: Lab Report + Quiz + Viva + Attendance + Class Performance + Lab Final
- Credit-based marks scaling (2cr, 3cr, 0.75cr, 1.5cr)
- Real-time grade computation
- MIST GPA scale (A+ = 4.00 → F = 0.00)
- "What you need in finals" predictor
- CGPA goal predictor with slider
- Grade distribution pie chart
- Course performance bar chart

### 📝 Notes System
- Markdown editor with auto-save
- Per-course and per-topic notes
- Tag system
- Pin important notes
- Full-text search
- Sort by date / pinned

### 📁 Resource Library
- Drag & drop PDF and image upload
- YouTube, Google Drive, website link management
- Tag filtering
- Type filtering (PDF, image, YouTube, link, drive)
- Per-course and global resource views

### 🗓️ Study Planner
- Task management with priority (urgent/high/medium/low)
- Exam schedule with countdown
- Pomodoro timer (25/5/15 min cycles)
- Study session logging
- Task filtering by status

### 📈 Analytics
- CGPA estimation chart
- Course performance bar chart
- Grade distribution pie chart
- Study hours line chart (weekly)
- Credit distribution stacked bar
- Difficulty radar chart
- Full marks table with weighted GPA

### 🔍 Command Palette (⌘K)
- Search all courses, pages, and semesters
- Keyboard navigation
- Fast routing

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Next.js 14 (App Router) |
| Language | TypeScript |
| Styling | Tailwind CSS + CSS Variables |
| UI Components | Radix UI primitives |
| Animations | Framer Motion |
| State Management | Zustand + Immer (persisted to localStorage) |
| Charts | Recharts |
| File Upload | react-dropzone |
| Search | cmdk |
| Notifications | Sonner |
| Markdown | react-markdown |
| Fonts | EB Garamond (serif) + DM Sans + JetBrains Mono |
| Database (optional) | Supabase |

---

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ 
- npm or yarn

### Installation

```bash
# 1. Navigate to project
cd mist-brain

# 2. Install dependencies
npm install

# 3. Copy environment variables
cp .env.example .env.local

# 4. Start development server
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

> **Note:** The app works completely offline without Supabase. All data is stored in your browser's localStorage via Zustand persist.

---

## 📁 Project Structure

```
mist-brain/
├── app/
│   ├── layout.tsx              # Root layout (Sidebar + Theme)
│   ├── page.tsx                # Redirect → /dashboard
│   ├── globals.css             # Dark academia theme variables
│   ├── dashboard/
│   │   └── page.tsx            # Main dashboard
│   ├── semester/
│   │   └── [semesterSlug]/
│   │       ├── page.tsx        # Semester overview
│   │       └── [courseSlug]/
│   │           ├── page.tsx    # Course page (tabs: Overview, Chapters, Marks, Notes, Resources)
│   │           └── [topicId]/
│   │               └── page.tsx # Topic detail page
│   ├── gpa/
│   │   └── page.tsx            # Full GPA calculator
│   ├── notes/
│   │   └── page.tsx            # Global notes page
│   ├── resources/
│   │   └── page.tsx            # Global resource library
│   ├── planner/
│   │   └── page.tsx            # Tasks + Exams + Pomodoro
│   └── analytics/
│       └── page.tsx            # Performance analytics
│
├── components/
│   ├── layout/
│   │   ├── sidebar.tsx         # Collapsible sidebar with semester tree
│   │   ├── command-palette.tsx # ⌘K command palette
│   │   └── theme-provider.tsx  # next-themes wrapper
│   ├── course/
│   │   └── course-marks-panel.tsx  # Marks input + live GPA
│   ├── notes/
│   │   └── notes-list.tsx      # Note cards + markdown editor
│   └── resources/
│       └── resources-list.tsx  # File upload + link manager
│
├── lib/
│   ├── curriculum-data.ts      # All MIST ME course data (L2T1 → L4T2)
│   ├── store.ts                # Zustand global state (persisted)
│   └── utils.ts                # Helper functions + GPA calculations
│
├── types/
│   └── index.ts                # TypeScript interfaces + GPA scale
│
├── supabase-schema.sql         # Database schema for production
├── vercel.json                 # Vercel deployment config
└── .env.example                # Environment variables template
```

---

## 📐 MIST GPA Scale

| Marks | Grade | Points |
|-------|-------|--------|
| 80–100 | A+ | 4.00 |
| 75–79 | A | 3.75 |
| 70–74 | A- | 3.50 |
| 65–69 | B+ | 3.25 |
| 60–64 | B | 3.00 |
| 55–59 | B- | 2.75 |
| 50–54 | C+ | 2.50 |
| 45–49 | C | 2.25 |
| 40–44 | D | 2.00 |
| < 40 | F | 0.00 |

---

## 🗓️ Curriculum Coverage

| Semester | Status | Credits | Courses |
|----------|--------|---------|---------|
| L1T1 | ✅ Completed (not tracked) | 20.5 | — |
| L1T2 | ✅ Completed (not tracked) | 20.0 | — |
| **L2T1** | 🟢 **Current** | **19.25** | **8 courses** |
| L2T2 | Upcoming | 22.25 | 9 courses |
| L3T1 | Upcoming | 20.0 | 8 courses |
| L3T2 | Upcoming | 20.5 | 8 courses |
| L4T1 | Upcoming | 20.0 | 7 courses |
| L4T2 | Upcoming | 17.5 | 7 courses |

---

## 🌐 Deployment (Vercel)

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel

# Set environment variables in Vercel dashboard:
# NEXT_PUBLIC_SUPABASE_URL
# NEXT_PUBLIC_SUPABASE_ANON_KEY
```

---

## 🗄️ Supabase Setup (Optional)

For cloud sync across devices:

1. Create a project at [supabase.com](https://supabase.com)
2. Go to SQL Editor → New Query
3. Paste contents of `supabase-schema.sql` and run
4. Copy project URL and anon key to `.env.local`

Without Supabase, all data persists in `localStorage` — works perfectly for single-device use.

---

## 🔮 Future Expansion Ideas

- [ ] AI-powered PDF summarization (Claude API)
- [ ] Flashcard generation from notes
- [ ] Quiz generation from topic content
- [ ] Spaced repetition revision scheduler
- [ ] Multi-device sync (Supabase Auth)
- [ ] Mobile app (React Native / Expo)
- [ ] Collaborative notes with classmates
- [ ] Grade prediction with ML
- [ ] Integration with MIST portal (scraping)
- [ ] LaTeX equation editor in notes
- [ ] Export notes as PDF

---

## 🎨 Design Philosophy

The UI follows a **dark academia** aesthetic:
- **Colors:** Warm parchment tones, deep ink backgrounds, wine red accents
- **Typography:** EB Garamond (serif) for headings, DM Sans for body
- **Components:** Glassmorphism cards with subtle borders
- **Animations:** Smooth Framer Motion transitions
- **Feel:** Notion + Obsidian + academic dashboard

---

## 📄 License

MIT — Built for MIST Mechanical Engineering students.

---

*"The expert in anything was once a beginner."*
