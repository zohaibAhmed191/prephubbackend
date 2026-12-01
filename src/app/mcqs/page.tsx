import type { Metadata } from 'next';
import McqsClient from './McqsClient';
import { getSubjectsServer } from '@/lib/server-api';
import { pageMeta } from '@/lib/seo';
import { CURRENT_YEAR } from '@/lib/site';

export const revalidate = 3600;

export const metadata: Metadata = pageMeta({
  title: `MCQs with Answers ${CURRENT_YEAR}: Subject-wise MCQs for FPSC, PPSC, SPSC & NTS`,
  description: 'Free subject-wise MCQs with answers and explanations: English, General Knowledge, Pakistan Studies, Islamic Studies, Mathematics, Computer Science and more, for every government test.',
  path: '/mcqs',
});

export default async function Page() {
  const subjects = await getSubjectsServer();
  return <McqsClient initialSubjects={subjects} />;
}
