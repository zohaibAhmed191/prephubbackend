'use client';
import Link from 'next/link';


export default function Footer() {
  return (
    <footer className="ph-footer" data-reveal style={{ background: 'var(--dark)', color: 'white' }}>
      <div style={{ maxWidth: '100%', margin: '0 auto', padding: '60px 20px 40px' }}>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(200px, 1fr))', gap: 40, marginBottom: 48 }}>
          {/* Brand */}
          <div>
            <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 16 }}>
              {/* Same brand mark as the navbar logo */}
              <svg width={38} height={38} viewBox="0 0 56 56" aria-hidden="true" style={{ flexShrink: 0 }}>
                <defs>
                  <linearGradient id="phMarkGradFooter" x1="0" y1="0" x2="1" y2="1">
                    <stop offset="0%" stopColor="#1B4FD8" />
                    <stop offset="100%" stopColor="#6366F1" />
                  </linearGradient>
                </defs>
                <rect width="56" height="56" rx="15" fill="url(#phMarkGradFooter)" />
                <path d="M14 30 L24 40 L42 18" fill="none" stroke="#fff" strokeWidth="5" strokeLinecap="round" strokeLinejoin="round" />
                <path d="M35 17 L43 17 L43 25" fill="none" stroke="#fff" strokeWidth="4" strokeLinecap="round" strokeLinejoin="round" />
              </svg>
              <span style={{ fontFamily: 'Sora, sans-serif', fontWeight: 700, fontSize: 19, letterSpacing: '-0.3px', display: 'inline-flex', alignItems: 'center', gap: 6 }}>
                <span>Prep<span style={{ color: '#818CF8' }}>Hub</span></span>
                <span style={{ fontSize: 10, fontWeight: 700, letterSpacing: '1px', color: '#C7D2FE', background: 'rgba(99,102,241,0.18)', border: '1px solid rgba(129,140,248,0.35)', borderRadius: 999, padding: '2px 7px' }}>PK</span>
              </span>
            </div>
            <p style={{ fontSize: 14, color: '#94A3B8', lineHeight: 1.7, marginBottom: 20 }}>
              A free platform for government job preparation in Pakistan. Find jobs, study material, and take mock tests, all in one place.
            </p>
            {/* Social links temporarily hidden until real accounts are ready. */}
          </div>

          {/* Jobs by Commission */}
          <div>
            <h4 style={{ fontSize: 14, fontWeight: 600, marginBottom: 16, color: 'white' }}>Jobs by Commission</h4>
            {[
              { label: 'FPSC Jobs', href: '/jobs/fpsc' }, { label: 'PPSC Jobs', href: '/jobs/ppsc' },
              { label: 'SPSC Jobs', href: '/jobs/spsc' }, { label: 'KPPSC Jobs', href: '/jobs/kppsc' },
              { label: 'BPSC Jobs', href: '/jobs/bpsc' }, { label: 'ECP Jobs', href: '/jobs/ecp' }, { label: 'PIMS Jobs', href: '/jobs/pims' }, { label: 'Supreme Court Jobs', href: '/jobs/scp' }, { label: 'FBR Jobs', href: '/jobs/fbr' }, { label: 'Sindh Govt Jobs', href: '/jobs/sindh' },
              { label: 'NTS Jobs', href: '/jobs/nts' },
              { label: 'CSS Exam', href: '/jobs/css' }, { label: 'NPF Jobs', href: '/jobs/npf' },
            ].map(({ label: item, href }) => (
              <Link key={item} href={href} style={{
                display: 'block', fontSize: 14, color: '#94A3B8', textDecoration: 'none',
                marginBottom: 10, transition: 'color 0.1s ease',
              }}
                onMouseEnter={e => (e.currentTarget.style.color = 'white')}
                onMouseLeave={e => (e.currentTarget.style.color = '#94A3B8')}
              >
                {item}
              </Link>
            ))}
          </div>

          {/* Preparation */}
          <div>
            <h4 style={{ fontSize: 14, fontWeight: 600, marginBottom: 16, color: 'white' }}>Preparation</h4>
            {[
              { label: 'All MCQs', href: '/mcqs' }, { label: 'Mock Tests', href: '/mock-test' }, { label: 'Typing Test', href: '/typing-test' },
              { label: 'English MCQs', href: '/mcqs/english' }, { label: 'General Knowledge MCQs', href: '/mcqs/general-knowledge' },
              { label: 'Current Affairs MCQs', href: '/mcqs/current-affairs' }, { label: 'Islamic Studies MCQs', href: '/mcqs/islamic-studies' },
              { label: 'Everyday Science MCQs', href: '/mcqs/everyday-science' }, { label: 'Computer MCQs', href: '/mcqs/computer-science' },
            ].map(({ label: item, href }) => (
              <Link key={item} href={href} style={{
                display: 'block', fontSize: 14, color: '#94A3B8', textDecoration: 'none',
                marginBottom: 10, transition: 'color 0.1s ease',
              }}
                onMouseEnter={e => (e.currentTarget.style.color = 'white')}
                onMouseLeave={e => (e.currentTarget.style.color = '#94A3B8')}
              >
                {item}
              </Link>
            ))}
          </div>

          {/* Company */}
          <div>
            <h4 style={{ fontSize: 14, fontWeight: 600, marginBottom: 16, color: 'white' }}>Company</h4>
            {[
              { label: 'About Us', href: '/about' },
              { label: 'Contact Us', href: '/contact' },
              { label: 'Privacy Policy', href: '/privacy-policy' },
              { label: 'Terms of Service', href: '/terms-of-service' },
              { label: 'Disclaimer', href: '/disclaimer' },
              { label: 'Advertise with Us', href: '/advertise' },
            ].map(item => (
              <Link key={item.label} href={item.href} style={{
                display: 'block', fontSize: 14, color: '#94A3B8', textDecoration: 'none',
                marginBottom: 10, transition: 'color 0.1s ease',
              }}
                onMouseEnter={e => (e.currentTarget.style.color = 'white')}
                onMouseLeave={e => (e.currentTarget.style.color = '#94A3B8')}
              >
                {item.label}
              </Link>
            ))}
          </div>
        </div>

        <div style={{ borderTop: '1px solid rgba(255,255,255,0.08)', paddingTop: 28, display: 'flex', justifyContent: 'center', alignItems: 'center', flexWrap: 'wrap', gap: 12 }}>
          <p style={{ fontSize: 13, color: '#64748B' }}>
            © 2026 PrepHub PK. All rights reserved. Job advertisements sourced from official commission websites.
          </p>
        </div>
      </div>
    </footer>
  );
}
