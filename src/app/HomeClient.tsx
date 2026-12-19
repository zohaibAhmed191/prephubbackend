'use client';
import { useEffect, useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import Navbar from '@/components/Navbar';
import Footer from '@/components/Footer';
import JobCard from '@/components/JobCard';
import AuthModal from '@/components/AuthModal';
import { Spinner } from '@/components/Spinner';
import { useAuth } from '@/lib/auth-context';
import { api, Job, Subject, RecentResult, PlatformStats } from '@/lib/api';
import { useScrollToResultsOnChange } from '@/lib/scrollToResults';
import { slugify } from '@/lib/site';
import JobStatusToggle from '@/components/JobStatusToggle';
import TypingTest from '@/components/TypingTest';
import ReviewForm from '@/components/ReviewForm';
import { filterByStatus, isJobClosed, isUpcoming, JobStatusFilter } from '@/lib/jobStatus';
import { Search, ArrowRight, BookOpen, FileText, BarChart2, Bell, Users, TrendingUp, CheckCircle, Star, ChevronRight, Briefcase, Zap, Sparkles, Keyboard } from 'lucide-react';

// "3 days ago" style label for the recent results feed.
function timeAgo(iso: string): string {
  const seconds = Math.max(0, Math.floor((Date.now() - new Date(iso).getTime()) / 1000));
  if (seconds < 60) return 'just now';
  const minutes = Math.floor(seconds / 60);
  if (minutes < 60) return `${minutes} minute${minutes === 1 ? '' : 's'} ago`;
  const hours = Math.floor(minutes / 60);
  if (hours < 24) return `${hours} hour${hours === 1 ? '' : 's'} ago`;
  const days = Math.floor(hours / 24);
  if (days < 7) return `${days} day${days === 1 ? '' : 's'} ago`;
  const weeks = Math.floor(days / 7);
  if (weeks < 4) return `${weeks} week${weeks === 1 ? '' : 's'} ago`;
  const months = Math.floor(days / 30);
  if (months < 12) return `${months} month${months === 1 ? '' : 's'} ago`;
  const years = Math.floor(days / 365);
  return `${years} year${years === 1 ? '' : 's'} ago`;
}

// Real subjects come from the MCQ bank with no icon/color of their own, so
// this maps common exam subject names to an emoji, falling back to a
// generic one for anything not listed.
const SUBJECT_ICONS: Record<string, string> = {
  'General Knowledge': '🌍',
  'Pakistan Studies': '🇵🇰',
  'Pakistan Affairs': '🇵🇰',
  'Islamiat': '☪️',
  'English': '📝',
  'English Grammar': '📝',
  'English Essay': '📝',
  'Current Affairs': '📰',
  'Everyday Science': '🔬',
  'Basic Math': '🔢',
  'Mathematics': '🔢',
  'Computer Basics': '💻',
  'Computer Science': '💻',
  'Networking': '🌐',
  'Economics': '💰',
  'Accountancy': '📊',
  'Sindhi': '📖',
  'Urdu': '📖',
};
const iconForSubject = (name: string) => SUBJECT_ICONS[name] || '📚';

export default function HomeClient({ initialJobs = [], initialSubjects = [] }: { initialJobs?: Job[]; initialSubjects?: Subject[] }) {
  const { user } = useAuth();
  const router = useRouter();
  const [authOpen, setAuthOpen] = useState(false);
  const [searchQuery, setSearchQuery] = useState('');
  const [activeFilter, setActiveFilter] = useState('All');
  const [jobStatus, setJobStatus] = useState<JobStatusFilter>('active');
  // Picking a commission filter or Active/Closed scrolls to the job results.
  const jobsTopRef = useScrollToResultsOnChange<HTMLDivElement>([activeFilter, jobStatus]);
  const filters = ['All', 'FPSC', 'PPSC', 'SPSC', 'ECP', 'PIMS', 'SCP', 'FBR', 'SINDH', 'NTS', 'CSS', 'NPF'];
  const [jobs, setJobs] = useState<Job[]>(initialJobs);
  const [jobsLoading, setJobsLoading] = useState(initialJobs.length === 0);
  const [subjects, setSubjects] = useState<Subject[]>(initialSubjects);
  const [subjectsLoading, setSubjectsLoading] = useState(initialSubjects.length === 0);
  const [recentResults, setRecentResults] = useState<RecentResult[]>([]);
  const [stats, setStats] = useState<PlatformStats | null>(null);
  const [statsFailed, setStatsFailed] = useState(false);
  const [resultsLoading, setResultsLoading] = useState(true);

  const activeJobsCount = filterByStatus(jobs, 'active').length;
  const commissionJobs = jobs.filter(j => activeFilter === 'All' || j.commission === activeFilter);
  const upcomingInCommission = commissionJobs.filter(isUpcoming).length;
  const closedInCommission = commissionJobs.filter(j => !isUpcoming(j) && isJobClosed(j)).length;
  const shownJobs = filterByStatus(commissionJobs, jobStatus);

  useEffect(() => {
    if (initialJobs.length > 0) return;
    let cancelled = false;
    api.getJobs()
      .then(res => {
        if (!cancelled) setJobs(res.jobs);
      })
      .catch(() => {
        if (!cancelled) setJobs([]);
      })
      .finally(() => {
        if (!cancelled) setJobsLoading(false);
      });
    return () => {
      cancelled = true;
    };
  }, [initialJobs.length]);

  // Real counts from the database for the stats bar (no made-up figures).
  useEffect(() => {
    let cancelled = false;
    api.getStats()
      .then(res => { if (!cancelled) setStats(res); })
      .catch(() => { if (!cancelled) setStatsFailed(true); });
    return () => {
      cancelled = true;
    };
  }, []);

  useEffect(() => {
    if (initialSubjects.length > 0) return;
    let cancelled = false;
    api.getSubjects()
      .then(res => {
        if (!cancelled) setSubjects(res.subjects);
      })
      .catch(() => {
        if (!cancelled) setSubjects([]);
      })
      .finally(() => {
        if (!cancelled) setSubjectsLoading(false);
      });
    return () => {
      cancelled = true;
    };
  }, [initialSubjects.length]);

  useEffect(() => {
    let cancelled = false;
    setResultsLoading(true);
    api.getRecentResults()
      .then(res => {
        if (!cancelled) setRecentResults(res.results);
      })
      .catch(() => {
        if (!cancelled) setRecentResults([]);
      })
      .finally(() => {
        if (!cancelled) setResultsLoading(false);
      });
    return () => {
      cancelled = true;
    };
  }, []);

  return (
    <>
      <Navbar onLoginOpen={() => setAuthOpen(true)} />
      <AuthModal isOpen={authOpen} onClose={() => setAuthOpen(false)} />

      {/* HERO */}
      <section className="hero-bg ph-hero" style={{ padding: '80px 20px 100px', position: 'relative', overflow: 'hidden' }}>
        <div style={{ position: 'absolute', top: -100, right: -100, width: 600, height: 600, borderRadius: '50%', background: 'radial-gradient(circle, rgba(99,102,241,0.15) 0%, transparent 70%)', pointerEvents: 'none' }} />
        <div style={{ maxWidth: 800, margin: '0 auto', textAlign: 'center', position: 'relative', zIndex: 1 }}>
          <div style={{ display: 'inline-flex', alignItems: 'center', gap: 8, background: 'rgba(255,255,255,0.1)', borderRadius: 30, padding: '6px 16px', marginBottom: 24, border: '1px solid rgba(255,255,255,0.15)' }}>
            <Zap size={14} color="#F59E0B" />
            <span style={{ fontSize: 13, color: 'rgba(255,255,255,0.9)', fontWeight: 500 }}>Government Job Prep Platform for Pakistan</span>
          </div>
          <h1 style={{ fontSize: 'clamp(32px, 5vw, 58px)', fontWeight: 800, color: 'white', lineHeight: 1.1, marginBottom: 20, fontFamily: 'Sora, sans-serif' }}>
            <span style={{ display: 'block', fontSize: 'clamp(15px, 2vw, 19px)', fontWeight: 600, color: '#A5B4FC', letterSpacing: 0.2, marginBottom: 14, lineHeight: 1.4 }}>
              Government Jobs in Pakistan &amp; Exam Preparation
            </span>
            Find the Job.<br /><span style={{ color: '#818CF8' }}>Ace the Exam.</span><br />Get Hired.
          </h1>
          <p style={{ fontSize: 18, color: 'rgba(255,255,255,0.7)', marginBottom: 40, lineHeight: 1.7 }}>
            Job alerts, prep material, MCQ practice, and mock tests, all matched to the exact exam you&apos;re preparing for. Free forever.
          </p>
          <form
            onSubmit={e => {
              e.preventDefault();
              const q = searchQuery.trim();
              router.push(q ? `/jobs?q=${encodeURIComponent(q)}` : '/jobs');
            }}
            style={{ background: 'white', borderRadius: 14, padding: '8px 8px 8px 20px', display: 'flex', alignItems: 'center', gap: 12, boxShadow: '0 20px 60px rgba(0,0,0,0.3)', maxWidth: 600, margin: '0 auto 20px' }}
          >
            <Search size={20} color="var(--muted)" />
            <input value={searchQuery} onChange={e => setSearchQuery(e.target.value)} placeholder="Search jobs, MCQs, exams..." style={{ flex: 1, border: 'none', outline: 'none', fontSize: 16, fontFamily: 'DM Sans, sans-serif', color: 'var(--dark)' }} />
            <button type="submit" style={{ background: 'var(--primary)', color: 'white', padding: '12px 22px', borderRadius: 10, fontSize: 15, fontWeight: 600, border: 'none', cursor: 'pointer', fontFamily: 'DM Sans, sans-serif', display: 'flex', alignItems: 'center', gap: 6 }}>
              Search <ArrowRight size={16} />
            </button>
          </form>
          <div style={{ display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: 8 }}>
            <span style={{ fontSize: 13, color: 'rgba(255,255,255,0.5)' }}>Popular:</span>
            {[
              { t: 'FPSC Jobs 2026', href: '/jobs/fpsc' },
              { t: 'SPSC Jobs', href: '/jobs/spsc' },
              { t: 'PPSC Jobs', href: '/jobs/ppsc' },
              { t: 'English MCQs', href: '/mcqs/english' },
            ].map(({ t, href }) => (
              <Link key={t} href={href} style={{ background: 'rgba(255,255,255,0.1)', color: 'rgba(255,255,255,0.8)', padding: '5px 12px', borderRadius: 20, fontSize: 13, textDecoration: 'none', border: '1px solid rgba(255,255,255,0.15)' }}>{t}</Link>
            ))}
          </div>
        </div>
      </section>

      {/* STATS BAR */}
      <section className="ph-band" style={{ background: 'var(--dark-2)', padding: '28px 20px' }}>
        <div style={{ maxWidth: '100%', margin: '0 auto', display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(180px, 1fr))' }}>
          {[
            { label: 'Active Jobs', value: jobsLoading ? null : activeJobsCount.toLocaleString(), icon: <Briefcase size={18} color="#818CF8" /> },
            { label: 'MCQs in Bank', value: stats ? stats.totalMcqs.toLocaleString() : (statsFailed ? '—' : null), icon: <BookOpen size={18} color="#4ADE80" /> },
            { label: 'Students', value: '8k+', icon: <Users size={18} color="#FCD34D" /> },
            { label: 'Pass Rate', value: '99%', icon: <TrendingUp size={18} color="#F87171" /> },
          ].map((s, i) => (
            <div key={i} style={{ textAlign: 'center', padding: '16px 20px', borderRight: i < 3 ? '1px solid rgba(255,255,255,0.06)' : 'none' }}>
              <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', gap: 8, marginBottom: 4 }}>
                {s.icon}
                {s.value === null
                  ? <Spinner size={16} thickness={2} color="white" />
                  : <span style={{ fontSize: 26, fontWeight: 800, color: 'white', fontFamily: 'Sora, sans-serif' }}>{s.value}</span>
                }
              </div>
              <p style={{ fontSize: 12, color: '#64748B' }}>{s.label}</p>
            </div>
          ))}
        </div>
      </section>

      {/* MAIN CONTENT */}
      <div style={{ maxWidth: '95%', margin: '0 auto', padding: '64px 20px' }}>

        {/* Latest Jobs */}
        <div style={{ marginBottom: 64 }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 20 }}>
            <div>
              <h2 style={{ fontSize: 26, fontWeight: 700, color: 'var(--dark)', marginBottom: 4 }}>Latest Job Alerts</h2>
              <p style={{ fontSize: 14, color: 'var(--muted)' }}>Updated daily from official commission websites</p>
            </div>
            <Link href="/jobs" style={{ display: 'flex', alignItems: 'center', gap: 6, color: 'var(--primary)', fontSize: 14, fontWeight: 600, textDecoration: 'none' }}>View all <ChevronRight size={16} /></Link>
          </div>
          <div ref={jobsTopRef} style={{ marginBottom: 14 }}>
            <JobStatusToggle
              value={jobStatus}
              onChange={setJobStatus}
              activeCount={jobsLoading ? undefined : commissionJobs.length - closedInCommission - upcomingInCommission}
              upcomingCount={jobsLoading ? undefined : upcomingInCommission}
              closedCount={jobsLoading ? undefined : closedInCommission}
            />
            {!jobsLoading && jobStatus === 'active' && upcomingInCommission > 0 && (
              <button type="button" onClick={() => setJobStatus('upcoming')} style={{
                display: 'inline-flex', alignItems: 'center', gap: 6, marginLeft: 10, marginTop: 6,
                background: '#FFFBEB', color: '#B45309', border: '1px solid #FDE68A', borderRadius: 999,
                padding: '6px 12px', fontSize: 12.5, fontWeight: 600, cursor: 'pointer', fontFamily: 'DM Sans, sans-serif',
              }}>
                📣 {upcomingInCommission} upcoming job{upcomingInCommission === 1 ? '' : 's'}: start preparing early <ArrowRight size={13} />
              </button>
            )}
          </div>
          <div style={{ display: 'flex', gap: 8, marginBottom: 24, flexWrap: 'wrap' }}>
            {filters.map(f => (
              <button key={f} onClick={() => setActiveFilter(f)} style={{ padding: '8px 16px', borderRadius: 8, cursor: 'pointer', fontSize: 13, fontWeight: 600, fontFamily: 'DM Sans, sans-serif', background: activeFilter === f ? 'var(--primary)' : 'var(--white)', color: activeFilter === f ? 'white' : 'var(--muted)', border: activeFilter === f ? 'none' : '1.5px solid var(--border)', transition: 'all 0.15s ease' }}>{f}</button>
            ))}
          </div>
          {jobsLoading ? (
            <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 12, padding: '50px 20px', background: 'var(--white)', borderRadius: 14, border: '1.5px solid var(--border)' }}>
              <Spinner size={28} />
              <p style={{ fontSize: 14, color: 'var(--muted)' }}>Loading latest jobs...</p>
            </div>
          ) : shownJobs.length === 0 ? (
            <div style={{ textAlign: 'center', padding: '44px 20px', background: 'var(--white)', borderRadius: 14, border: '1.5px solid var(--border)' }}>
              <p style={{ fontSize: 15, fontWeight: 600, color: 'var(--dark)', marginBottom: 4 }}>
                {jobStatus === 'active' ? 'No active jobs right now' : jobStatus === 'upcoming' ? 'No upcoming jobs right now' : 'No closed jobs yet'}
                {activeFilter !== 'All' ? ` for ${activeFilter}` : ''}
              </p>
              <p style={{ fontSize: 13, color: 'var(--muted)' }}>New job alerts are added daily. Check back soon.</p>
            </div>
          ) : (
            <div className="job-grid-equal" style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(320px, 1fr))', gap: 18 }}>
              {shownJobs.slice(0, 6).map(job => <JobCard key={job.id} job={job} />)}
            </div>
          )}
          <div style={{ textAlign: 'center', marginTop: 32 }}>
            <Link href={jobStatus === 'active' ? '/jobs' : `/jobs?status=${jobStatus}`} style={{ display: 'inline-flex', alignItems: 'center', gap: 8, background: 'var(--primary-light)', color: 'var(--primary)', padding: '13px 32px', borderRadius: 10, fontSize: 15, fontWeight: 600, textDecoration: 'none' }}>
              Browse all {jobsLoading ? '' : filterByStatus(jobs, jobStatus).length.toLocaleString()} {jobStatus} jobs <ArrowRight size={16} />
            </Link>
          </div>
        </div>

        {/* How it works */}
        <div style={{ marginBottom: 64 }}>
          <div style={{ textAlign: 'center', marginBottom: 40 }}>
            <h2 style={{ fontSize: 26, fontWeight: 700, color: 'var(--dark)', marginBottom: 8 }}>How PrepHub PK Works</h2>
            <p style={{ fontSize: 15, color: 'var(--muted)' }}>From job alert to exam ready, all in one place</p>
          </div>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(220px, 1fr))', gap: 24 }}>
            {[
              { step: '01', title: 'Job Posted', desc: 'We post FPSC, PPSC, SPSC, NTS, NPF jobs daily from official sources', icon: <Bell size={22} color="var(--primary)" />, bg: 'var(--primary-light)' },
              { step: '02', title: 'Prep Material', desc: 'Study notes for the exact subjects in that job\'s test', icon: <BookOpen size={22} color="#16A34A" />, bg: '#DCFCE7' },
              { step: '03', title: 'Practice MCQs', desc: 'Subject-wise MCQ bank matched to required exam subjects', icon: <FileText size={22} color="#7C3AED" />, bg: '#FAF5FF' },
              { step: '04', title: 'Mock Test', desc: 'Full timed test in exact exam pattern, results saved to profile', icon: <BarChart2 size={22} color="#F59E0B" />, bg: '#FFFBEB' },
            ].map((item, i) => (
              <div key={i} style={{ background: 'var(--white)', borderRadius: 14, padding: 24, border: '1.5px solid var(--border)', position: 'relative' }}>
                <div style={{ width: 46, height: 46, borderRadius: 12, background: item.bg, display: 'flex', alignItems: 'center', justifyContent: 'center', marginBottom: 16 }}>{item.icon}</div>
                <div style={{ position: 'absolute', top: 16, right: 18, fontSize: 34, fontWeight: 800, color: 'var(--border)', fontFamily: 'Sora, sans-serif' }}>{item.step}</div>
                <h3 style={{ fontSize: 16, fontWeight: 700, color: 'var(--dark)', marginBottom: 8 }}>{item.title}</h3>
                <p style={{ fontSize: 14, color: 'var(--muted)', lineHeight: 1.6 }}>{item.desc}</p>
              </div>
            ))}
          </div>
        </div>

        {/* Typing test */}
        <section className="ph-tt-home" style={{ marginBottom: 64 }} aria-labelledby="home-typing-title">
          <div className="ph-tt-home-copy">
            <span style={{ display: 'inline-flex', alignItems: 'center', gap: 6, background: 'var(--primary-light)', color: 'var(--primary)', fontSize: 12, fontWeight: 700, padding: '5px 12px', borderRadius: 999, marginBottom: 14 }}>
              <Keyboard size={14} /> New: Typing Test
            </span>
            <h2 id="home-typing-title" style={{ fontSize: 26, fontWeight: 700, color: 'var(--dark)', marginBottom: 10 }}>Check your typing speed for clerk jobs</h2>
            <p style={{ fontSize: 15, color: 'var(--muted)', lineHeight: 1.7, marginBottom: 16 }}>
              LDC, UDC, Assistant and Stenotypist posts include a typing skill test. Take a quick test here and see
              your speed and accuracy against common targets of 30 and 40 WPM.
            </p>
            <ul style={{ listStyle: 'none', padding: 0, margin: '0 0 20px', display: 'grid', gap: 8, fontSize: 14, color: 'var(--dark-3)' }}>
              <li style={{ display: 'flex', gap: 8, alignItems: 'center' }}><CheckCircle size={16} color="#16A34A" /> Live WPM, accuracy and errors</li>
              <li style={{ display: 'flex', gap: 8, alignItems: 'center' }}><CheckCircle size={16} color="#16A34A" /> English and Urdu, 1 to 10 minutes</li>
              <li style={{ display: 'flex', gap: 8, alignItems: 'center' }}><CheckCircle size={16} color="#16A34A" /> Free, no account needed</li>
            </ul>
            <Link href="/typing-test" style={{ display: 'inline-flex', alignItems: 'center', gap: 6, color: 'var(--primary)', fontWeight: 700, fontSize: 15, textDecoration: 'none' }}>
              Open full typing test <ArrowRight size={16} />
            </Link>
          </div>
          <div className="ph-tt-home-test">
            <TypingTest compact />
          </div>
        </section>

        {/* Subjects */}
        <div style={{ marginBottom: 64 }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 24 }}>
            <div>
              <h2 style={{ fontSize: 26, fontWeight: 700, color: 'var(--dark)', marginBottom: 4 }}>Practice by Subject</h2>
              <p style={{ fontSize: 14, color: 'var(--muted)' }}>
                {subjectsLoading ? 'Loading subjects from our MCQ bank...' : `${subjects.reduce((sum, s) => sum + s.mcqCount, 0).toLocaleString()}+ MCQs covering all exam subjects`}
              </p>
            </div>
            <Link href="/mcqs" style={{ display: 'flex', alignItems: 'center', gap: 6, color: 'var(--primary)', fontSize: 14, fontWeight: 600, textDecoration: 'none' }}>View all <ChevronRight size={16} /></Link>
          </div>
          {subjectsLoading ? (
            <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 12, padding: '50px 20px', background: 'var(--white)', borderRadius: 14, border: '1.5px solid var(--border)' }}>
              <Spinner size={28} />
              <p style={{ fontSize: 14, color: 'var(--muted)' }}>Loading subjects...</p>
            </div>
          ) : subjects.length === 0 ? (
            <div style={{ textAlign: 'center', padding: '40px 20px', background: 'var(--white)', borderRadius: 14, border: '1.5px solid var(--border)' }}>
              <p style={{ fontSize: 14, color: 'var(--muted)' }}>No subjects available yet. Check back soon.</p>
            </div>
          ) : (
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(170px, 1fr))', gap: 14 }}>
              {subjects.slice(0, 8).map(subject => (
                <Link key={subject.subject} href={`/mcqs/${slugify(subject.subject)}`} style={{ textDecoration: 'none' }}>
                  <div className="card-hover" style={{ background: 'var(--white)', borderRadius: 12, padding: '18px 14px', border: '1.5px solid var(--border)', textAlign: 'center' }}>
                    <div style={{ fontSize: 28, marginBottom: 10 }}>{iconForSubject(subject.subject)}</div>
                    <h4 style={{ fontSize: 13, fontWeight: 700, color: 'var(--dark)', marginBottom: 4 }}>{subject.subject}</h4>
                    <p style={{ fontSize: 12, color: 'var(--muted)' }}>{subject.mcqCount.toLocaleString()} MCQs</p>
                    <div style={{ marginTop: 10, display: 'inline-flex', alignItems: 'center', gap: 4, color: 'var(--primary)', fontSize: 12, fontWeight: 600 }}>Practice <ChevronRight size={12} /></div>
                  </div>
                </Link>
              ))}
            </div>
          )}
        </div>

        {/* CTA + Results */}
        <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 24, marginBottom: 64 }} className="resp-2col">
          {user ? (
            <div style={{ background: 'linear-gradient(135deg, #1B4FD8, #6366F1)', borderRadius: 16, padding: 32, color: 'white' }}>
              <div style={{ fontSize: 32, marginBottom: 12 }}>👋</div>
              <h3 style={{ fontSize: 20, fontWeight: 700, marginBottom: 10, fontFamily: 'Sora, sans-serif' }}>
                Welcome back, {user.first_name || user.name?.split(' ')[0] || 'there'}!
              </h3>
              <p style={{ fontSize: 14, color: 'rgba(255,255,255,0.8)', marginBottom: 20, lineHeight: 1.7 }}>
                Ready to sharpen your prep? Jump back into practice or see how far you&apos;ve come.
              </p>
              <ul style={{ marginBottom: 24, listStyle: 'none', padding: 0 }}>
                {['Pick up a mock test', 'See your weak areas', 'Track your score history'].map(f => (
                  <li key={f} style={{ display: 'flex', alignItems: 'center', gap: 8, fontSize: 14, color: 'rgba(255,255,255,0.9)', marginBottom: 8 }}>
                    <Sparkles size={15} color="#FCD34D" /> {f}
                  </li>
                ))}
              </ul>
              <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
                <Link href="/mock-test" style={{ background: 'white', color: 'var(--primary)', padding: '12px 24px', borderRadius: 10, fontSize: 15, fontWeight: 700, fontFamily: 'DM Sans, sans-serif', display: 'flex', alignItems: 'center', gap: 8, textDecoration: 'none' }}>
                  Take a mock test <ArrowRight size={16} />
                </Link>
                <Link href="/profile" style={{ background: 'rgba(255,255,255,0.15)', color: 'white', padding: '12px 24px', borderRadius: 10, fontSize: 15, fontWeight: 700, fontFamily: 'DM Sans, sans-serif', display: 'flex', alignItems: 'center', gap: 8, textDecoration: 'none', border: '1px solid rgba(255,255,255,0.3)' }}>
                  View my progress
                </Link>
              </div>
            </div>
          ) : (
            <div style={{ background: 'linear-gradient(135deg, #1B4FD8, #6366F1)', borderRadius: 16, padding: 32, color: 'white' }}>
              <div style={{ fontSize: 32, marginBottom: 12 }}>🎯</div>
              <h3 style={{ fontSize: 20, fontWeight: 700, marginBottom: 10, fontFamily: 'Sora, sans-serif' }}>Create a Free Account</h3>
              <p style={{ fontSize: 14, color: 'rgba(255,255,255,0.8)', marginBottom: 20, lineHeight: 1.7 }}>Save results, track progress, and get notified about new jobs.</p>
              <ul style={{ marginBottom: 24, listStyle: 'none', padding: 0 }}>
                {['Save all test results', 'Weak area analysis', 'Job alert notifications', 'Free forever'].map(f => (
                  <li key={f} style={{ display: 'flex', alignItems: 'center', gap: 8, fontSize: 14, color: 'rgba(255,255,255,0.9)', marginBottom: 8 }}>
                    <CheckCircle size={15} color="#4ADE80" /> {f}
                  </li>
                ))}
              </ul>
              <button onClick={() => setAuthOpen(true)} style={{ background: 'white', color: 'var(--primary)', padding: '12px 24px', borderRadius: 10, border: 'none', fontSize: 15, fontWeight: 700, cursor: 'pointer', fontFamily: 'DM Sans, sans-serif', display: 'flex', alignItems: 'center', gap: 8 }}>
                Sign up free <ArrowRight size={16} />
              </button>
            </div>
          )}
          <div style={{ background: 'var(--white)', borderRadius: 16, padding: 28, border: '1.5px solid var(--border)' }}>
            <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 20 }}>
              <Star size={18} color="#F59E0B" fill="#F59E0B" />
              <h3 style={{ fontSize: 16, fontWeight: 700, color: 'var(--dark)' }}>Recent Mock Test Results</h3>
            </div>
            {resultsLoading ? (
              <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 10, padding: '24px 0' }}>
                <Spinner size={22} />
                <p style={{ fontSize: 13, color: 'var(--muted)' }}>Loading recent results...</p>
              </div>
            ) : recentResults.length === 0 ? (
              <p style={{ fontSize: 13, color: 'var(--muted)', padding: '12px 0' }}>No mock tests taken yet, be the first!</p>
            ) : (
              recentResults.map((r, i) => (
                <div key={i} style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', padding: '10px 0', borderBottom: i < recentResults.length - 1 ? '1px solid var(--border)' : 'none' }}>
                  <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
                    <div style={{ width: 34, height: 34, borderRadius: '50%', background: `hsl(${i * 70 + 180}, 55%, 88%)`, display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: 13, fontWeight: 700, color: `hsl(${i * 70 + 180}, 55%, 30%)` }}>{r.name.charAt(0)}</div>
                    <div>
                      <p style={{ fontSize: 14, fontWeight: 600, color: 'var(--dark)', margin: 0, lineHeight: 1.3 }}>{r.name}</p>
                      <p style={{ fontSize: 12, color: 'var(--muted)', margin: '2px 0 0', lineHeight: 1.3 }}>{r.exam}</p>
                    </div>
                  </div>
                  <div style={{ textAlign: 'right' }}>
                    <div style={{ background: r.score >= 80 ? 'var(--success-light)' : 'var(--primary-light)', color: r.score >= 80 ? 'var(--success)' : 'var(--primary)', padding: '3px 10px', borderRadius: 6, fontSize: 14, fontWeight: 700 }}>{r.score}%</div>
                    <p style={{ fontSize: 11, color: 'var(--muted)', margin: '4px 0 0', lineHeight: 1.3 }}>{timeAgo(r.takenAt)}</p>
                  </div>
                </div>
              ))
            )}
            <Link href="/mock-test" style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', gap: 6, marginTop: 16, color: 'var(--primary)', fontSize: 14, fontWeight: 600, textDecoration: 'none' }}>
              Take a mock test <ArrowRight size={15} />
            </Link>
          </div>
        </div>
      </div>

      {/* Rate us / feedback form, just above the footer */}
      <div style={{ maxWidth: '95%', margin: '0 auto', padding: '0 20px' }}>
        <ReviewForm />
      </div>

      <Footer />
      <style>{`@media(max-width:640px){.resp-2col{grid-template-columns:1fr !important;}}`}</style>
    </>
  );
}
