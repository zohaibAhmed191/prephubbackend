import { notFound } from 'next/navigation';
import JsonLd from '@/components/JsonLd';
import { getJobServer, getJobsServer, htmlToText } from '@/lib/server-api';
import { breadcrumbLd } from '@/lib/seo';
import { SITE_NAME, absoluteUrl } from '@/lib/site';
import { isJobClosed, isUpcoming } from '@/lib/jobStatus';
import type { Job } from '@/lib/api';
import JobDetailClient, { type RelatedJob } from './JobDetailClient';

// Server Component: the job is fetched on the server, so the title, details,
// requirements and quota are in the HTML that Google downloads (before this,
// crawlers only saw "Loading job details..."). Unknown slugs return a real 404.

const REGION: Record<string, { region: string; locality?: string }> = {
  Federal: { region: 'Islamabad Capital Territory', locality: 'Islamabad' },
  Punjab: { region: 'Punjab' },
  Sindh: { region: 'Sindh' },
  KPK: { region: 'Khyber Pakhtunkhwa' },
  Balochistan: { region: 'Balochistan' },
  'Gilgit Baltistan': { region: 'Gilgit-Baltistan' },
};

/** "A, A, Government of Sindh" -> "A, Government of Sindh" */
function cleanDepartment(dept: string): string {
  const seen = new Set<string>();
  return dept
    .split(',')
    .map(p => p.trim())
    .filter(p => p && !seen.has(p.toLowerCase()) && seen.add(p.toLowerCase()))
    .join(', ');
}

function jobPostingLd(job: Job) {
  const loc = REGION[job.location] ?? { region: job.location };
  const description = [job.description, job.requirements ? `<h3>Requirements</h3>${job.requirements}` : '']
    .filter(Boolean)
    .join('');
  return {
    '@context': 'https://schema.org',
    '@type': 'JobPosting',
    title: `${job.title}${job.grade ? ` (${job.grade})` : ''}`,
    description: description || htmlToText(`${job.title} in ${job.department}`),
    identifier: { '@type': 'PropertyValue', name: job.commission, value: String(job.id) },
    datePosted: job.publishDate || undefined,
    validThrough: job.lastDate ? `${job.lastDate.slice(0, 10)}T23:59:59+05:00` : undefined,
    employmentType: 'FULL_TIME',
    totalJobOpenings: job.seats || undefined,
    hiringOrganization: {
      '@type': 'GovernmentOrganization',
      name: cleanDepartment(job.department) || job.commission,
      ...(job.sourceUrl ? { sameAs: job.sourceUrl } : {}),
    },
    jobLocation: {
      '@type': 'Place',
      address: {
        '@type': 'PostalAddress',
        ...(loc.locality ? { addressLocality: loc.locality } : {}),
        addressRegion: loc.region,
        addressCountry: 'PK',
      },
    },
    directApply: false,
    url: absoluteUrl(`/jobs/${job.slug}`),
  };
}

export default async function JobPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const job = await getJobServer(slug);
  if (!job) notFound();

  // Only a few sample MCQs are shown on this page; sending all ~1,500 to the
  // browser made the page very heavy. The quiz loads its own questions.
  const pageJob: Job = { ...job, mcqs: (job.mcqs ?? []).slice(0, 4) };

  const all = await getJobsServer();
  const related: RelatedJob[] = all
    .filter(j => j.slug !== job.slug && j.commission === job.commission && !isJobClosed(j))
    .slice(0, 6)
    .map(({ slug: s, title, grade, commission, lastDate }) => ({ slug: s, title, grade, commission, lastDate }));

  const ld: Record<string, unknown>[] = [
    breadcrumbLd([
      { name: SITE_NAME, path: '/' },
      { name: 'Jobs', path: '/jobs' },
      { name: `${job.commission} Jobs`, path: `/jobs/${job.commission.toLowerCase()}` },
      { name: job.title, path: `/jobs/${job.slug}` },
    ]),
  ];
  // Google wants JobPosting markup removed once a job has expired.
  // Upcoming jobs are not open postings yet, so they get no JobPosting markup either.
  if (!isJobClosed(job) && !isUpcoming(job)) ld.unshift(jobPostingLd(job));

  return (
    <>
      <JsonLd data={ld} />
      <JobDetailClient slug={slug} initialJob={pageJob} related={related} />
    </>
  );
}
