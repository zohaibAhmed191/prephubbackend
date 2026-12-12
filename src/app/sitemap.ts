import type { MetadataRoute } from 'next';
import { getJobsServer, getSubjectMcqsServer, getSubjectsServer } from '@/lib/server-api';
import { COMMISSIONS, SITE_URL, slugify } from '@/lib/site';
import { isJobClosed } from '@/lib/jobStatus';

// Regenerated at most once an hour from live data.
export const revalidate = 3600;

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const [jobs, subjects] = await Promise.all([getJobsServer(), getSubjectsServer()]);
  const now = new Date();
  const newest = jobs.map(j => j.publishDate).filter(Boolean).sort().pop();

  const staticRoutes: MetadataRoute.Sitemap = [
    { url: `${SITE_URL}/`, lastModified: newest || now, changeFrequency: 'daily', priority: 1 },
    { url: `${SITE_URL}/jobs`, lastModified: newest || now, changeFrequency: 'daily', priority: 0.9 },
    { url: `${SITE_URL}/mcqs`, changeFrequency: 'weekly', priority: 0.8 },
    { url: `${SITE_URL}/mock-test`, changeFrequency: 'weekly', priority: 0.6 },
    { url: `${SITE_URL}/typing-test`, changeFrequency: 'monthly', priority: 0.7 },
    { url: `${SITE_URL}/premium`, changeFrequency: 'monthly', priority: 0.6 },
    { url: `${SITE_URL}/about`, changeFrequency: 'monthly', priority: 0.4 },
    { url: `${SITE_URL}/contact`, changeFrequency: 'yearly', priority: 0.3 },
    { url: `${SITE_URL}/advertise`, changeFrequency: 'yearly', priority: 0.2 },
    { url: `${SITE_URL}/privacy-policy`, changeFrequency: 'yearly', priority: 0.1 },
    { url: `${SITE_URL}/terms-of-service`, changeFrequency: 'yearly', priority: 0.1 },
    { url: `${SITE_URL}/disclaimer`, changeFrequency: 'yearly', priority: 0.1 },
  ];

  // Commission landing pages, only those that actually have jobs (others are noindex).
  const commissionRoutes: MetadataRoute.Sitemap = Object.entries(COMMISSIONS)
    .filter(([, c]) => jobs.some(j => j.commission.toUpperCase() === c.code))
    .map(([id]) => ({ url: `${SITE_URL}/jobs/${id}`, lastModified: newest || now, changeFrequency: 'daily', priority: 0.85 }));

  // Subject MCQ pages, only once the backend's public MCQ endpoint is live.
  const mcqEndpointLive = subjects.length > 0 && !!(await getSubjectMcqsServer(subjects[0].subject, 1));
  const subjectRoutes: MetadataRoute.Sitemap = mcqEndpointLive
    ? subjects.map(s => ({ url: `${SITE_URL}/mcqs/${slugify(s.subject)}`, changeFrequency: 'weekly' as const, priority: 0.7 }))
    : [];

  const jobRoutes: MetadataRoute.Sitemap = jobs.map(job => {
    const closed = isJobClosed(job);
    return {
      url: `${SITE_URL}/jobs/${job.slug}`,
      lastModified: job.publishDate || undefined,
      changeFrequency: closed ? 'monthly' : 'daily',
      priority: closed ? 0.4 : job.featured ? 0.8 : 0.7,
    };
  });

  return [...staticRoutes, ...commissionRoutes, ...subjectRoutes, ...jobRoutes];
}
