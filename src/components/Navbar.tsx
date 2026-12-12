'use client';
import { useEffect, useLayoutEffect, useRef, useState, useSyncExternalStore } from 'react';
import Link from 'next/link';
import { usePathname, useRouter } from 'next/navigation';
import { Search, X, User, ChevronDown, BookOpen, Briefcase, BarChart2, LogOut, Sparkles, ArrowRight, Keyboard, Crown, Download } from 'lucide-react';
import { useInstallMode, openIosInstallHelp } from '@/components/PwaInstall';
import { promptInstall } from '@/lib/pwa';
import { useAuth } from '@/lib/auth-context';

interface NavbarProps {
  onLoginOpen?: () => void;
}

const ANNOUNCE_KEY = 'ph-announce-dismissed-v1';

function subscribeStorage(cb: () => void) {
  window.addEventListener('storage', cb);
  return () => window.removeEventListener('storage', cb);
}

/** Brand mark: rounded square with a "rising tick" (right answer + progress). */
function LogoMark({ size = 38 }: { size?: number }) {
  return (
    <svg className="ph-mark" width={size} height={size} viewBox="0 0 56 56" aria-hidden="true">
      <defs>
        <linearGradient id="phMarkGrad" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0%" stopColor="#1B4FD8" />
          <stop offset="100%" stopColor="#6366F1" />
        </linearGradient>
      </defs>
      <rect width="56" height="56" rx="15" fill="url(#phMarkGrad)" />
      <path className="ph-mark-tick" d="M14 30 L24 40 L42 18" fill="none" stroke="#fff" strokeWidth="5" strokeLinecap="round" strokeLinejoin="round" />
      <path className="ph-mark-arrow" d="M35 17 L43 17 L43 25" fill="none" stroke="#fff" strokeWidth="4" strokeLinecap="round" strokeLinejoin="round" />
    </svg>
  );
}

