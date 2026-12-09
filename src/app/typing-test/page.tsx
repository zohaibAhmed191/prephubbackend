import type { Metadata } from 'next';
import Link from 'next/link';
import { ChevronRight, Keyboard } from 'lucide-react';
import SiteChrome from '@/components/SiteChrome';
import JsonLd from '@/components/JsonLd';
import TypingTest from '@/components/TypingTest';
import { breadcrumbLd, faqLd, pageMeta } from '@/lib/seo';
import { SITE_NAME, absoluteUrl, slugify } from '@/lib/site';

export const metadata: Metadata = pageMeta({
  title: 'Free Typing Test for LDC, UDC & Stenotypist Jobs (English & Urdu)',
  description:
    'Check your typing speed online for free. Timed 1 to 10 minute tests in English and Urdu with WPM, accuracy and pass/fail against 25, 30, 35 and 40 WPM targets for LDC, UDC and clerk jobs in Pakistan.',
  path: '/typing-test',
});

const requirements = [
  { post: 'Lower Division Clerk (LDC), PIMS Islamabad 2026', speed: '30 WPM', source: '/jobs/pims' },
  { post: 'Lower Division Clerk (LDC), Supreme Court of Pakistan 2026', speed: '40 WPM (Urdu word processing preferred)', source: '/jobs/scp' },
  { post: 'Stenotypist, PIMS Islamabad 2026', speed: '40 WPM typing + 80 WPM shorthand', source: '/jobs/pims' },
];

const faqs = [
  {
    q: 'What typing speed is required for LDC jobs in Pakistan?',
    a: 'Most Lower Division Clerk (LDC) and junior clerk posts ask for 25 to 40 words per minute. For example, the 2026 PIMS Islamabad LDC advertisement asks for 30 WPM and the Supreme Court of Pakistan LDC advertisement asks for 40 WPM. Always check the speed written in your own advertisement.',
  },
  {
    q: 'How is WPM calculated in this typing test?',
    a: 'Every 5 characters (including spaces) count as one word. Gross WPM is characters typed divided by 5, divided by the minutes taken. Net WPM subtracts one word per minute for every uncorrected error, which is how most skill tests score typing.',
  },
  {
    q: 'What is a good typing accuracy?',
    a: 'Aim for at least 90 to 95 percent accuracy. In departmental skill tests, a fast speed with many mistakes can still fail, so accuracy matters as much as speed.',
  },
  {
    q: 'Can I practise Urdu typing here?',
    a: 'Yes. Choose Urdu as the language. You need an Urdu keyboard installed on your computer or phone. Both the Arabic and Urdu forms of letters such as ی and ک are accepted.',
  },
  {
    q: 'Is this typing test free?',
    a: 'Yes, the typing test is completely free and works on computers and phones without creating an account. Your best score is saved in your own browser.',
  },
];

const webApp = {
  '@context': 'https://schema.org',
  '@type': 'WebApplication',
  name: 'PrepHub PK Typing Test',
  url: absoluteUrl('/typing-test'),
  applicationCategory: 'EducationalApplication',
  operatingSystem: 'Any (web browser)',
  inLanguage: ['en', 'ur'],
  offers: { '@type': 'Offer', price: '0', priceCurrency: 'PKR' },
  description: 'Free online typing speed test in English and Urdu for LDC, UDC, Stenotypist and clerk job tests in Pakistan.',
};

