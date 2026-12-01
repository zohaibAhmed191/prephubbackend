import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { pageMeta } from '@/lib/seo';

export const metadata: Metadata = pageMeta({
  title: 'Free Online Mock Tests for FPSC, PPSC, SPSC, NTS & CSS',
  description: 'Take free timed mock tests built from real government job test patterns. Instant results, explanations and progress tracking for FPSC, PPSC, SPSC, NTS and CSS.',
  path: '/mock-test',
});

export default function Layout({ children }: { children: ReactNode }) {
  return children;
}