export default function Navbar({ onLoginOpen }: NavbarProps) {
  const [menuOpen, setMenuOpen] = useState(false);
  const installMode = useInstallMode();
  const installApp = () => { setMenuOpen(false); if (installMode === 'ios') openIosInstallHelp(); else promptInstall(); };
  const [searchOpen, setSearchOpen] = useState(false);
  const [profileOpen, setProfileOpen] = useState(false);
  const [searchQuery, setSearchQuery] = useState('');
  const [scrolled, setScrolled] = useState(false);
  const [dismissedNow, setDismissedNow] = useState(false);
  // Remembered dismissal (read from localStorage without a hydration mismatch).
  const dismissedBefore = useSyncExternalStore(
    subscribeStorage,
    () => { try { return localStorage.getItem(ANNOUNCE_KEY) === '1'; } catch { return false; } },
    () => false,
  );
  const announceOpen = !dismissedNow && !dismissedBefore;
  const [hovered, setHovered] = useState<string | null>(null);
  const [pill, setPill] = useState({ left: 0, width: 0, visible: false });

  const linkRefs = useRef<Record<string, HTMLAnchorElement | null>>({});
  const linksWrapRef = useRef<HTMLDivElement | null>(null);
  const { user, logout } = useAuth();
  const router = useRouter();
  const pathname = usePathname() || '/';
  const isLoggedIn = !!user;
  const premiumActive = !!user?.subscription?.active;

  const displayName = user?.first_name || user?.name?.split(' ')[0] || 'Account';
  const initials = user
    ? (((user.first_name?.[0] || user.name?.[0] || '') + (user.last_name?.[0] || '')).toUpperCase() || 'U')
    : '';

  const navLinks = [
    { label: 'Jobs', href: '/jobs', icon: <Briefcase size={16} /> },
    { label: 'MCQs', href: '/mcqs', icon: <BookOpen size={16} /> },
    { label: 'Mock Tests', href: '/mock-test', icon: <BarChart2 size={16} /> },
    { label: 'Typing Test', href: '/typing-test', icon: <Keyboard size={16} /> },
  ];
  const activeHref = navLinks.find(l => pathname === l.href || pathname.startsWith(l.href + '/'))?.href ?? null;

  // Elevate the floating bar once the page scrolls.
  useEffect(() => {
    const onScroll = () => setScrolled(window.scrollY > 8);
    onScroll();
    window.addEventListener('scroll', onScroll, { passive: true });
    return () => window.removeEventListener('scroll', onScroll);
  }, []);


  // Sliding highlight pill: follows the hovered link, rests on the active one.
  useLayoutEffect(() => {
    const target = hovered ?? activeHref;
    const el = target ? linkRefs.current[target] : null;
    if (!el) { setPill(p => ({ ...p, visible: false })); return; }
    setPill({ left: el.offsetLeft, width: el.offsetWidth, visible: true });
  }, [hovered, activeHref]);

  // Close the profile menu when clicking anywhere else.
  useEffect(() => {
    if (!profileOpen) return;
    const close = () => setProfileOpen(false);
    window.addEventListener('click', close);
    return () => window.removeEventListener('click', close);
  }, [profileOpen]);

  const dismissAnnouncement = () => {
    setDismissedNow(true);
    try { localStorage.setItem(ANNOUNCE_KEY, '1'); } catch { /* ignore */ }
  };

  const handleLogout = async () => {
    setProfileOpen(false);
    await logout();
    router.push('/');
  };

  const submitSearch = (term?: string) => {
    const q = (term ?? searchQuery).trim();
    setSearchOpen(false);
    router.push(q ? `/jobs?q=${encodeURIComponent(q)}` : '/jobs');
  };

  return (
    <>
      {/* Announcement bar */}
      <div className={`ph-announce${announceOpen ? '' : ' closed'}`} role="region" aria-label="Announcement">
        <div className="ph-announce-inner">
          <Sparkles size={14} className="ph-sparkle" />
          <span className="ph-announce-text">New: FPSC &amp; SPSC 2026 jobs are live with 1,200+ practice MCQs each.</span>
          <Link href="/jobs" className="ph-announce-link">Start practising <ArrowRight size={13} /></Link>
          <button className="ph-announce-close" onClick={dismissAnnouncement} aria-label="Dismiss announcement"><X size={14} /></button>
        </div>
      </div>

      <header className="ph-header">
        <nav className={`ph-nav${scrolled ? ' scrolled' : ''}${menuOpen ? ' menu-open' : ''}`}>
          <div className="ph-row">
            {/* Logo */}
            <Link href="/" className="ph-logo" aria-label="PrepHub PK home">
              <LogoMark />
              <span className="ph-wordmark">
                Prep<span style={{ color: 'var(--primary)' }}>Hub</span>
                <span className="ph-tag">PK</span>
              </span>
            </Link>

            {/* Desktop links with sliding highlight */}
            <div className="ph-links hidden-mobile" ref={linksWrapRef} onMouseLeave={() => setHovered(null)}>
              <span
                className="ph-pill"
                style={{ transform: `translateX(${pill.left}px)`, width: pill.width, opacity: pill.visible ? 1 : 0 }}
                aria-hidden="true"
              />
              {navLinks.map(link => (
                <Link
                  key={link.href}
                  href={link.href}
                  ref={el => { linkRefs.current[link.href] = el; }}
                  onMouseEnter={() => setHovered(link.href)}
                  onFocus={() => setHovered(link.href)}
                  onBlur={() => setHovered(null)}
                  className={`ph-link${activeHref === link.href ? ' active' : ''}`}
                  aria-current={activeHref === link.href ? 'page' : undefined}
                >
                  {link.icon} {link.label}
                </Link>
              ))}
            </div>

            {/* Right side */}
            <div className="ph-actions">
              <button className="ph-icon-btn hidden-mobile" onClick={() => setSearchOpen(true)} aria-label="Search">
                <Search size={17} />
              </button>

              {isLoggedIn && !premiumActive && (
                <Link href="/premium" className="ph-premium-chip hidden-mobile" style={{ padding: '7px 12px' }}>
                  <Crown size={14} /> Go Premium
                </Link>
              )}

              {isLoggedIn ? (
                <div className="hidden-mobile" style={{ position: 'relative' }}>
                  <button className="ph-profile" onClick={e => { e.stopPropagation(); setProfileOpen(!profileOpen); }} aria-expanded={profileOpen}>
                    <span className="ph-avatar" style={{ position: 'relative' }}>
                      {initials}
                      {premiumActive && (
                        <span title="Premium member" style={{ position: 'absolute', right: -4, bottom: -4, width: 16, height: 16, borderRadius: '50%', background: '#FBBF24', color: '#78350F', display: 'flex', alignItems: 'center', justifyContent: 'center', border: '2px solid #fff' }}>
                          <Crown size={8} />
                        </span>
                      )}
                    </span>
                    <span style={{ fontSize: 14, fontWeight: 500, color: 'var(--dark)' }}>{displayName}</span>
                    <ChevronDown size={14} color="var(--muted)" className={`ph-chevron${profileOpen ? ' up' : ''}`} />
                  </button>

                  {profileOpen && (
                    <div className="ph-dropdown" onClick={e => e.stopPropagation()}>
                      {[
                        { icon: <User size={15} />, label: 'My Profile', href: '/profile' },
                        { icon: <BarChart2 size={15} />, label: 'My Results', href: '/profile#results' },
                        { icon: <Crown size={15} />, label: premiumActive ? `Premium · ${user?.subscription?.daysLeft ?? 0} days left` : 'Go Premium', href: '/premium' },
                      ].map(item => (
                        <Link key={item.label} href={item.href} className="ph-dd-item" onClick={() => setProfileOpen(false)}>
                          <span style={{ color: 'var(--muted)', display: 'flex' }}>{item.icon}</span>
                          {item.label}
                        </Link>
                      ))}
                      <div className="divider" style={{ margin: '6px 0' }} />
                      <button onClick={handleLogout} className="ph-dd-item danger">
                        <LogOut size={15} /> Sign Out
                      </button>
                    </div>
                  )}
                </div>
              ) : (
                <div className="hidden-mobile" style={{ alignItems: 'center', gap: 6 }}>
                  <button className="ph-ghost" onClick={onLoginOpen}>Log in</button>
                  <button className="ph-cta" onClick={onLoginOpen}>
                    <Sparkles size={15} /> Sign up free
                  </button>
                </div>
              )}

              {/* Mobile menu toggle */}
              <button
                onClick={() => setMenuOpen(!menuOpen)}
                aria-label={menuOpen ? 'Close menu' : 'Open menu'}
                aria-expanded={menuOpen}
                className="show-mobile hamburger-btn"
              >
                <span className={`hamburger-line${menuOpen ? ' open' : ''}`} />
                <span className={`hamburger-line${menuOpen ? ' open' : ''}`} />
                <span className={`hamburger-line${menuOpen ? ' open' : ''}`} />
              </button>
            </div>
          </div>

          {/* Mobile menu (always mounted so it animates both ways) */}
          <div className="mobile-menu-panel" style={{ maxHeight: menuOpen ? 640 : 0, opacity: menuOpen ? 1 : 0 }}>
            <div style={{ borderTop: '1px solid var(--border)', padding: '12px 4px 8px', marginTop: 8 }}>
              {isLoggedIn && (
                <div className="ph-m-item-anim" style={{ display: 'flex', alignItems: 'center', gap: 10, padding: 8, marginBottom: 8, animationDelay: '0s' }}>
                  <span className="ph-avatar" style={{ width: 36, height: 36, fontSize: 13 }}>{initials}</span>
                  <div style={{ minWidth: 0 }}>
                    <p style={{ fontSize: 14, fontWeight: 600, color: 'var(--dark)', margin: 0 }}>{user?.name || displayName}</p>
                    <p style={{ fontSize: 12, color: 'var(--muted)', margin: 0, overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }}>{user?.email}</p>
                  </div>
                </div>
              )}

              <div className={menuOpen ? 'ph-m-item-anim' : ''} style={{ marginBottom: 10, animationDelay: '0.04s' }}>
                <button onClick={() => { setSearchOpen(true); setMenuOpen(false); }} className="ph-m-search">
                  <Search size={16} /> Search jobs & MCQs
                </button>
              </div>

              {navLinks.map((link, i) => (
                <Link
                  key={link.href}
                  href={link.href}
                  className={`ph-m-link${activeHref === link.href ? ' active' : ''}${menuOpen ? ' ph-m-item-anim' : ''}`}
                  style={{ animationDelay: `${0.08 + i * 0.05}s` }}
                  onClick={() => setMenuOpen(false)}
                >
                  <span style={{ color: 'var(--primary)', display: 'flex' }}>{link.icon}</span>
                  {link.label}
                </Link>
              ))}

              {installMode !== 'none' && (
                <button onClick={installApp} className={`ph-m-link${menuOpen ? ' ph-m-item-anim' : ''}`} style={{ animationDelay: '0.22s', color: 'var(--primary)', fontWeight: 600 }}>
                  <Download size={16} /> Install PrepHub app
                </button>
              )}

              {isLoggedIn ? (
                <div className={menuOpen ? 'ph-m-item-anim' : ''} style={{ marginTop: 10, paddingTop: 10, borderTop: '1px solid var(--border)', animationDelay: '0.25s' }}>
                  {[
                    { icon: <User size={16} />, label: 'My Profile', href: '/profile' },
                    { icon: <BarChart2 size={16} />, label: 'My Results', href: '/profile#results' },
                    { icon: <Crown size={16} />, label: premiumActive ? `Premium · ${user?.subscription?.daysLeft ?? 0} days left` : 'Go Premium', href: '/premium' },
                  ].map(item => (
                    <Link key={item.label} href={item.href} className="ph-m-link" onClick={() => setMenuOpen(false)}>
                      <span style={{ color: 'var(--muted)', display: 'flex' }}>{item.icon}</span>
                      {item.label}
                    </Link>
                  ))}
                  <button onClick={() => { setMenuOpen(false); handleLogout(); }} className="ph-m-link danger">
                    <LogOut size={16} /> Sign Out
                  </button>
                </div>
              ) : (
                <div className={menuOpen ? 'ph-m-item-anim' : ''} style={{ display: 'flex', gap: 10, marginTop: 12, animationDelay: '0.25s' }}>
                  <button onClick={() => { onLoginOpen?.(); setMenuOpen(false); }} className="ph-ghost bordered" style={{ flex: 1 }}>Log in</button>
                  <button onClick={() => { onLoginOpen?.(); setMenuOpen(false); }} className="ph-cta" style={{ flex: 1, justifyContent: 'center' }}>
                    <Sparkles size={15} /> Sign up free
                  </button>
                </div>
              )}
            </div>
          </div>
        </nav>
      </header>

      {/* Search Modal */}
      {searchOpen && (
        <div className="modal-overlay" onClick={() => setSearchOpen(false)}>
          <div
            style={{ background: 'var(--white)', borderRadius: 16, padding: 24, width: '100%', maxWidth: 560, animation: 'fadeInUp 0.2s ease' }}
            onClick={e => e.stopPropagation()}
          >
            <form onSubmit={e => { e.preventDefault(); submitSearch(); }} style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 16 }}>
              <Search size={20} color="var(--muted)" />
              <input
                autoFocus
                value={searchQuery}
                onChange={e => setSearchQuery(e.target.value)}
                placeholder="Search jobs, MCQs, exams..."
                style={{ flex: 1, border: 'none', outline: 'none', fontSize: 17, fontFamily: 'DM Sans, sans-serif', color: 'var(--dark)' }}
              />
              <button type="button" onClick={() => setSearchOpen(false)} style={{ background: 'none', border: 'none', cursor: 'pointer', color: 'var(--muted)' }} aria-label="Close search">
                <X size={20} />
              </button>
            </form>
            <div style={{ borderTop: '1px solid var(--border)', paddingTop: 16 }}>
              <p style={{ fontSize: 12, color: 'var(--muted)', margin: '0 0 10px', fontWeight: 500 }}>POPULAR SEARCHES</p>
              {['FPSC Assistant Director 2026', 'PPSC Sub-Inspector', 'CSS MCQs Pakistan Studies', 'NTS Test Prep'].map(s => (
                <div key={s} onClick={() => submitSearch(s)} className="ph-dd-item" style={{ borderRadius: 8 }}>
                  <Search size={14} color="var(--muted-light)" />
                  {s}
                </div>
              ))}
            </div>
          </div>
        </div>
      )}

      <style>{`
        /* ---------- Announcement bar ---------- */
        .ph-announce {
          background: linear-gradient(90deg, #1440B8, #1B4FD8 45%, #6366F1);
          color: #fff; overflow: hidden; max-height: 48px;
          transition: max-height 0.35s ease, opacity 0.25s ease;
        }
        .ph-announce.closed { max-height: 0; opacity: 0; }
        .ph-announce-inner {
          width: 95%; margin: 0 auto; padding: 8px 44px 8px 16px; position: relative;
          display: flex; align-items: center; justify-content: center; gap: 8px;
          font-size: 13px; line-height: 1.3; text-align: center;
        }
        .ph-announce-text { opacity: 0.95; }
        .ph-announce-link {
          color: #fff; font-weight: 600; text-decoration: underline; text-underline-offset: 3px;
          display: inline-flex; align-items: center; gap: 4px; white-space: nowrap;
        }
        .ph-announce-link svg { transition: transform 0.2s ease; }
        .ph-announce-link:hover svg { transform: translateX(3px); }
        .ph-announce-close {
          position: absolute; right: 12px; top: 50%; transform: translateY(-50%);
          width: 26px; height: 26px; border-radius: 50%; border: none; cursor: pointer;
          background: rgba(255,255,255,0.12); color: #fff; display: flex; align-items: center; justify-content: center;
          transition: background 0.2s ease;
        }
        .ph-announce-close:hover { background: rgba(255,255,255,0.25); }
        .ph-sparkle { animation: phTwinkle 2.4s ease-in-out infinite; flex-shrink: 0; }

        /* ---------- Floating navbar ---------- */
        .ph-header { position: sticky; top: 12px; z-index: 100; padding: 12px 0 0; margin-bottom: 4px; }
        .ph-nav {
          width: 95%; margin: 0 auto; padding: 8px 8px 8px 14px;
          background: rgba(255,255,255,0.78);
          backdrop-filter: saturate(160%) blur(14px); -webkit-backdrop-filter: saturate(160%) blur(14px);
          border: 1px solid rgba(226,232,240,0.9); border-radius: 999px;
          box-shadow: 0 1px 2px rgba(15,23,42,0.04), 0 8px 24px rgba(15,23,42,0.06);
          transition: box-shadow 0.3s ease, background 0.3s ease, padding 0.3s ease, border-radius 0.3s ease;
          animation: phNavIn 0.55s cubic-bezier(0.22, 1, 0.36, 1) both;
        }
        .ph-nav.scrolled {
          background: rgba(255,255,255,0.92);
          box-shadow: 0 1px 2px rgba(15,23,42,0.05), 0 14px 36px rgba(15,23,42,0.12);
          padding-top: 6px; padding-bottom: 6px;
        }
        .ph-nav.menu-open { border-radius: 22px; }
        .ph-row { display: flex; align-items: center; justify-content: space-between; gap: 12px; }

        .ph-logo { display: flex; align-items: center; gap: 10px; text-decoration: none; }
        .ph-mark { flex-shrink: 0; transition: transform 0.35s cubic-bezier(0.34, 1.56, 0.64, 1); }
        .ph-logo:hover .ph-mark { transform: rotate(-6deg) translateY(-1px); }
        .ph-mark-tick { stroke-dasharray: 44; stroke-dashoffset: 44; animation: phDraw 0.7s 0.25s ease forwards; }
        .ph-mark-arrow { stroke-dasharray: 18; stroke-dashoffset: 18; animation: phDraw 0.35s 0.85s ease forwards; }
        .ph-wordmark {
          font-family: Sora, sans-serif; font-weight: 700; font-size: 19px; color: var(--dark);
          display: flex; align-items: center; letter-spacing: -0.3px;
        }
        .ph-tag {
          margin-left: 6px; font-size: 10px; font-weight: 700; letter-spacing: 1px;
          color: var(--primary); background: var(--primary-light);
          border: 1px solid #D6E1FF; padding: 2px 7px; border-radius: 999px;
        }

        .ph-links { position: relative; display: flex; align-items: center; gap: 2px; }
        .ph-pill {
          position: absolute; left: 0; top: 0; bottom: 0; border-radius: 999px;
          background: var(--primary-light); pointer-events: none;
          transition: transform 0.35s cubic-bezier(0.22, 1, 0.36, 1), width 0.35s cubic-bezier(0.22, 1, 0.36, 1), opacity 0.2s ease;
        }
        .ph-link {
          position: relative; z-index: 1; display: flex; align-items: center; gap: 6px;
          padding: 9px 16px; border-radius: 999px; text-decoration: none;
          font-size: 14px; font-weight: 500; color: var(--muted); transition: color 0.2s ease;
        }
        .ph-link:hover, .ph-link:focus-visible, .ph-link.active { color: var(--primary); outline: none; }

        .ph-actions { display: flex; align-items: center; gap: 8px; }
        .ph-icon-btn {
          width: 40px; height: 40px; border-radius: 50%; border: 1px solid var(--border);
          background: var(--white); color: var(--muted); cursor: pointer;
          display: flex; align-items: center; justify-content: center;
          transition: color 0.2s ease, border-color 0.2s ease, transform 0.2s ease;
        }
        .ph-icon-btn:hover { color: var(--primary); border-color: var(--primary); transform: translateY(-1px); }

        .ph-ghost {
          padding: 9px 16px; border-radius: 999px; border: none; background: transparent;
          font-size: 14px; font-weight: 500; color: var(--dark); cursor: pointer; font-family: 'DM Sans', sans-serif;
          transition: background 0.2s ease, color 0.2s ease;
        }
        .ph-ghost:hover { background: var(--bg); color: var(--primary); }
        .ph-ghost.bordered { border: 1.5px solid var(--border); background: var(--white); }

        .ph-cta {
          position: relative; overflow: hidden; display: inline-flex; align-items: center; gap: 7px;
          padding: 10px 20px; border-radius: 999px; border: none; cursor: pointer;
          font-size: 14px; font-weight: 600; color: #fff; font-family: 'DM Sans', sans-serif;
          background: linear-gradient(135deg, #1B4FD8, #6366F1);
          box-shadow: 0 6px 18px rgba(27,79,216,0.28), inset 0 1px 0 rgba(255,255,255,0.25);
          transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .ph-cta::after {
          content: ''; position: absolute; top: 0; left: -60%; width: 40%; height: 100%;
          background: linear-gradient(100deg, transparent, rgba(255,255,255,0.35), transparent);
          transform: skewX(-20deg); transition: left 0.6s ease;
        }
        .ph-cta:hover { transform: translateY(-1px); box-shadow: 0 10px 24px rgba(27,79,216,0.36), inset 0 1px 0 rgba(255,255,255,0.25); }
        .ph-cta:hover::after { left: 120%; }
        .ph-cta:active { transform: translateY(0); }

        .ph-profile {
          display: flex; align-items: center; gap: 8px; padding: 5px 12px 5px 5px; border-radius: 999px;
          border: 1px solid var(--border); background: var(--white); cursor: pointer;
          transition: border-color 0.2s ease;
        }
        .ph-profile:hover { border-color: var(--primary); }
        .ph-avatar {
          width: 30px; height: 30px; border-radius: 50%; flex-shrink: 0;
          background: linear-gradient(135deg, #1B4FD8, #6366F1); color: #fff;
          display: flex; align-items: center; justify-content: center; font-size: 12px; font-weight: 600;
        }
        .ph-chevron { transition: transform 0.25s ease; }
        .ph-chevron.up { transform: rotate(180deg); }
        .ph-dropdown {
          position: absolute; top: calc(100% + 10px); right: 0; width: 210px;
          background: var(--white); border-radius: 14px; padding: 6px;
          box-shadow: 0 16px 40px rgba(15,23,42,0.14); border: 1px solid var(--border);
          animation: phDrop 0.18s ease both; z-index: 200;
        }
        .ph-dd-item {
          display: flex; align-items: center; gap: 10px; width: 100%;
          padding: 10px 12px; border-radius: 10px; border: none; background: transparent;
          color: var(--dark); text-decoration: none; font-size: 14px; cursor: pointer;
          font-family: 'DM Sans', sans-serif; transition: background 0.15s ease;
        }
        .ph-dd-item:hover { background: var(--bg); }
        .ph-dd-item.danger { color: #E11D48; }

        /* ---------- Mobile ---------- */
        .mobile-menu-panel { overflow: hidden; transition: max-height 0.35s cubic-bezier(0.4, 0, 0.2, 1), opacity 0.25s ease; }
        .ph-m-search {
          width: 100%; display: flex; align-items: center; justify-content: center; gap: 8px;
          padding: 11px; border-radius: 12px; border: 1.5px solid var(--border); background: var(--white);
          font-size: 14px; font-weight: 500; color: var(--dark); cursor: pointer; font-family: 'DM Sans', sans-serif;
        }
        .ph-m-link {
          display: flex; align-items: center; gap: 10px; width: 100%;
          padding: 12px 10px; border-radius: 12px; border: none; background: transparent;
          color: var(--dark); text-decoration: none; font-size: 15px; font-weight: 500; cursor: pointer;
          font-family: 'DM Sans', sans-serif; transition: background 0.15s ease;
        }
        .ph-m-link:hover, .ph-m-link.active { background: var(--primary-light); }
        .ph-m-link.danger { color: #E11D48; }
        .ph-m-item-anim { animation: slideInRight 0.3s ease both; }

        .hamburger-btn {
          width: 40px; height: 40px; border-radius: 50%;
          border: 1px solid var(--border); background: var(--white);
          cursor: pointer; position: relative; transition: border-color 0.15s ease;
        }
        .hamburger-btn:hover { border-color: var(--primary); }
        .hamburger-line {
          position: absolute; left: 11px; width: 18px; height: 2px;
          background: var(--dark); border-radius: 2px;
          transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1), opacity 0.2s ease, top 0.3s ease;
        }
        .hamburger-line:nth-child(1) { top: 13px; }
        .hamburger-line:nth-child(2) { top: 19px; }
        .hamburger-line:nth-child(3) { top: 25px; }
        .hamburger-line.open:nth-child(1) { top: 19px; transform: rotate(45deg); }
        .hamburger-line.open:nth-child(2) { opacity: 0; transform: scaleX(0); }
        .hamburger-line.open:nth-child(3) { top: 19px; transform: rotate(-45deg); }

        @media (max-width: 768px) {
          .hidden-mobile { display: none !important; }
          .show-mobile { display: flex !important; }
          .ph-header { top: 8px; padding: 8px 0 0; }
          .ph-nav { border-radius: 22px; padding: 6px 6px 6px 10px; }
          .ph-announce-inner { font-size: 12px; padding-right: 40px; flex-wrap: wrap; }
          .ph-announce-text { display: none; }
        }
        @media (min-width: 769px) {
          .hidden-mobile { display: flex !important; }
          .show-mobile { display: none !important; }
          .mobile-menu-panel { max-height: 0 !important; opacity: 0 !important; }
        }

        /* ---------- Keyframes ---------- */
        @keyframes phNavIn { from { opacity: 0; transform: translateY(-14px) scale(0.98); } to { opacity: 1; transform: none; } }
        @keyframes phDraw { to { stroke-dashoffset: 0; } }
        @keyframes phDrop { from { opacity: 0; transform: translateY(-6px) scale(0.98); } to { opacity: 1; transform: none; } }
        @keyframes phTwinkle { 0%, 100% { opacity: 1; transform: scale(1) rotate(0deg); } 50% { opacity: 0.6; transform: scale(0.85) rotate(15deg); } }

        @media (prefers-reduced-motion: reduce) {
          .ph-nav, .ph-sparkle, .ph-mark-tick, .ph-mark-arrow, .ph-dropdown, .ph-m-item-anim { animation: none !important; }
          .ph-mark-tick, .ph-mark-arrow { stroke-dashoffset: 0; }
          .ph-pill, .ph-cta, .ph-cta::after, .ph-mark { transition: none !important; }
        }
      `}</style>
    </>
  );
}
