import type { Metadata } from 'next';
import JobsClient from './JobsClient';
import JsonLd from '@/components/JsonLd';
import { getJobsServer } from '@/lib/server-api';
import { breadcrumbLd, pageMeta } from '@/lib/seo';
import { CURRENT_YEAR, SITE_NAME, absoluteUrl } from '@/lib/site';
import { filterByStatus } from '@/lib/jobStatus';

export const revalidate = 60;

export const metadata: Metadata = pageMeta({
  title: `Latest Government Jobs in Pakistan ${CURRENT_YEAR}: FPSC, PPSC, SPSC & NTS`,
  description: `All open government jobs in Pakistan ${CURRENT_YEAR} in one list: FPSC, PPSC, SPSC, KPPSC, BPSC, NTS and CSS posts with last dates, seats, eligibility and free MCQs.`,
  path: '/jobs',
});

export default async function Page({ searchParams }: { searchParams: Promise<{ q?: string; status?: string }> }) {
  const sp = await searchParams;
  const jobs = await getJobsServer();
  const active = filterByStatus(jobs, 'active');
  return (
    <>
      <JsonLd data={[
        breadcrumbLd([{ name: SITE_NAME, path: '/' }, { name: 'Jobs', path: '/jobs' }]),
        {
          '@context': 'https://schema.org',
          '@type': 'ItemList',
          name: `Government Jobs in Pakistan ${CURRENT_YEAR}`,
          itemListElement: active.slice(0, 100).map((j, i) => ({
            '@type': 'ListItem', position: i + 1, url: absoluteUrl(`/jobs/${j.slug}`), name: `${j.commission} ${j.title} (${j.grade})`,
          })),
        },
      ]} />
      <JobsClient
        initialJobs={jobs}
        initialQuery={typeof sp.q === 'string' ? sp.q : ''}
        initialStatus={sp.status === 'closed' || sp.status === 'upcoming' ? sp.status : 'active'}
      />
    </>
  );
}
