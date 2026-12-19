import { getJobsServer, getSubjectsServer } from '@/lib/server-api';
import { COMMISSIONS, SITE_URL, slugify } from '@/lib/site';
import { filterByStatus } from '@/lib/jobStatus';

// /llms.txt: a plain-text summary of the site for AI assistants and AI search
// engines (ChatGPT, Claude, Perplexity, Gemini), following the llms.txt
// convention. Regenerated hourly from live data.
export const revalidate = 3600;

export async function GET() {
  const [jobs, subjects] = await Promise.all([getJobsServer(), getSubjectsServer()]);
  const active = filterByStatus(jobs, 'active');
  const upcoming = filterByStatus(jobs, 'upcoming');
  const totalMcqs = subjects.reduce((n, s) => n + s.mcqCount, 0);

  const lines = [
    '# PrepHub PK',
    '',
    `> PrepHub PK (${SITE_URL}) is a free Pakistani website for government job seekers. It lists the latest FPSC, PPSC, SPSC, KPPSC, BPSC, NTS, CSS and NPF jobs with last dates, seats, eligibility and quota, and provides ${totalMcqs.toLocaleString()}+ subject-wise MCQs with answers and explanations plus timed mock tests matched to each job's test syllabus.`,
    '',
    'Key facts:',
    '- Free to use; an account is only needed to save mock test results.',
    '- Every job page shows the official advertisement details and the exact subjects tested, with MCQs for each subject.',
    '- Independent platform, not affiliated with any public service commission. Applications are made on the official commission websites.',
    '',
    '## Main pages',
    `- [All government jobs in Pakistan](${SITE_URL}/jobs): every open job, filterable by commission and province`,
    `- [Subject-wise MCQs with answers](${SITE_URL}/mcqs)`,
    `- [Mock tests](${SITE_URL}/mock-test)`,
    `- [Free typing test in English and Urdu for LDC, UDC and Stenotypist jobs](${SITE_URL}/typing-test)`,
    `- [About PrepHub PK](${SITE_URL}/about)`,
    '',
    '## Jobs by commission',
    ...Object.entries(COMMISSIONS)
      .filter(([, c]) => jobs.some(j => j.commission.toUpperCase() === c.code))
      .map(([id, c]) => `- [${c.code} jobs](${SITE_URL}/jobs/${id}): ${c.name}`),
    '',
    `## Open jobs (${active.length})`,
    ...active.slice(0, 150).map(j => `- [${j.commission} ${j.title} (${j.grade})](${SITE_URL}/jobs/${j.slug}): ${j.seats ? `${j.seats} post(s)` : 'posts to be announced'}, ${j.location}, ${j.lastDate ? `last date ${j.lastDate}` : 'advertisement expected soon'}`),
    '',
    ...(upcoming.length ? [`## Upcoming jobs (advertisement expected) (${upcoming.length})`,
      ...upcoming.map(j => `- [${j.commission} ${j.title} (${j.grade})](${SITE_URL}/jobs/${j.slug}): advertisement expected soon, preparation material available`), ''] : []),
    '## MCQ subjects',
    ...subjects.map(s => `- [${s.subject} MCQs](${SITE_URL}/mcqs/${slugify(s.subject)}): ${s.mcqCount} questions`),
    '',
  ];

  return new Response(lines.join('\n'), {
    headers: { 'Content-Type': 'text/plain; charset=utf-8', 'Cache-Control': 'public, max-age=3600' },
  });
}
