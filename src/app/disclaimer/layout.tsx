import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { pageMeta } from '@/lib/seo';

export const metadata: Metadata = pageMeta({
  title: 'Disclaimer',
  description: 'PrepHub PK is an independent preparation platform, not affiliated with FPSC, PPSC, SPSC, NTS or any government body. Always confirm details on the official website.',
  path: '/disclaimer',
});

export default function Layout({ children }: { children: ReactNode }) {
  return children;
}
