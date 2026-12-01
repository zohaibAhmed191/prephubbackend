import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { pageMeta } from '@/lib/seo';

export const metadata: Metadata = pageMeta({
  title: 'My Profile',
  description: 'Your PrepHub PK profile and mock test results.',
  path: '/profile',
  noindex: true,
});

export default function Layout({ children }: { children: ReactNode }) {
  return children;
}
