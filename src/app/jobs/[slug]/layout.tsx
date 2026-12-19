import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { formatDate } from '@/lib/formatDate';
import { getJobServer } from '@/lib/server-api';
import { SITE_NAME, absoluteUrl } from '@/lib/site';

// Sets <title>, meta description, canonical and Open Graph for each job.
// Uses the admin's own SEO title/description when filled in, otherwise a
// default built from the job's details. Shares its fetch with ./page.tsx.

function clean(value: string | null | undefined): string {
  return (value ?? '').replace(/\s+/g, ' ').trim();
}

function truncate(text: string, max: number): string {
  if (text.length <= max) return text;
  return text.slice(0, max - 1).replace(/\s+\S*$/, '') + '…';
}

export async function generateMetadata(
  { params }: { params: Promise<{ slug: string }> }
): Promise<Metadata> {
  const { slug } = await params;
  const job = await getJobServer(slug);

  if (!job) {
    return { title: { absolute: `Job Not Found | ${SITE_NAME}` }, robots: { index: false } };
  }

  const jobTitle = clean(job.title);
  const commission = clean(job.commission);
  const grade = clean(job.grade);
  const year = (job.publishDate || job.lastDate || '').slice(0, 4) || String(new Date().getFullYear());

  // e.g. "SPSC Assistant Conservator Jobs 2026 BPS-17 | Apply & MCQs"
  const defaultTitle = truncate(
    `${commission ? commission + ' ' : ''}${jobTitle} Jobs ${year}${grade && !jobTitle.includes(grade) ? ' ' + grade : ''} | Apply & MCQs`,
    65,
  );

  const parts = [
    `${commission ? commission + ' ' : ''}${jobTitle}${grade ? ` (${grade})` : ''} jobs ${year}`,
    job.department ? `in ${clean(job.department).split(',')[0]}` : '',
  ].filter(Boolean).join(' ');
  const seatsText = job.seats ? ` ${job.seats} post${job.seats > 1 ? 's' : ''}.` : '';
  const lastDateText = job.upcoming || !job.lastDate
    ? ' Advertisement expected soon: start preparing now.'
    : ` Last date: ${formatDate(clean(job.lastDate))}.`;
  const defaultDescription = truncate(
    `${parts}.${seatsText}${lastDateText} Eligibility, quota, how to apply, plus ${job.mcqCount ? job.mcqCount.toLocaleString() + ' ' : ''}free MCQs and mock tests.`,
    160,
  );

  const title = clean(job.metaTitle) || defaultTitle;
  const description = clean(job.metaDescription) || defaultDescription;
  const url = absoluteUrl(`/jobs/${job.slug || slug}`);

  return {
    // `absolute` stops the site-wide "| PrepHub PK" template being appended.
    title: { absolute: title },
    description,
    alternates: { canonical: url },
    openGraph: {
      title, description, url, type: 'article', siteName: SITE_NAME, locale: 'en_PK',
      ...(job.publishDate ? { publishedTime: job.publishDate } : {}),
    },
    twitter: { card: 'summary_large_image', title, description },
  };
}

export default function JobLayout({ children }: { children: ReactNode }) {
  return children;
}
