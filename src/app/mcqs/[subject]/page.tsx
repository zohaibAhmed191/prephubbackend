import Link from 'next/link';
import type { CSSProperties } from 'react';
import type { Metadata } from 'next';
import { notFound } from 'next/navigation';
import { ChevronRight, CheckCircle } from 'lucide-react';
import SiteChrome from '@/components/SiteChrome';
import JsonLd from '@/components/JsonLd';
import { getJobsServer, getSubjectMcqsServer, getSubjectsServer } from '@/lib/server-api';
import { CURRENT_YEAR, SITE_NAME, absoluteUrl, slugify } from '@/lib/site';
import { breadcrumbLd, pageMeta } from '@/lib/seo';
import { isJobClosed } from '@/lib/jobStatus';

// Public, server-rendered MCQ pages per subject: /mcqs/english,
// /mcqs/general-knowledge?page=2 ... Each page shows 20 questions with the
// correct answer and explanation. These target the biggest search demand in
// this niche ("<subject> mcqs with answers") and feed the timed quiz.

export const revalidate = 3600;

type Props = {
  params: Promise<{ subject: string }>;
  searchParams: Promise<{ page?: string }>;
};

async function resolve(slug: string) {
  const subjects = await getSubjectsServer();
  return subjects.find(s => slugify(s.subject) === slug) ?? null;
}

const pageNum = (raw?: string) => Math.max(1, parseInt(raw || '1', 10) || 1);
const LETTERS = ['A', 'B', 'C', 'D', 'E', 'F'];

export async function generateMetadata({ params, searchParams }: Props): Promise<Metadata> {
  const { subject: slug } = await params;
  const page = pageNum((await searchParams).page);
  const subject = await resolve(slug);
  if (!subject) return { title: { absolute: `MCQs Not Found | ${SITE_NAME}` }, robots: { index: false } };

  const data = await getSubjectMcqsServer(subject.subject, page);
  const suffix = page > 1 ? ` (Page ${page})` : '';
  return pageMeta({
    title: `${subject.subject} MCQs with Answers ${CURRENT_YEAR}${suffix}`,
    description: `Practise ${subject.mcqCount.toLocaleString()}+ ${subject.subject} MCQs with correct answers and explanations for FPSC, PPSC, SPSC, NTS and CSS tests. Free, updated ${CURRENT_YEAR}.`.slice(0, 160),
    path: `/mcqs/${slug}${page > 1 ? `?page=${page}` : ''}`,
    // Until the backend MCQ endpoint is live there is no question content here.
    noindex: !data,
  });
}

