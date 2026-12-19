'use client';
import type { JobStatusFilter } from '@/lib/jobStatus';

interface Props {
  value: JobStatusFilter;
  onChange: (value: JobStatusFilter) => void;
  activeCount?: number;
  closedCount?: number;
  /** Shown only when there is at least one upcoming job (or it is selected). */
  upcomingCount?: number;
}

// Segmented "Active | Closed" switch used wherever jobs are listed.
export default function JobStatusToggle({ value, onChange, activeCount, closedCount, upcomingCount }: Props) {
  const options: { key: JobStatusFilter; label: string; count?: number }[] = [
    { key: 'active', label: 'Active', count: activeCount },
    ...((upcomingCount ?? 0) > 0 || value === 'upcoming'
      ? [{ key: 'upcoming' as const, label: 'Upcoming', count: upcomingCount }] : []),
    { key: 'closed', label: 'Closed', count: closedCount },
  ];
  return (
    <div role="tablist" aria-label="Job status" style={{
      display: 'inline-flex', padding: 4, gap: 4, borderRadius: 10,
      background: 'var(--white)', border: '1.5px solid var(--border)',
    }}>
      {options.map(o => {
        const selected = value === o.key;
        return (
          <button
            key={o.key}
            type="button"
            role="tab"
            aria-selected={selected}
            onClick={() => onChange(o.key)}
            style={{
              display: 'inline-flex', alignItems: 'center', gap: 6,
              padding: '7px 14px', borderRadius: 7, border: 'none', cursor: 'pointer',
              fontSize: 13, fontWeight: 600, fontFamily: 'DM Sans, sans-serif',
              background: selected ? (o.key === 'active' ? 'var(--primary)' : o.key === 'upcoming' ? '#D97706' : 'var(--dark)') : 'transparent',
              color: selected ? 'white' : 'var(--muted)',
              transition: 'all 0.15s ease',
            }}
          >
            {o.key === 'active' && (
              <span style={{ width: 7, height: 7, borderRadius: '50%', background: selected ? '#86EFAC' : 'var(--success)' }} />
            )}
            {o.key === 'upcoming' && (
              <span style={{ width: 7, height: 7, borderRadius: '50%', background: selected ? '#FDE68A' : '#F59E0B' }} />
            )}
            {o.label}
            {typeof o.count === 'number' && (
              <span style={{
                fontSize: 11, fontWeight: 700, padding: '1px 7px', borderRadius: 10,
                background: selected ? 'rgba(255,255,255,0.2)' : 'var(--bg)',
                color: selected ? 'white' : 'var(--muted)',
              }}>{o.count}</span>
            )}
          </button>
        );
      })}
    </div>
  );
}
