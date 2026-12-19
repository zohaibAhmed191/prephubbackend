import { ImageResponse } from 'next/og';
import { getJobServer } from '@/lib/server-api';
import { formatDate } from '@/lib/formatDate';

// Per-job share image: shows the post, commission, grade, seats and last date
// so links shared on WhatsApp / Facebook get far more clicks.
export const alt = 'Job details on PrepHub PK';
export const size = { width: 1200, height: 630 };
export const contentType = 'image/png';

export default async function Image({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const job = await getJobServer(slug);
  const title = job?.title ?? 'Government Job';
  const facts = job
    ? [job.commission, job.grade, job.seats ? `${job.seats} post${job.seats > 1 ? 's' : ''}` : '', job.upcoming || !job.lastDate ? 'Advert expected soon' : `Last date ${formatDate(job.lastDate)}`]
        .filter(Boolean)
    : [];

  return new ImageResponse(
    (
      <div style={{ width: '100%', height: '100%', display: 'flex', flexDirection: 'column', justifyContent: 'space-between', padding: 72, background: 'linear-gradient(135deg, #0F172A 0%, #1E3A8A 100%)', color: 'white', fontFamily: 'sans-serif' }}>
        <div style={{ display: 'flex', fontSize: 34, fontWeight: 800 }}>PrepHub<span style={{ color: '#A5B4FC' }}>PK</span></div>
        <div style={{ display: 'flex', flexDirection: 'column' }}>
          <div style={{ fontSize: title.length > 40 ? 58 : 72, fontWeight: 800, lineHeight: 1.1 }}>{title}</div>
          <div style={{ display: 'flex', flexWrap: 'wrap', gap: 14, marginTop: 28 }}>
            {facts.map(f => (
              <div key={f} style={{ display: 'flex', fontSize: 30, padding: '10px 22px', borderRadius: 999, background: 'rgba(255,255,255,0.12)', color: '#E2E8F0' }}>{f}</div>
            ))}
          </div>
        </div>
        <div style={{ fontSize: 28, color: '#A5B4FC' }}>Eligibility, how to apply & free MCQs · prephubpk.com</div>
      </div>
    ),
    size,
  );
}