export default function TypingTestPage() {
  return (
    <SiteChrome>
      <JsonLd data={[
        breadcrumbLd([{ name: SITE_NAME, path: '/' }, { name: 'Typing Test', path: '/typing-test' }]),
        webApp,
        faqLd(faqs),
      ]} />

      <nav className="ph-crumb" aria-label="Breadcrumb">
        <div style={{ maxWidth: '100%', margin: '0 auto', display: 'flex', alignItems: 'center', gap: 8, fontSize: 13 }}>
          <Link href="/" style={{ color: 'var(--muted)', textDecoration: 'none' }}>Home</Link>
          <ChevronRight size={13} color="var(--muted-light)" />
          <span style={{ color: 'var(--dark)', fontWeight: 500 }}>Typing Test</span>
        </div>
      </nav>

      <div className="ph-hero" style={{ background: 'var(--dark)', padding: '40px 20px 48px' }}>
        <div style={{ maxWidth: 820, margin: '0 auto', textAlign: 'center' }}>
          <div style={{ display: 'inline-flex', alignItems: 'center', gap: 8, background: 'rgba(255,255,255,0.08)', border: '1px solid rgba(255,255,255,0.15)', borderRadius: 999, padding: '6px 14px', marginBottom: 14, color: '#C7D2FE', fontSize: 13, fontWeight: 600 }}>
            <Keyboard size={15} /> English &amp; Urdu · 1 to 10 minutes · Free
          </div>
          <h1 style={{ fontSize: 'clamp(26px, 4vw, 38px)', fontWeight: 800, color: 'white', marginBottom: 12, fontFamily: 'Sora, sans-serif' }}>
            Typing Test for LDC, UDC &amp; Stenotypist Jobs
          </h1>
          <p style={{ fontSize: 16, color: '#CBD5E1', lineHeight: 1.7, margin: 0 }}>
            Check your typing speed the way skill tests do: words per minute, accuracy and errors, with a pass or fail
            against the speed your job advertisement asks for.
          </p>
        </div>
      </div>

      <div style={{ maxWidth: '95%', margin: '0 auto', padding: '28px 20px 12px' }}>
        <div style={{ maxWidth: 980, margin: '0 auto' }}>
          <TypingTest />
        </div>
      </div>

      <div style={{ maxWidth: 980, margin: '0 auto', padding: '24px 20px 56px', fontSize: 15, lineHeight: 1.8, color: 'var(--dark-3)' }}>
        <section style={{ marginBottom: 32 }}>
          <h2 style={{ fontSize: 22, fontWeight: 700, color: 'var(--dark)', marginBottom: 10 }}>Typing speed required in government jobs</h2>
          <p style={{ marginBottom: 14 }}>
            Clerical posts usually include a typing skill test after the written test. Here are the speeds asked in recent
            advertisements listed on {SITE_NAME}:
          </p>
          <div style={{ overflowX: 'auto' }}>
            <table style={{ width: '100%', borderCollapse: 'collapse', background: 'var(--white)', border: '1.5px solid var(--border)', borderRadius: 12, overflow: 'hidden', fontSize: 14 }}>
              <thead>
                <tr style={{ background: 'var(--bg)', textAlign: 'left' }}>
                  <th style={{ padding: '10px 14px' }}>Post</th>
                  <th style={{ padding: '10px 14px' }}>Typing speed</th>
                </tr>
              </thead>
              <tbody>
                {requirements.map(r => (
                  <tr key={r.post} style={{ borderTop: '1px solid var(--border)' }}>
                    <td style={{ padding: '10px 14px' }}><Link href={r.source} style={{ color: 'var(--primary)', textDecoration: 'none', fontWeight: 600 }}>{r.post}</Link></td>
                    <td style={{ padding: '10px 14px', fontWeight: 600, color: 'var(--dark)' }}>{r.speed}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
          <p style={{ fontSize: 13, color: 'var(--muted)', marginTop: 8 }}>
            Requirements differ between departments, so always confirm the speed in your own advertisement.
          </p>
        </section>

        <section style={{ marginBottom: 32 }}>
          <h2 style={{ fontSize: 22, fontWeight: 700, color: 'var(--dark)', marginBottom: 10 }}>How this test is scored</h2>
          <ul style={{ paddingLeft: 20, margin: 0 }}>
            <li><strong>One word = 5 characters</strong>, including spaces and punctuation.</li>
            <li><strong>Gross WPM</strong> = characters typed ÷ 5 ÷ minutes.</li>
            <li><strong>Net WPM</strong> = gross WPM minus uncorrected errors per minute. This is the speed used for the pass/fail result.</li>
            <li><strong>Accuracy</strong> = keystrokes typed correctly the first time. Mistakes you fix with backspace still count here.</li>
            <li>A result passes the target when net WPM reaches it with at least 90% accuracy.</li>
          </ul>
        </section>

        <section style={{ marginBottom: 32 }}>
          <h2 style={{ fontSize: 22, fontWeight: 700, color: 'var(--dark)', marginBottom: 10 }}>Tips to type faster</h2>
          <ol style={{ paddingLeft: 20, margin: 0 }}>
            <li>Rest your fingers on the home row: <strong>A S D F</strong> (left) and <strong>J K L ;</strong> (right).</li>
            <li>Look at the screen, not the keyboard. Touch typing is the biggest speed boost.</li>
            <li>Go for accuracy first. Speed grows on its own after a few weeks of daily practice.</li>
            <li>Practise 10 to 15 minutes every day rather than one long session a week.</li>
            <li>Before the real test, take a few 5 and 10 minute tests here to build stamina.</li>
          </ol>
        </section>

        <section>
          <h2 style={{ fontSize: 22, fontWeight: 700, color: 'var(--dark)', marginBottom: 10 }}>Frequently asked questions</h2>
          {faqs.map(f => (
            <details key={f.q} style={{ background: 'var(--white)', border: '1.5px solid var(--border)', borderRadius: 12, padding: '12px 16px', marginBottom: 10 }}>
              <summary style={{ cursor: 'pointer', fontWeight: 700, color: 'var(--dark)' }}>{f.q}</summary>
              <p style={{ margin: '8px 0 0' }}>{f.a}</p>
            </details>
          ))}
          <p style={{ marginTop: 20 }}>
            Preparing for a clerk post? Practise the written test too with{' '}
            <Link href={`/mcqs/${slugify('Office Practice & Secretarial')}`} style={{ color: 'var(--primary)', fontWeight: 600 }}>Office Practice MCQs</Link>,{' '}
            <Link href={`/mcqs/${slugify('Computer Science')}`} style={{ color: 'var(--primary)', fontWeight: 600 }}>Computer MCQs</Link> and{' '}
            <Link href="/mock-test" style={{ color: 'var(--primary)', fontWeight: 600 }}>free mock tests</Link>.
          </p>
        </section>
      </div>
    </SiteChrome>
  );
}
