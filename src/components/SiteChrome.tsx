'use client';
import { useState, type ReactNode } from 'react';
import Navbar from '@/components/Navbar';
import Footer from '@/components/Footer';
import AuthModal from '@/components/AuthModal';

/** Navbar + login modal + footer around server-rendered page content. */
export default function SiteChrome({ children }: { children: ReactNode }) {
  const [authOpen, setAuthOpen] = useState(false);
  return (
    <>
      <Navbar onLoginOpen={() => setAuthOpen(true)} />
      <AuthModal isOpen={authOpen} onClose={() => setAuthOpen(false)} />
      {children}
      <Footer />
    </>
  );
}
