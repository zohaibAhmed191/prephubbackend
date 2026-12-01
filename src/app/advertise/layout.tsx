import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import { pageMeta } from '@/lib/seo';

export const metadata: Metadata = pageMeta({
  title: 'Advertise with Us',
  description: 'Reach Pakistani government job candidates preparing for FPSC, PPSC, SPSC, NTS and CSS. Advertising options on PrepHub PK.',
  path: '/advertise',
});

export default function Layout({ children }: { children: ReactNode }) {
  return children;
}
