'use client';

import { useEffect, useRef } from 'react';

/** Height of the sticky navbar plus a little breathing room. */
const NAV_OFFSET = 96;

/** Smoothly scrolls so `el` sits just below the sticky navbar. */
export function scrollToResults(el: HTMLElement | null) {
  if (!el) return;
  const top = el.getBoundingClientRect().top + window.scrollY - NAV_OFFSET;
  if (Math.abs(window.scrollY - top) < 8) return;
  const reduce = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  window.scrollTo({ top: Math.max(0, top), behavior: reduce ? 'auto' : 'smooth' });
}

/**
 * Returns a ref to put on the results block. Whenever any value in `deps`
 * changes after the first render (i.e. the user picked a filter), the page
 * scrolls to that block so the first matching result is in view.
 */
export function useScrollToResultsOnChange<T extends HTMLElement>(deps: unknown[]) {
  const ref = useRef<T>(null);
  const first = useRef(true);
  useEffect(() => {
    if (first.current) { first.current = false; return; }
    // Wait one frame so the new results are rendered before measuring.
    const id = requestAnimationFrame(() => scrollToResults(ref.current));
    return () => cancelAnimationFrame(id);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, deps);
  return ref;
}
