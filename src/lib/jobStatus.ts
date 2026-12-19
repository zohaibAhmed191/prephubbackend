// Single source of truth for "is this job still open?".
//
// A job's lastDate is a plain calendar date (YYYY-MM-DD). Applications stay
// open for the whole of that day, so a job only counts as closed from the
// day AFTER its last date. Dates are compared in Pakistan time (PKT, UTC+5)
// so a visitor's own timezone can't flip a job early or late.

type WithLastDate = { lastDate: string | null | undefined; upcoming?: boolean };

/** Upcoming = advertisement expected but not published yet (no last date). */
export function isUpcoming(job: WithLastDate): boolean {
  return !!job.upcoming || !job.lastDate;
}

function todayInPakistan(): string {
  // en-CA formats as YYYY-MM-DD, which compares correctly as a string.
  return new Intl.DateTimeFormat('en-CA', {
    timeZone: 'Asia/Karachi', year: 'numeric', month: '2-digit', day: '2-digit',
  }).format(new Date());
}

/** Whole days from today (PKT) to the last date: 0 = last day today, negative = closed. */
export function daysLeft(job: WithLastDate): number {
  if (!job.lastDate) return Infinity;
  const toUtcDay = (ymd: string) => {
    const [y, m, d] = ymd.slice(0, 10).split('-').map(Number);
    return Date.UTC(y, m - 1, d);
  };
  return Math.round((toUtcDay(job.lastDate) - toUtcDay(todayInPakistan())) / 86_400_000);
}

export function isJobClosed(job: WithLastDate): boolean {
  return daysLeft(job) < 0;
}

export type JobStatusFilter = 'active' | 'upcoming' | 'closed';

export function filterByStatus<T extends WithLastDate>(jobs: T[], status: JobStatusFilter): T[] {
  // Active = open adverts; Upcoming = advert expected; Closed = last date passed.
  const list = jobs.filter(j =>
    status === 'upcoming' ? isUpcoming(j)
      : status === 'closed' ? !isUpcoming(j) && isJobClosed(j)
        : !isUpcoming(j) && !isJobClosed(j));
  // Active: soonest deadline first (already the API's order). Closed: most recently closed first.
  return status === 'closed'
    ? [...list].sort((a, b) => String(b.lastDate).localeCompare(String(a.lastDate)))
    : list;
}

/** Short label for cards and the job header. */
export function deadlineLabel(job: WithLastDate): string {
  if (isUpcoming(job)) return 'Advert expected soon';
  const d = daysLeft(job);
  if (d < 0) return 'Closed';
  if (d === 0) return 'Last day today';
  if (d === 1) return '1 day left';
  return `${d} days left`;
}
