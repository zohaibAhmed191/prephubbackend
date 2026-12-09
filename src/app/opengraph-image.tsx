import { ImageResponse } from 'next/og';

// Default social share image (WhatsApp, Facebook, X, LinkedIn) for every page
// that doesn't have its own. Pages inherit it automatically.
export const alt = 'PrepHub PK: Government jobs in Pakistan, MCQs and mock tests';
export const size = { width: 1200, height: 630 };
export const contentType = 'image/png';

export default function Image() {
  return new ImageResponse(
    (
      <div style={{ width: '100%', height: '100%', display: 'flex', flexDirection: 'column', justifyContent: 'space-between', padding: 72, background: 'linear-gradient(135deg, #0F172A 0%, #1E3A8A 100%)', color: 'white', fontFamily: 'sans-serif' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: 20 }}>
          <div style={{ width: 84, height: 84, borderRadius: 22, background: 'linear-gradient(135deg, #1B4FD8, #6366F1)', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
            <svg width="56" height="56" viewBox="0 0 56 56"><path d="M14 30 L24 40 L42 18" fill="none" stroke="white" strokeWidth="6" strokeLinecap="round" strokeLinejoin="round" /><path d="M35 17 L43 17 L43 25" fill="none" stroke="white" strokeWidth="5" strokeLinecap="round" strokeLinejoin="round" /></svg>
          </div>
          <div style={{ display: 'flex', fontSize: 44, fontWeight: 800 }}>PrepHub<span style={{ color: '#A5B4FC' }}>PK</span></div>
        </div>
        <div style={{ display: 'flex', flexDirection: 'column' }}>
          <div style={{ fontSize: 68, fontWeight: 800, lineHeight: 1.1 }}>Government Jobs in Pakistan</div>
          <div style={{ fontSize: 36, color: '#CBD5E1', marginTop: 18 }}>FPSC · PPSC · SPSC · NTS · CSS jobs, MCQs with answers & mock tests</div>
        </div>
        <div style={{ fontSize: 28, color: '#A5B4FC' }}>www.prephubpk.com · Free</div>
      </div>
    ),
    size,
  );
}
