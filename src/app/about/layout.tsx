import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { pageMeta } from '@/lib/seo';

export const metadata: Metadata = pageMeta({
  title: 'About Us',
  description: 'PrepHub PK is a free platform for Pakistani government job seekers: job alerts for FPSC, PPSC, SPSC and NTS, subject-wise MCQs and mock tests. Learn who we are.',
  path: '/about',
});

export default function Layout({ children }: { children: ReactNode }) {
  return children;
}
