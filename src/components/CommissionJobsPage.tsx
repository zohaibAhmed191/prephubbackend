import Link from 'next/link';
import type { Metadata } from 'next';
import { ChevronRight } from 'lucide-react';
import SiteChrome from '@/components/SiteChrome';
import JobCard from '@/components/JobCard';
import JsonLd from '@/components/JsonLd';
import { getJobsServer } from '@/lib/server-api';
import { COMMISSIONS, CURRENT_YEAR, SITE_NAME, absoluteUrl, slugify } from '@/lib/site';
import { breadcrumbLd, faqLd, pageMeta } from '@/lib/seo';
import { filterByStatus } from '@/lib/jobStatus';
import { formatDate } from '@/lib/formatDate';

// Server-rendered landing page per commission: /jobs/fpsc, /jobs/spsc, ...
// Targets searches like "FPSC jobs 2026" / "SPSC jobs" with a crawlable list
// of every job, FAQs and links to subject MCQs.

async function load(id: string) {
  const c = COMMISSIONS[id];
  const jobs = (await getJobsServer()).filter(j => j.commission.toUpperCase() === c.code);
  return { c, jobs, active: filterByStatus(jobs, 'active'), upcoming: filterByStatus(jobs, 'upcoming'), closed: filterByStatus(jobs, 'closed') };
}

export async function commissionMetadata(id: string): Promise<Metadata> {
  const { c, jobs, active } = await load(id);
  const n = active.length;
  return pageMeta({
    title: `${c.label ?? c.code} Jobs ${CURRENT_YEAR}: Latest ${c.label ?? c.code} Vacancies, MCQs & Mock Tests`,
    description: `${n > 0 ? `${n} open` : 'Latest'} ${c.label ?? c.code} (${c.name}) jobs ${CURRENT_YEAR} with last dates, eligibility and quota, plus free subject-wise MCQs and timed mock tests to prepare.`.slice(0, 160),
    path: `/jobs/${id}`,
    absoluteTitle: true,
    // No jobs at all yet = thin page; keep it out of Google until it has content.
    noindex: jobs.length === 0,
  });
}

function faqsFor(c: (typeof COMMISSIONS)[string], activeCount: number) {
  return [
    {
      q: `How many ${c.label ?? c.code} jobs are open right now?`,
      a: activeCount > 0
        ? `There are currently ${activeCount} open ${c.label ?? c.code} jobs listed on ${SITE_NAME}, each with its last date, seats, eligibility and quota.`
        : `There are no open ${c.label ?? c.code} jobs listed at the moment. New ${c.label ?? c.code} advertisements are added to ${SITE_NAME} as soon as they are published.`,
    },
    {
      q: `How do I apply for ${c.label ?? c.code} jobs?`,
      a: `Applications are submitted on the official ${c.name} website${c.site ? ` (${c.site.replace('https://', '')})` : ''} before the last date. Each job page on ${SITE_NAME} links to the official source and summarises eligibility, age limit and quota.`,
    },
    {
      q: `How can I prepare for the ${c.label ?? c.code} test?`,
      a: `Most ${c.label ?? c.code} recruitment tests are multiple-choice. Practise the subjects listed on each job page with ${SITE_NAME}'s free MCQs with answers and explanations, then take timed mock tests to check your speed and accuracy.`,
    },
    {
      q: `Is ${SITE_NAME} free?`,
      a: `Yes. Job alerts, MCQs with answers and mock tests on ${SITE_NAME} are free. Create a free account to save your mock test results and track progress.`,
    },
  ];
}

