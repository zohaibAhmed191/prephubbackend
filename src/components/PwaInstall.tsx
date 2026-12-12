'use client';

import { useEffect, useState, useSyncExternalStore } from 'react';
import { usePathname } from 'next/navigation';
import { Download, Share, X, PlusSquare } from 'lucide-react';
import { initPwa, installMode, promptInstall, subscribePwa } from '@/lib/pwa';

const DISMISS_KEY = 'ph-install-dismissed';
const DISMISS_DAYS = 14;
const VISITS_KEY = 'ph-visits';
// Pages where an install banner would get in the way.
const HIDE_ON = ['/premium', '/auth', '/typing-test'];

export function useInstallMode() {
  return useSyncExternalStore(subscribePwa, installMode, () => 'none' as const);
}

/** Opens the iPhone "Add to Home Screen" instructions sheet from anywhere. */
export function openIosInstallHelp() {
  window.dispatchEvent(new Event('ph-ios-install'));
}

/** Registers the service worker and shows a small "Install app" banner. */
export default function PwaInstall() {
  const mode = useInstallMode();
  const pathname = usePathname() || '/';
  const [show, setShow] = useState(false);
  const [iosHelp, setIosHelp] = useState(false);

  useEffect(() => {
    initPwa();
    try {
      const n = Number(localStorage.getItem(VISITS_KEY) || '0') + 1;
      localStorage.setItem(VISITS_KEY, String(n));
    } catch {}
    const open = () => setIosHelp(true);
    window.addEventListener('ph-ios-install', open);
    return () => window.removeEventListener('ph-ios-install', open);
  }, []);

  useEffect(() => {
    if (mode === 'none' || HIDE_ON.some((p) => pathname.startsWith(p)) || pathname.includes('/quiz')) { setShow(false); return; }
    let dismissedAt = 0, visits = 0;
    try {
      dismissedAt = Number(localStorage.getItem(DISMISS_KEY) || '0');
      visits = Number(localStorage.getItem(VISITS_KEY) || '0');
    } catch {}
    const recentlyDismissed = Date.now() - dismissedAt < DISMISS_DAYS * 86400000;
    // Wait for a returning visitor (2nd page view) and a few seconds on the page.
    if (recentlyDismissed || visits < 2) { setShow(false); return; }
    const t = setTimeout(() => setShow(true), 4000);
    return () => clearTimeout(t);
  }, [mode, pathname]);

  const dismiss = () => {
    setShow(false);
    try { localStorage.setItem(DISMISS_KEY, String(Date.now())); } catch {}
  };

  const install = async () => {
    if (mode === 'ios') { setIosHelp(true); setShow(false); return; }
    const ok = await promptInstall();
    if (!ok) dismiss(); else setShow(false);
  };

  return (
    <>
      {show && mode !== 'none' && (
        <div className="ph-install" role="dialog" aria-label="Install PrepHub PK app">
          <img src="/icons/icon-192.png" alt="" width={44} height={44} />
          <div className="ph-install-text">
            <strong>Install the PrepHub app</strong>
            <span>Open MCQs &amp; mock tests in one tap from your home screen. Free, no Play Store needed.</span>
          </div>
          <button className="ph-install-btn" onClick={install}><Download size={15} /> Install</button>
          <button className="ph-install-x" onClick={dismiss} aria-label="Not now"><X size={16} /></button>
        </div>
      )}

      {iosHelp && (
        <div className="modal-overlay" onClick={() => setIosHelp(false)}>
          <div className="ph-ios-sheet" onClick={(e) => e.stopPropagation()}>
            <button className="ph-install-x" style={{ position: 'absolute', top: 14, right: 14 }} onClick={() => setIosHelp(false)} aria-label="Close"><X size={18} /></button>
            <img src="/icons/icon-192.png" alt="" width={56} height={56} style={{ borderRadius: 16, marginBottom: 12 }} />
            <h3>Install PrepHub PK on iPhone</h3>
            <ol>
              <li><span className="ph-ios-step">1</span><span>Tap the <Share size={16} style={{ verticalAlign: '-3px' }} /> <b>Share</b> button in Safari&apos;s toolbar.</span></li>
              <li><span className="ph-ios-step">2</span><span>Scroll down and tap <PlusSquare size={16} style={{ verticalAlign: '-3px' }} /> <b>Add to Home Screen</b>.</span></li>
              <li><span className="ph-ios-step">3</span><span>Tap <b>Add</b>. PrepHub PK will appear on your home screen.</span></li>
            </ol>
            <p className="ph-ios-note">Using Chrome on iPhone? Open prephubpk.com in Safari first.</p>
            <button className="ph-cta" style={{ width: '100%', justifyContent: 'center' }} onClick={() => setIosHelp(false)}>Got it</button>
          </div>
        </div>
      )}
    </>
  );
}
