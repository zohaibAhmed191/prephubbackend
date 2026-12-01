import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { pageMeta } from '@/lib/seo';

export const metadata: Metadata = pageMeta({
  title: 'Terms of Service',
  description: 'The terms that apply when you use PrepHub PK job alerts, MCQs and mock tests.',
  path: '/terms-of-service',
});

export default function Layout({ children }: { children: ReactNode }) {
  return children;
}
