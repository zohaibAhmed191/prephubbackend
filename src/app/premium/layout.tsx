import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { pageMeta } from '@/lib/seo';

export const metadata: Metadata = pageMeta({
  title: 'PrepHub Premium: All MCQs, Mock Tests & Notes for Rs 499/month',
  description: 'Unlock every MCQ, unlimited mock tests and prep notes for FPSC, PPSC, SPSC, KPPSC, BPSC and NTS jobs. Rs 499 a month, pay by bank QR, Easypaisa or JazzCash.',
  path: '/premium',
});

export default function Layout({ children }: { children: ReactNode }) {
  return children;
}
