'use client';
import { useEffect, useState } from 'react';
import Link from 'next/link';
import type { CSSProperties } from 'react';
import { CheckCircle } from 'lucide-react';
import AuthModal from '@/components/AuthModal';
import Paywall from '@/components/Paywall';
import { Spinner } from '@/components/Spinner';
import { useAuth } from '@/lib/auth-context';
import { api, isPremium, isPremiumRequired } from '@/lib/api';

const LETTERS = ['A', 'B', 'C', 'D', 'E', 'F'];

type PageData = Awaited<ReturnType<typeof api.getSubjectMcqs>>;

/**
 * Pages 2+ of /mcqs/{subject}: loaded in the browser with the user's token,
 * because only Premium members can see the full bank.
 */
export default function SubjectMcqsPremium({ subject, slug, page, quizHref }: { subject: string; slug: string; page: number; quizHref: string }) {
  const { user, loading: authLoading } = useAuth();
  const [authOpen, setAuthOpen] = useState(false);
  const [data, setData] = useState<PageData | null>(null);
  const [state, setState] = useState<'loading' | 'ready' | 'locked' | 'error'>('loading');
  const premium = isPremium(user);

  useEffect(() => {
    if (authLoading || !premium) return;
    let cancelled = false;
    api.getSubjectMcqs(subject, page)
      .then(res => { if (!cancelled) { setData(res); setState('ready'); } })
      .catch(err => { if (!cancelled) setState(isPremiumRequired(err) || (err as { status?: number })?.status === 401 ? 'locked' : 'error'); });
    return () => { cancelled = true; };
  }, [authLoading, premium, subject, page]);

  const view = authLoading ? 'loading' : !premium ? 'locked' : state;

  if (view === 'loading') {
    return <div style={{ display: 'flex', justifyContent: 'center', padding: 48 }}><Spinner size={26} /></div>;
  }

  if (view === 'locked') {
    return (
      <>
        <AuthModal isOpen={authOpen} onClose={() => setAuthOpen(false)} />
        <Paywall
          title={`Page ${page} is part of Premium`}
          message={`Page 1 of ${subject} MCQs is free. Subscribe to read every page and take unlimited mock tests.`}
          onLogin={() => setAuthOpen(true)}
        />
        <p style={{ textAlign: 'center', marginTop: 18, fontSize: 14 }}>
          <Link href={`/mcqs/${slug}`} style={{ color: 'var(--primary)', fontWeight: 600 }}>← Back to the free page 1</Link>
        </p>
      </>
    );
  }

  if (view === 'error' || !data) {
    return (
      <p style={{ textAlign: 'center', color: 'var(--muted)', padding: 40 }}>
        This page could not be loaded. <Link href={`/mcqs/${slug}`} style={{ color: 'var(--primary)', fontWeight: 600 }}>Go to page 1</Link>
      </p>
    );
  }

  const start = (data.page - 1) * data.perPage;

  return (
    <>
      <ol style={{ listStyle: 'none', padding: 0, margin: 0, display: 'flex', flexDirection: 'column', gap: 14 }}>
        {data.mcqs.map((m, idx) => (
          <li key={m.id} style={{ background: 'var(--white)', border: '1.5px solid var(--border)', borderRadius: 14, padding: '18px 20px' }}>
            <h2 style={{ fontSize: 16, fontWeight: 600, color: 'var(--dark)', margin: '0 0 12px', lineHeight: 1.5, fontFamily: 'DM Sans, sans-serif' }}>
              <span style={{ color: 'var(--primary)' }}>Q{start + idx + 1}.</span> {m.question}
            </h2>
            <ul style={{ listStyle: 'none', padding: 0, margin: 0, display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(220px, 1fr))', gap: 8 }}>
              {m.options.map((o, i) => (
                <li key={i} style={{ fontSize: 14, color: 'var(--dark)', padding: '8px 12px', borderRadius: 10, background: 'var(--bg)', border: '1px solid var(--border)' }}>
                  <strong style={{ color: 'var(--muted)', marginRight: 6 }}>{LETTERS[i]}.</strong>{o}
                </li>
              ))}
            </ul>
            <details style={{ marginTop: 12 }}>
              <summary style={{ fontSize: 13, fontWeight: 600, color: 'var(--primary)', cursor: 'pointer' }}>Show answer</summary>
              <p style={{ display: 'flex', gap: 6, alignItems: 'flex-start', fontSize: 14, color: '#15803D', fontWeight: 600, margin: '10px 0 4px' }}>
                <CheckCircle size={16} style={{ flexShrink: 0, marginTop: 2 }} /> Correct answer: {LETTERS[m.correct]}. {m.options[m.correct]}
              </p>
              {m.explanation && <p style={{ fontSize: 14, color: 'var(--muted)', lineHeight: 1.65, margin: 0 }}>{m.explanation}</p>}
            </details>
          </li>
        ))}
      </ol>
      <Pager slug={slug} page={data.page} lastPage={data.lastPage} />
      <p style={{ textAlign: 'center', marginTop: 20 }}>
        <Link href={quizHref} style={{ color: 'var(--primary)', fontWeight: 600, fontSize: 14 }}>Take a timed {subject} mock test →</Link>
      </p>
    </>
  );
}

/** Shown under the free page 1 for visitors without Premium. */
export function SubjectPremiumNote({ subject, total }: { subject: string; total: number }) {
  const { user, loading } = useAuth();
  const [authOpen, setAuthOpen] = useState(false);
  if (loading || isPremium(user)) return null;
  return (
    <div style={{ marginTop: 28 }}>
      <AuthModal isOpen={authOpen} onClose={() => setAuthOpen(false)} />
      <Paywall
        title={`Unlock all ${total.toLocaleString()} ${subject} MCQs`}
        message="This page is free. Subscribe to read every page, practise in timed mock tests and get the prep notes for your job."
        onLogin={() => setAuthOpen(true)}
      />
    </div>
  );
}

export function Pager({ slug, page, lastPage }: { slug: string; page: number; lastPage: number }) {
  if (lastPage <= 1) return null;
  return (
    <nav aria-label="Pages" style={{ display: 'flex', flexWrap: 'wrap', gap: 8, justifyContent: 'center', marginTop: 28 }}>
      {page > 1 && <Link rel="prev" href={`/mcqs/${slug}${page - 1 > 1 ? `?page=${page - 1}` : ''}`} style={pagerStyle(false)}>← Previous</Link>}
      {Array.from({ length: lastPage }, (_, i) => i + 1)
        .filter(n => n === 1 || n === lastPage || Math.abs(n - page) <= 2)
        .map((n, i, arr) => (
          <span key={n} style={{ display: 'contents' }}>
            {i > 0 && n - arr[i - 1] > 1 && <span style={{ alignSelf: 'center', color: 'var(--muted)' }}>…</span>}
            <Link href={`/mcqs/${slug}${n > 1 ? `?page=${n}` : ''}`} aria-current={n === page ? 'page' : undefined} style={pagerStyle(n === page)}>{n}</Link>
          </span>
        ))}
      {page < lastPage && <Link rel="next" href={`/mcqs/${slug}?page=${page + 1}`} style={pagerStyle(false)}>Next →</Link>}
    </nav>
  );
}

function pagerStyle(active: boolean): CSSProperties {
  return {
    minWidth: 40, padding: '8px 14px', borderRadius: 10, textAlign: 'center', textDecoration: 'none', fontSize: 14, fontWeight: 600,
    border: `1.5px solid ${active ? 'var(--primary)' : 'var(--border)'}`,
    background: active ? 'var(--primary)' : 'var(--white)',
    color: active ? 'white' : 'var(--dark)',
  };
}