export default async function CommissionJobsPage({ id }: { id: string }) {
  const { c, active, upcoming, closed } = await load(id);
  const faqs = faqsFor(c, active.length);

  // Most common exam subjects across this commission's jobs -> subject MCQ pages.
  const subjectCount = new Map<string, number>();
  [...active, ...closed].forEach(j => j.subjects.forEach(s => subjectCount.set(s, (subjectCount.get(s) || 0) + 1)));
  const topSubjects = [...subjectCount.entries()].sort((a, b) => b[1] - a[1]).slice(0, 12).map(([s]) => s);

  const itemList = {
    '@context': 'https://schema.org',
    '@type': 'ItemList',
    name: `${c.label ?? c.code} Jobs ${CURRENT_YEAR}`,
    itemListElement: active.slice(0, 50).map((j, i) => ({
      '@type': 'ListItem', position: i + 1, url: absoluteUrl(`/jobs/${j.slug}`), name: `${j.title} (${j.grade})`,
    })),
  };

  return (
    <SiteChrome>
      <JsonLd data={[
        breadcrumbLd([{ name: SITE_NAME, path: '/' }, { name: 'Jobs', path: '/jobs' }, { name: `${c.label ?? c.code} Jobs`, path: `/jobs/${id}` }]),
        itemList,
        faqLd(faqs),
      ]} />

      <nav className="ph-crumb" aria-label="Breadcrumb">
        <div style={{ maxWidth: '100%', margin: '0 auto', display: 'flex', alignItems: 'center', gap: 8, fontSize: 13 }}>
          <Link href="/" style={{ color: 'var(--muted)', textDecoration: 'none' }}>Home</Link>
          <ChevronRight size={13} color="var(--muted-light)" />
          <Link href="/jobs" style={{ color: 'var(--muted)', textDecoration: 'none' }}>Jobs</Link>
          <ChevronRight size={13} color="var(--muted-light)" />
          <span style={{ color: 'var(--dark)', fontWeight: 500 }}>{c.label ?? c.code} Jobs</span>
        </div>
      </nav>

      <div className="ph-hero" style={{ background: 'var(--dark)', padding: '44px 20px 52px' }}>
        <div style={{ maxWidth: 820, margin: '0 auto', textAlign: 'center' }}>
          <h1 style={{ fontSize: 'clamp(26px, 4vw, 36px)', fontWeight: 800, color: 'white', marginBottom: 12, fontFamily: 'Sora, sans-serif' }}>
            {c.label ?? c.code} Jobs {CURRENT_YEAR}
          </h1>
          <p style={{ fontSize: 16, color: '#CBD5E1', lineHeight: 1.7, margin: 0 }}>
            Latest {c.name} vacancies for {c.region}: last dates, seats, eligibility and quota for every post,
            with free MCQs and mock tests to prepare for the {c.label ?? c.code} test.
          </p>
        </div>
      </div>

      <div style={{ maxWidth: '95%', margin: '0 auto', padding: '32px 20px 20px' }}>
        <h2 style={{ fontSize: 22, fontWeight: 700, color: 'var(--dark)', marginBottom: 16 }}>
          Open {c.label ?? c.code} jobs ({active.length})
        </h2>
        {active.length === 0 ? (
          <p style={{ fontSize: 15, color: 'var(--muted)', background: 'var(--white)', border: '1.5px solid var(--border)', borderRadius: 14, padding: 24 }}>
            No {c.label ?? c.code} jobs are open right now. Browse <Link href="/jobs" style={{ color: 'var(--primary)' }}>all government jobs</Link> or keep practising <Link href="/mcqs" style={{ color: 'var(--primary)' }}>MCQs</Link> so you are ready for the next advertisement.
          </p>
        ) : (
          <div className="job-grid-equal" style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(300px, 1fr))', gap: 16 }}>
            {active.map(job => <JobCard key={job.slug} job={job} />)}
          </div>
        )}

        {upcoming.length > 0 && (
          <section style={{ marginTop: 40 }}>
            <h2 style={{ fontSize: 22, fontWeight: 700, color: 'var(--dark)', marginBottom: 6 }}>
              Upcoming {c.label ?? c.code} jobs ({upcoming.length})
            </h2>
            <p style={{ fontSize: 15, color: 'var(--muted)', marginBottom: 16 }}>
              Advertisements expected soon. Start preparing now: MCQs and prep material are already available.
            </p>
            <div className="job-grid-equal" style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(300px, 1fr))', gap: 16 }}>
              {upcoming.map(job => <JobCard key={job.slug} job={job} />)}
            </div>
          </section>
        )}

        {topSubjects.length > 0 && (
          <section style={{ marginTop: 40 }}>
            <h2 style={{ fontSize: 22, fontWeight: 700, color: 'var(--dark)', marginBottom: 8 }}>Prepare for the {c.label ?? c.code} test</h2>
            <p style={{ fontSize: 15, color: 'var(--muted)', marginBottom: 16 }}>
              Subjects that appear most often in current {c.label ?? c.code} job tests. Each page has MCQs with answers and explanations.
            </p>
            <div style={{ display: 'flex', flexWrap: 'wrap', gap: 10 }}>
              {topSubjects.map(s => (
                <Link key={s} href={`/mcqs/${slugify(s)}`} style={{ padding: '9px 16px', borderRadius: 999, border: '1.5px solid var(--border)', background: 'var(--white)', color: 'var(--primary)', fontSize: 14, fontWeight: 600, textDecoration: 'none' }}>
                  {s} MCQs
                </Link>
              ))}
            </div>
          </section>
        )}

        {closed.length > 0 && (
          <section style={{ marginTop: 40 }}>
            <h2 style={{ fontSize: 22, fontWeight: 700, color: 'var(--dark)', marginBottom: 12 }}>Recently closed {c.label ?? c.code} jobs</h2>
            <ul style={{ listStyle: 'none', padding: 0, margin: 0, background: 'var(--white)', border: '1.5px solid var(--border)', borderRadius: 14 }}>
              {closed.slice(0, 30).map((j, i) => (
                <li key={j.slug} style={{ padding: '12px 18px', borderTop: i ? '1px solid var(--border)' : 'none', display: 'flex', justifyContent: 'space-between', gap: 12, flexWrap: 'wrap' }}>
                  <Link href={`/jobs/${j.slug}`} style={{ color: 'var(--dark)', textDecoration: 'none', fontSize: 14, fontWeight: 500 }}>{j.title} ({j.grade})</Link>
                  <span style={{ fontSize: 13, color: 'var(--muted)' }}>Closed {formatDate(j.lastDate)}</span>
                </li>
              ))}
            </ul>
          </section>
        )}

        <section style={{ marginTop: 40 }}>
          <h2 style={{ fontSize: 22, fontWeight: 700, color: 'var(--dark)', marginBottom: 12 }}>{c.label ?? c.code} jobs: frequently asked questions</h2>
          {faqs.map(f => (
            <details key={f.q} style={{ background: 'var(--white)', border: '1.5px solid var(--border)', borderRadius: 14, padding: '14px 18px', marginBottom: 10 }}>
              <summary style={{ fontSize: 15, fontWeight: 600, color: 'var(--dark)', cursor: 'pointer' }}>{f.q}</summary>
              <p style={{ fontSize: 14, color: 'var(--muted)', lineHeight: 1.7, margin: '10px 0 0' }}>{f.a}</p>
            </details>
          ))}
        </section>

        <p style={{ fontSize: 14, color: 'var(--muted)', marginTop: 28 }}>
          Other commissions:{' '}
          {Object.entries(COMMISSIONS).filter(([k]) => k !== id).map(([k, v], i) => (
            <span key={k}>{i ? ' · ' : ''}<Link href={`/jobs/${k}`} style={{ color: 'var(--primary)', textDecoration: 'none' }}>{v.label ?? v.code} jobs</Link></span>
          ))}
        </p>
      </div>
    </SiteChrome>
  );
}
