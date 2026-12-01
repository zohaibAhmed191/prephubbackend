import type { Metadata } from 'next';
import HomeClient from './HomeClient';
import { getJobsServer, getSubjectsServer } from '@/lib/server-api';
import { pageMeta } from '@/lib/seo';
import { CURRENT_YEAR } from '@/lib/site';

// Server Component: loads jobs + subjects on the server so the homepage HTML
// already contains every job card and subject link for search engines.
export const revalidate = 300;

export const metadata: Metadata = pageMeta({
  title: `Govt Jobs in Pakistan ${CURRENT_YEAR}: FPSC, PPSC, SPSC Jobs & MCQs | PrepHub PK`,
  description: `Latest FPSC, PPSC, SPSC, KPPSC, NTS and CSS government jobs in Pakistan ${CURRENT_YEAR}, with free subject-wise MCQs with answers and timed mock tests for every job.`,
  path: '/',
  absoluteTitle: true,
});

export default async function Page() {
  const [jobs, subjects] = await Promise.all([getJobsServer(), getSubjectsServer()]);
  return <HomeClient initialJobs={jobs} initialSubjects={subjects} />;
}
