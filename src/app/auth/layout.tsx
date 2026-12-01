import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { pageMeta } from '@/lib/seo';

export const metadata: Metadata = pageMeta({
  title: 'Account',
  description: 'PrepHub PK account verification and password reset.',
  path: '/auth',
  noindex: true,
});

export default function Layout({ children }: { children: ReactNode }) {
  return children;
}
