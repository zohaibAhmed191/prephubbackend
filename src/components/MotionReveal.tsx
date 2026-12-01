'use client';
import { useEffect } from 'react';
import { usePathname } from 'next/navigation';

/**
 * Site-wide, subtle scroll-reveal.
 * Cards, section headings and anything marked `data-reveal` fade up gently
 * the first time they scroll into view. Works on every page without touching
 * each page's markup, and also picks up content that loads later (API data).
 * Skipped entirely for visitors who prefer reduced motion.
 */
const TARGETS = [
  '[data-reveal]',
  '.card-hover',
  '.ph-band',
  'main h2, section h2, .ph-page h2',
  // white / tinted cards built with inline styles
  'div[style*="border-radius"][style*="background: var(--white)"]',
  'div[style*="border-radius"][style*="background: white"]',
  'section[style*="border-radius"]',
  'div[style*="border-radius"][style*="linear-gradient(135deg, #1B4FD8"]',
  'div[style*="border-radius"][style*="linear-gradient(135deg, rgb(27, 79, 216)"]',
].join(',');

const SKIP = '.ph-header, .ph-announce, .modal-overlay, [role="dialog"], .ph-hero, footer:not(.ph-footer), .ph-footer *, [data-no-reveal]';

export default function MotionReveal() {
  const pathname = usePathname();

  useEffect(() => {
    if (typeof window === 'undefined' || !('IntersectionObserver' in window)) return;
    if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;

    const seen = new WeakSet<Element>();
    let batch = 0;
    let batchTimer: number | undefined;

    const io = new IntersectionObserver(entries => {
      entries.forEach(entry => {
        if (!entry.isIntersecting) return;
        const el = entry.target as HTMLElement;
        io.unobserve(el);
        // small stagger for items that appear together
        el.style.transitionDelay = `${Math.min(batch, 6) * 60}ms`;
        batch += 1;
        window.clearTimeout(batchTimer);
        batchTimer = window.setTimeout(() => { batch = 0; }, 120);
        el.classList.add('ph-rv-in');
        const done = () => {
          el.classList.remove('ph-rv', 'ph-rv-in');
          el.style.transitionDelay = '';
        };
        el.addEventListener('transitionend', done, { once: true });
        window.setTimeout(done, 1200); // safety net
      });
    }, { rootMargin: '0px 0px -40px 0px', threshold: 0.08 });

    let firstScan = true;
    const scan = () => {
      const fold = window.innerHeight;
      document.querySelectorAll<HTMLElement>(TARGETS).forEach(el => {
        if (seen.has(el)) return;
        seen.add(el);
        if (el.closest(SKIP)) return;
        // Content already on screen at first paint is left alone (no flash);
        // the page-enter animation in globals.css covers it.
        if (firstScan && el.getBoundingClientRect().top < fold) return;
        const pos = el.style.position;
        if (pos === 'sticky' || pos === 'fixed' || pos === 'absolute') return;
        // don't animate a card that sits inside another animated card
        if (el.parentElement?.closest('.ph-rv')) return;
        el.classList.add('ph-rv');
        io.observe(el);
      });
    };

    scan();
    firstScan = false;
    let raf = 0;
    const mo = new MutationObserver(() => {
      cancelAnimationFrame(raf);
      raf = requestAnimationFrame(scan);
    });
    mo.observe(document.body, { childList: true, subtree: true });

    return () => {
      io.disconnect();
      mo.disconnect();
      cancelAnimationFrame(raf);
      window.clearTimeout(batchTimer);
      document.querySelectorAll('.ph-rv').forEach(el => el.classList.remove('ph-rv', 'ph-rv-in'));
    };
  }, [pathname]);

  return null;
}
