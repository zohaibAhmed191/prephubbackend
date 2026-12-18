import { cache } from 'react';
import type { Job, Subject, Mcq } from '@/lib/api';

// Server-side data access for Server Components, generateMetadata, the
// sitemap and JSON-LD. Talks to the Laravel backend directly (never through
// the browser) so pages can be rendered with real content in the first HTML
// response, which is what search engines index.

const BACKEND_URL = (process.env.BACKEND_URL || 'http://localhost:8000').replace(/\/$/, '');

async function getJson<T>(path: string, revalidate: number): Promise<T | null> {
  try {
    const res = await fetch(`${BACKEND_URL}/api${path}`, {
      // Secret shared only between Vercel and the backend; the backend
      // rejects API calls without it, so it cannot be used directly.
      headers: { Accept: 'application/json', 'X-PH-Key': process.env.FRONTEND_API_KEY || '' },
      next: { revalidate },
    });
    if (!res.ok) return null;
    return (await res.json()) as T;
  } catch {
    return null;
  }
}

/** All published jobs (list shape, no MCQs). Cached for 5 minutes. */
export const getJobsServer = cache(async (): Promise<Job[]> => {
  const data = await getJson<{ jobs: Job[] }>('/jobs', 60);
  return Array.isArray(data?.jobs) ? data!.jobs : [];
});

/** One job by slug, including its MCQs. Cached for 5 minutes. */
export const getJobServer = cache(async (slug: string): Promise<Job | null> => {
  const data = await getJson<{ job: Job }>(`/jobs/${encodeURIComponent(slug)}`, 60);
  return data?.job ?? null;
});

export const getSubjectsServer = cache(async (): Promise<Subject[]> => {
  const data = await getJson<{ subjects: Subject[] }>('/subjects', 600);
  return Array.isArray(data?.subjects) ? data!.subjects : [];
});

export type SubjectMcqPage = {
  subject: string;
  page: number;
  lastPage: number;
  total: number;
  perPage: number;
  mcqs: Pick<Mcq, 'id' | 'question' | 'options' | 'correct' | 'explanation'>[];
};

/** Public, paginated MCQs (with answers) for one subject. Needs the backend
 *  route GET /api/subjects/{subject}/mcqs. Returns null if it is missing. */
export const getSubjectMcqsServer = cache(async (subject: string, page: number): Promise<SubjectMcqPage | null> => {
  return getJson<SubjectMcqPage>(`/subjects/${encodeURIComponent(subject)}/mcqs?page=${page}`, 3600);
});

/** Strip HTML to plain text (for meta descriptions and JSON-LD fallbacks). */
export function htmlToText(html: string | null | undefined): string {
  return (html ?? '')
    .replace(/<\s*(br|\/p|\/li|\/h\d)\s*\/?>/gi, ' ')
    .replace(/<[^>]+>/g, '')
    .replace(/&nbsp;/g, ' ')
    .replace(/&amp;/g, '&')
    .replace(/&quot;/g, '"')
    .replace(/&#39;|&apos;/g, "'")
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/\s+/g, ' ')
    .trim();
}
