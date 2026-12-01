import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { pageMeta } from '@/lib/seo';

export const metadata: Metadata = pageMeta({
  title: 'Contact Us',
  description: 'Contact the PrepHub PK team about job listings, MCQ corrections, partnerships or support.',
  path: '/contact',
});

export default function Layout({ children }: { children: ReactNode }) {
  return children;
}
