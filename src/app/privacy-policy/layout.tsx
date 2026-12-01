import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { pageMeta } from '@/lib/seo';

export const metadata: Metadata = pageMeta({
  title: 'Privacy Policy',
  description: 'How PrepHub PK collects, uses and protects your data, including Google sign-in, cookies and your rights.',
  path: '/privacy-policy',
});

export default function Layout({ children }: { children: ReactNode }) {
  return children;
}