export default async function SubjectMcqsPage({ params, searchParams }: Props) {
  const { subject: slug } = await params;
  const page = pageNum((await searchParams).page);
  const subject = await resolve(slug);
  if (!subject) notFound();

  const data = await getSubjectMcqsServer(subject.subject, page);
  if (page > 1 && !data) notFound();

  const quizHref = `/subjects/${encodeURIComponent(subject.subject)}/quiz`;
  const jobsUsing = (await getJobsServer())
    .filter(j => !isJobClosed(j) && j.subjects.includes(subject.subject))
    .slice(0, 8);

  const ld: Record<string, unknown>[] = [
    breadcrumbLd([
      { name: SITE_NAME, path: '/' },
      { name: 'MCQs', path: '/mcqs' },
      { name: `${subject.subject} MCQs`, path: `/mcqs/${slug}` },
    ]),
  ];
  if (data && data.mcqs.length) {
    ld.push({
      '@context': 'https://schema.org',
      '@type': 'Quiz',
      name: `${subject.subject} MCQs${page > 1 ? ` – Page ${page}` : ''}`,
      about: { '@type': 'Thing', name: subject.subject },
      educationalLevel: 'Competitive exam',
      url: absoluteUrl(`/mcqs/${slug}${page > 1 ? `?page=${page}` : ''}`),
      hasPart: data.mcqs.map(m => ({
        '@type': 'Question',
        eduQuestionType: 'Multiple choice',
        text: m.question,
        suggestedAnswer: m.options.filter((_, i) => i !== m.correct).map(o => ({ '@type': 'Answer', text: o })),
        acceptedAnswer: { '@type': 'Answer', text: m.options[m.correct], ...(m.explanation ? { answerExplanation: { '@type': 'Comment', text: m.explanation } } : {}) },
      })),
    });
  }

  const start = data ? (data.page - 1) * data.perPage : 0;

  return (
    <SiteChrome>
      <JsonLd data={ld} />

      <nav className="ph-crumb" aria-label="Breadcrumb">
        <div style={{ maxWidth: '100%', margin: '0 auto', display: 'flex', alignItems: 'center', gap: 8, fontSize: 13 }}>
          <Link href="/" style={{ color: 'var(--muted)', textDecoration: 'none' }}>Home</Link>
          <ChevronRight size={13} color="var(--muted-light)" />
          <Link href="/mcqs" style={{ color: 'var(--muted)', textDecoration: 'none' }}>MCQs</Link>
          <ChevronRight size={13} color="var(--muted-light)" />
          <span style={{ color: 'var(--dark)', fontWeight: 500 }}>{subject.subject}</span>
        </div>
      </nav>

      <div className="ph-hero" style={{ background: 'var(--dark)', padding: '40px 20px 48px' }}>
        <div style={{ maxWidth: 820, margin: '0 auto', textAlign: 'center' }}>
          <h1 style={{ fontSize: 'clamp(24px, 4vw, 34px)', fontWeight: 800, color: 'white', marginBottom: 12, fontFamily: 'Sora, sans-serif' }}>
            {subject.subject} MCQs with Answers{page > 1 ? ` – Page ${page}` : ''}
          </h1>
          <p style={{ fontSize: 16, color: '#CBD5E1', lineHeight: 1.7, margin: '0 0 20px' }}>
            {subject.mcqCount.toLocaleString()} {subject.subject} questions for FPSC, PPSC, SPSC, NTS and CSS tests, each with the correct answer and a short explanation.
          </p>
          <Link href={quizHref} className="ph-cta" style={{ textDecoration: 'none' }}>
            Take a timed {subject.subject} mock test <ChevronRight size={16} />
          </Link>
        </div>
      </div>

      <div style={{ maxWidth: '95%', margin: '0 auto', padding: '28px 20px 20px' }}>
        {!data ? (
          <div style={{ background: 'var(--white)', border: '1.5px solid var(--border)', borderRadius: 14, padding: 24, textAlign: 'center' }}>
            <p style={{ fontSize: 15, color: 'var(--muted)', margin: '0 0 14px' }}>Practise {subject.subject} MCQs in a timed quiz with instant results.</p>
            <Link href={quizHref} style={{ color: 'var(--primary)', fontWeight: 600 }}>Start the {subject.subject} quiz →</Link>
          </div>
        ) : (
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
        )}

        {data && data.lastPage > 1 && (
          <nav aria-label="Pages" style={{ display: 'flex', flexWrap: 'wrap', gap: 8, justifyContent: 'center', marginTop: 28 }}>
            {page > 1 && <Link rel="prev" href={`/mcqs/${slug}${page - 1 > 1 ? `?page=${page - 1}` : ''}`} style={pagerStyle(false)}>← Previous</Link>}
            {Array.from({ length: data.lastPage }, (_, i) => i + 1)
              .filter(n => n === 1 || n === data.lastPage || Math.abs(n - page) <= 2)
              .map((n, i, arr) => (
                <span key={n} style={{ display: 'contents' }}>
                  {i > 0 && n - arr[i - 1] > 1 && <span style={{ alignSelf: 'center', color: 'var(--muted)' }}>…</span>}
                  <Link href={`/mcqs/${slug}${n > 1 ? `?page=${n}` : ''}`} aria-current={n === page ? 'page' : undefined} style={pagerStyle(n === page)}>{n}</Link>
                </span>
              ))}
            {page < data.lastPage && <Link rel="next" href={`/mcqs/${slug}?page=${page + 1}`} style={pagerStyle(false)}>Next →</Link>}
          </nav>
        )}

        {jobsUsing.length > 0 && (
          <section style={{ marginTop: 40 }}>
            <h2 style={{ fontSize: 20, fontWeight: 700, color: 'var(--dark)', marginBottom: 12 }}>Open jobs that test {subject.subject}</h2>
            <ul style={{ listStyle: 'none', padding: 0, margin: 0, background: 'var(--white)', border: '1.5px solid var(--border)', borderRadius: 14 }}>
              {jobsUsing.map((j, i) => (
                <li key={j.slug} style={{ padding: '12px 18px', borderTop: i ? '1px solid var(--border)' : 'none' }}>
                  <Link href={`/jobs/${j.slug}`} style={{ color: 'var(--dark)', textDecoration: 'none', fontSize: 14, fontWeight: 500 }}>
                    {j.commission} {j.title} ({j.grade})
                  </Link>
                </li>
              ))}
            </ul>
          </section>
        )}
      </div>
    </SiteChrome>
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
