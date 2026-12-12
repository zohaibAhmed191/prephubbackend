'use client';
import { useCallback, useEffect, useRef, useState } from 'react';
import Link from 'next/link';
import toast from 'react-hot-toast';
import {
  Crown, CheckCircle, Copy, Upload, Clock, XCircle, ShieldCheck, Smartphone, FileImage, X, ArrowRight, LogIn, Download, QrCode,
} from 'lucide-react';
import Navbar from '@/components/Navbar';
import Footer from '@/components/Footer';
import AuthModal from '@/components/AuthModal';
import PageLoader, { Spinner } from '@/components/Spinner';
import { useAuth } from '@/lib/auth-context';
import { api, ApiError, PREMIUM_PRICE, PaymentMethod, SubscriptionInfo } from '@/lib/api';

const FEATURES = [
  'All MCQs for every job, with answers and explanations',
  'Unlimited timed mock tests with instant results',
  'Topic notes, key points and past questions for each subject',
  'Every page of subject-wise MCQs (English, GK, Pak Studies and more)',
  'Score history and weak-area tracking in your profile',
];

const FAQ = [
  { q: 'How long does activation take?', a: 'We check every payment by hand, usually within a few hours (always within 24 hours). You get an email as soon as your Premium is active.' },
  { q: 'Will it renew automatically?', a: 'No. Nothing is charged automatically. When your month ends, you can pay again from this page. If you renew early, the new month is added after your current end date, so you never lose days.' },
  { q: 'Where do I find the transaction ID?', a: 'It is on the success screen and in the confirmation SMS of your app. Easypaisa and JazzCash call it "Transaction ID" or "TID"; bank apps may call it "Reference no.", "STAN" or "Raast ID".' },
  { q: 'How do I scan the QR if I am on my phone?', a: 'Tap "Save QR to phone" to save the code to your gallery. Then open your banking app, Easypaisa or JazzCash, choose Scan QR, and pick the saved picture from your gallery.' },
  { q: 'Can I share my account?', a: 'Each subscription is for one person. Your account can only be signed in on one device at a time; signing in on a new device signs out the old one.' },
  { q: 'What if my payment is not approved?', a: 'We email you the reason (for example a wrong transaction ID or an unclear screenshot). Fix it and submit again. If the money left your account, contact us with the receipt and we will sort it out.' },
];

const MAX_MB = 5;
const ACCEPT = ['image/jpeg', 'image/png', 'image/webp'];

type Errors = Partial<Record<'transaction_id' | 'sender_name' | 'sender_number' | 'screenshot', string>>;

function fmtDate(iso: string | null | undefined, withTime = false) {
  if (!iso) return '';
  const d = new Date(iso);
  return d.toLocaleDateString('en-GB', { day: 'numeric', month: 'short', year: 'numeric', ...(withTime ? { hour: 'numeric', minute: '2-digit' } : {}) });
}

function normalisePhone(raw: string): string | null {
  const digits = raw.replace(/\D/g, '').replace(/^(0092|92)/, '0');
  return /^03\d{9}$/.test(digits) ? digits : null;
}

export default function PremiumPage() {
  const { user, loading: authLoading, refreshUser } = useAuth();
  const [authOpen, setAuthOpen] = useState(false);
  const [info, setInfo] = useState<SubscriptionInfo | null>(null);
  const [loadError, setLoadError] = useState('');
  const [method, setMethod] = useState<PaymentMethod | null>(null);
  const [txn, setTxn] = useState('');
  const [senderName, setSenderName] = useState('');
  const [senderNumber, setSenderNumber] = useState('');
  const [file, setFile] = useState<File | null>(null);
  const [preview, setPreview] = useState<string | null>(null);
  const [drag, setDrag] = useState(false);
  const [errors, setErrors] = useState<Errors>({});
  const [submitting, setSubmitting] = useState(false);
  const fileRef = useRef<HTMLInputElement | null>(null);
  const [qr, setQr] = useState<{ method: PaymentMethod; url: string } | null>(null);

  const load = useCallback(() => {
    return api.getSubscription()
      .then(res => {
        setInfo(res);
        setLoadError('');
        setMethod(prev => prev ?? ((Object.keys(res.accounts)[0] as PaymentMethod | undefined) ?? null));
      })
      .catch(err => setLoadError(err?.message || 'Could not load your subscription.'));
  }, []);

  useEffect(() => {
    if (authLoading || !user) return;
    load();
    // Pick up an approval that happened since the page was last opened.
    refreshUser();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [authLoading, user?.id]);

  // Load the QR code for the selected method (served only to logged-in users).
  const qrAccount = method ? info?.accounts[method] : undefined;
  const qrVersion = qrAccount?.qr ? (qrAccount.qrVersion ?? 0) : null;
  useEffect(() => {
    if (!method || qrVersion === null) return;
    let url: string | null = null;
    let cancelled = false;
    api.getPaymentQr(method, qrVersion)
      .then(u => { url = u; if (!cancelled) setQr({ method, url: u }); else URL.revokeObjectURL(u); })
      .catch(() => { /* the number (if any) is still shown */ });
    return () => { cancelled = true; if (url) URL.revokeObjectURL(url); };
  }, [method, qrVersion]);

  // Free the preview image when it changes or the page closes.
  useEffect(() => () => { if (preview) URL.revokeObjectURL(preview); }, [preview]);

  const pickFile = (f: File | null | undefined) => {
    if (!f) return;
    if (!ACCEPT.includes(f.type)) {
      setErrors(e => ({ ...e, screenshot: 'Please choose a JPG, PNG or WEBP picture of your receipt.' }));
      return;
    }
    if (f.size > MAX_MB * 1024 * 1024) {
      setErrors(e => ({ ...e, screenshot: `The picture must be smaller than ${MAX_MB} MB.` }));
      return;
    }
    setErrors(e => ({ ...e, screenshot: undefined }));
    setFile(f);
    setPreview(URL.createObjectURL(f));
  };

  const clearFile = () => {
    setFile(null);
    setPreview(null);
    if (fileRef.current) fileRef.current.value = '';
  };

  const copy = (text: string) => {
    navigator.clipboard?.writeText(text).then(() => toast.success('Number copied'), () => toast.error('Could not copy'));
  };

  const validate = (): Errors => {
    const e: Errors = {};
    const t = txn.trim();
    if (!t) e.transaction_id = method === 'raast' ? 'Enter the transaction or reference ID from your receipt.' : 'Enter the transaction ID from your receipt.';
    else if (!/^[A-Za-z0-9-]{6,35}$/.test(t)) e.transaction_id = 'The transaction ID should be 6 to 35 letters or numbers.';
    if (senderName.trim().length < 3) e.sender_name = 'Enter the name on the account you paid from.';
    if (!normalisePhone(senderNumber)) e.sender_number = method === 'raast' ? 'Enter your mobile number, e.g. 03XXXXXXXXX.' : 'Enter the mobile number you paid from, e.g. 03XXXXXXXXX.';
    if (!file) e.screenshot = 'Upload a screenshot of the payment receipt.';
    return e;
  };

  const submit = async (ev: React.FormEvent) => {
    ev.preventDefault();
    if (!method || submitting) return;
    const e = validate();
    setErrors(e);
    if (Object.values(e).some(Boolean)) return;

    setSubmitting(true);
    try {
      const res = await api.submitPayment({
        method,
        transaction_id: txn.trim().toUpperCase(),
        sender_name: senderName.trim(),
        sender_number: normalisePhone(senderNumber) as string,
        screenshot: file as File,
      });
      toast.success('Payment submitted. We will activate your Premium shortly.', { duration: 6000 });
      setTxn(''); setSenderName(''); setSenderNumber(''); clearFile();
      setInfo(prev => prev ? { ...prev, payments: [res.payment, ...prev.payments] } : prev);
      window.scrollTo({ top: 0, behavior: 'smooth' });
    } catch (err) {
      if (err instanceof ApiError && err.errors) {
        const fe: Errors = {};
        for (const [k, v] of Object.entries(err.errors)) fe[k as keyof Errors] = v[0];
        setErrors(fe);
      }
      toast.error(err instanceof Error ? err.message : 'Could not submit your payment.');
      if (err instanceof ApiError && err.status === 409) load();
    } finally {
      setSubmitting(false);
    }
  };

  const price = info?.plan.price ?? PREMIUM_PRICE;
  const sub = info?.subscription ?? user?.subscription;
  const latest = info?.payments[0];
  const pending = info?.payments.find(p => p.status === 'pending');
  const lastRejected = latest?.status === 'rejected' ? latest : null;
  const accounts = info?.accounts ?? {};
  const methods = Object.keys(accounts) as PaymentMethod[];
  const account = method ? accounts[method] : undefined;

  return (
    <>
      <Navbar onLoginOpen={() => setAuthOpen(true)} />
      <AuthModal isOpen={authOpen} onClose={() => setAuthOpen(false)} />

      {/* Hero */}
      <div className="ph-hero" style={{ background: 'var(--dark)', padding: '44px 20px 52px' }}>
        <div style={{ maxWidth: 760, margin: '0 auto', textAlign: 'center' }}>
          <span className="ph-premium-chip" style={{ marginBottom: 16 }}><Crown size={15} /> PrepHub Premium</span>
          <h1 style={{ fontSize: 'clamp(26px, 4.4vw, 38px)', fontWeight: 800, color: 'white', margin: '0 0 12px', fontFamily: 'Sora, sans-serif', lineHeight: 1.2 }}>
            Everything you need to pass, for Rs {price} a month
          </h1>
          <p style={{ fontSize: 16, color: '#CBD5E1', lineHeight: 1.7, margin: 0 }}>
            All MCQs, unlimited mock tests and prep notes for FPSC, PPSC, SPSC, KPPSC, BPSC, NTS and more. Pay with any banking app, Easypaisa or JazzCash.
          </p>
        </div>
      </div>

      <div style={{ maxWidth: 1120, margin: '0 auto', padding: '28px 16px 48px' }}>
        {authLoading ? (
          <PageLoader label="Loading..." />
        ) : !user ? (
          <div className="ph-premium-grid">
            <PlanCard price={price} />
            <div className="ph-pcard" style={{ textAlign: 'center', padding: '36px 24px' }}>
              <span className="ph-step" style={{ width: 52, height: 52, marginBottom: 14 }}><LogIn size={22} /></span>
              <h2>Log in to subscribe</h2>
              <p className="sub" style={{ maxWidth: 380, margin: '6px auto 20px' }}>Create a free account or log in first. Your Premium is linked to your account so it works on any device.</p>
              <button type="button" className="ph-paywall-btn" style={{ maxWidth: 300, margin: '0 auto' }} onClick={() => setAuthOpen(true)}>
                Log in / Sign up <ArrowRight size={16} />
              </button>
            </div>
          </div>
        ) : (
          <>
            {/* Status */}
            {sub?.active && (
              <div className="ph-status ok" role="status">
                <CheckCircle size={22} style={{ flexShrink: 0 }} />
                <div>
                  <strong>Your Premium is active until {fmtDate(sub.expiresAt)}</strong> ({sub.daysLeft} day{sub.daysLeft === 1 ? '' : 's'} left).
                  <br />You can renew early at any time; the new month is added after your current end date.{' '}
                  <Link href="/mock-test" style={{ color: 'inherit', fontWeight: 700 }}>Start a mock test →</Link>
                </div>
              </div>
            )}
            {pending && (
              <div className="ph-status wait" role="status">
                <Clock size={22} style={{ flexShrink: 0 }} />
                <div>
                  <strong>We are checking your payment.</strong> You sent Rs {pending.amount.toLocaleString()} via {pending.methodLabel} (transaction ID {pending.transactionId}) on {fmtDate(pending.submittedAt, true)}.
                  <br />We will email you as soon as it is approved, usually within a few hours.
                </div>
              </div>
            )}
            {!pending && lastRejected && (
              <div className="ph-status bad" role="alert">
                <XCircle size={22} style={{ flexShrink: 0 }} />
                <div>
                  <strong>We could not verify your last payment</strong> (transaction ID {lastRejected.transactionId}).
                  {lastRejected.note && <><br />Reason: {lastRejected.note}</>}
                  <br />Please check the details and submit again below.
                </div>
              </div>
            )}

            <div className="ph-premium-grid">
              <PlanCard price={price} />

              <div className="ph-pcard">
                {loadError ? (
                  <p style={{ color: '#DC2626', fontSize: 14 }}>{loadError}</p>
                ) : !info ? (
                  <div style={{ display: 'flex', justifyContent: 'center', padding: 40 }}><Spinner /></div>
                ) : pending ? (
                  <div style={{ textAlign: 'center', padding: '24px 8px' }}>
                    <span className="ph-step" style={{ width: 52, height: 52, background: '#FEF3C7', color: '#B45309', marginBottom: 12 }}><Clock size={24} /></span>
                    <h2>Payment under review</h2>
                    <p className="sub" style={{ maxWidth: 400, margin: '6px auto 0' }}>You can submit another payment once this one has been checked. Meanwhile, the job pages and free sample MCQs are open to you.</p>
                  </div>
                ) : methods.length === 0 ? (
                  <p style={{ fontSize: 14, color: 'var(--muted)' }}>Online payment is not available right now. Please <Link href="/contact" style={{ color: 'var(--primary)', fontWeight: 600 }}>contact us</Link> to subscribe.</p>
                ) : (
                  <form onSubmit={submit} noValidate>
                    <h2>{sub?.active ? 'Renew Premium' : 'Subscribe in 2 easy steps'}</h2>
                    <p className="sub">Pay Rs {price} to our account, then upload the receipt here.</p>

                    {/* Step 1 */}
                    <div style={{ display: 'flex', gap: 10, alignItems: 'center', marginBottom: 12 }}>
                      <span className="ph-step">1</span>
                      <strong style={{ fontSize: 15, color: 'var(--dark)' }}>Pay Rs {price} to this account</strong>
                    </div>
                    {methods.length > 1 && (
                      <div className="ph-method-tabs" role="tablist" aria-label="Payment method">
                        {methods.map(m => (
                          <button key={m} type="button" role="tab" aria-selected={method === m}
                            className={`ph-method${method === m ? ' active' : ''}`} onClick={() => setMethod(m)}>
                            {m === 'raast' ? <QrCode size={15} color="var(--primary)" /> : <span className="dot" style={{ background: m === 'easypaisa' ? '#10B981' : '#DC2626' }} />}
                            {m === 'raast' ? 'Bank / QR' : accounts[m]?.label}
                          </button>
                        ))}
                      </div>
                    )}
                    {account && method && account.qr ? (
                      <div className="ph-qr-card">
                        <div className="ph-qr-img">
                          {qr && qr.method === method
                            // eslint-disable-next-line @next/next/no-img-element
                            ? <img src={qr.url} alt={`QR code to pay PrepHub PK by ${account.bank || account.label}`} />
                            : <Spinner size={22} />}
                        </div>
                        <div className="ph-qr-info">
                          <p className="ph-qr-kicker"><QrCode size={13} /> Scan to pay with Raast</p>
                          {account.bank && <p className="ph-qr-bank">{account.bank}</p>}
                          {account.title && <p className="ph-qr-line">Account title: <strong>{account.title}</strong></p>}
                          {account.number && (
                            <p className="ph-qr-line">Account: <strong>{account.number}</strong>{' '}
                              <button type="button" className="ph-link-btn" onClick={() => copy(account.number)}><Copy size={12} /> Copy</button>
                            </p>
                          )}
                          <p className="ph-qr-amount">Amount: <strong>Rs {price}</strong></p>
                          {qr && qr.method === method && (
                            <a href={qr.url} download={`prephub-${method}-qr.png`} className="ph-qr-save"><Download size={14} /> Save QR to phone</a>
                          )}
                        </div>
                      </div>
                    ) : account && method && (
                      <div className={`ph-account ${method}`}>
                        <div>
                          <p style={{ margin: 0, fontSize: 12, opacity: .85, fontWeight: 600, letterSpacing: '.5px', textTransform: 'uppercase' }}>{account.label} account</p>
                          <p className="num" style={{ margin: '2px 0' }}>{account.number}</p>
                          {account.title && <p className="ttl" style={{ margin: 0 }}>Account title: <strong>{account.title}</strong></p>}
                        </div>
                        <button type="button" className="ph-copy" onClick={() => copy(account.number)}><Copy size={14} /> Copy</button>
                      </div>
                    )}
                    <p style={{ fontSize: 13, color: 'var(--muted)', margin: '10px 0 22px', display: 'flex', gap: 6, alignItems: 'flex-start' }}>
                      <Smartphone size={15} style={{ flexShrink: 0, marginTop: 2 }} />
                      {account?.qr ? (
                        <span>Open any banking app, Easypaisa or JazzCash and choose <strong style={{ color: 'var(--dark)' }}>Scan QR</strong> (or Raast). Pay exactly <strong style={{ color: 'var(--dark)' }}>Rs {price}</strong> and take a screenshot of the success screen. <strong style={{ color: 'var(--dark)' }}>On your phone?</strong> Tap &quot;Save QR to phone&quot;, then in your app choose &quot;Scan from gallery&quot;.</span>
                      ) : (
                        <span>Open your {account?.label ?? 'wallet'} app, choose &quot;Send Money&quot; to the number above, enter exactly <strong style={{ color: 'var(--dark)' }}>Rs {price}</strong>, and take a screenshot of the success screen.</span>
                      )}
                    </p>

                    {/* Step 2 */}
                    <div style={{ display: 'flex', gap: 10, alignItems: 'center', marginBottom: 12 }}>
                      <span className="ph-step">2</span>
                      <strong style={{ fontSize: 15, color: 'var(--dark)' }}>Upload your payment details</strong>
                    </div>

                    <div className="ph-field">
                      <label htmlFor="txn">{method === 'raast' ? 'Transaction / reference ID' : 'Transaction ID (TID)'}</label>
                      <input id="txn" type="text" value={txn} maxLength={35} autoComplete="off" placeholder="e.g. 012345678901"
                        className={errors.transaction_id ? 'invalid' : ''} aria-invalid={!!errors.transaction_id}
                        onChange={e => { setTxn(e.target.value); setErrors(x => ({ ...x, transaction_id: undefined })); }} />
                      {errors.transaction_id ? <p className="err">{errors.transaction_id}</p> : <p className="hint">{method === 'raast' ? 'Shown on your bank app receipt (also called STAN, reference or Raast ID).' : 'Shown on the receipt and in the confirmation SMS.'}</p>}
                    </div>
                    <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(200px, 1fr))', gap: '0 14px' }}>
                      <div className="ph-field">
                        <label htmlFor="sname">Account holder name</label>
                        <input id="sname" type="text" value={senderName} maxLength={100} autoComplete="name" placeholder="Name on your account"
                          className={errors.sender_name ? 'invalid' : ''} aria-invalid={!!errors.sender_name}
                          onChange={e => { setSenderName(e.target.value); setErrors(x => ({ ...x, sender_name: undefined })); }} />
                        {errors.sender_name && <p className="err">{errors.sender_name}</p>}
                      </div>
                      <div className="ph-field">
                        <label htmlFor="snum">{method === 'raast' ? 'Your mobile number' : 'Number you paid from'}</label>
                        <input id="snum" type="tel" inputMode="tel" value={senderNumber} maxLength={20} autoComplete="tel" placeholder="03XXXXXXXXX"
                          className={errors.sender_number ? 'invalid' : ''} aria-invalid={!!errors.sender_number}
                          onChange={e => { setSenderNumber(e.target.value); setErrors(x => ({ ...x, sender_number: undefined })); }} />
                        {errors.sender_number && <p className="err">{errors.sender_number}</p>}
                      </div>
                    </div>

                    <div className="ph-field">
                      <label htmlFor="shot">Payment screenshot</label>
                      {file && preview ? (
                        <div className="ph-drop-preview">
                          {/* eslint-disable-next-line @next/next/no-img-element */}
                          <img src={preview} alt="Your payment screenshot" />
                          <div style={{ minWidth: 0, flex: 1 }}>
                            <p style={{ margin: 0, fontSize: 14, fontWeight: 600, color: 'var(--dark)', overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }}>{file.name}</p>
                            <p style={{ margin: '2px 0 0', fontSize: 12.5, color: 'var(--muted)' }}>{(file.size / 1024 / 1024).toFixed(2)} MB</p>
                          </div>
                          <button type="button" onClick={clearFile} aria-label="Remove screenshot" style={{ border: 'none', background: 'var(--bg)', borderRadius: 8, padding: 8, cursor: 'pointer', color: 'var(--muted)' }}><X size={16} /></button>
                        </div>
                      ) : (
                        <label htmlFor="shot"
                          className={`ph-drop${drag ? ' drag' : ''}${errors.screenshot ? ' invalid' : ''}`}
                          onDragOver={e => { e.preventDefault(); setDrag(true); }}
                          onDragLeave={() => setDrag(false)}
                          onDrop={e => { e.preventDefault(); setDrag(false); pickFile(e.dataTransfer.files?.[0]); }}>
                          <Upload size={22} color="var(--primary)" />
                          <span><strong style={{ color: 'var(--primary)' }}>Choose a picture</strong> or drag it here</span>
                          <span style={{ fontSize: 12 }}>JPG, PNG or WEBP, up to {MAX_MB} MB</span>
                        </label>
                      )}
                      <input ref={fileRef} id="shot" type="file" accept={ACCEPT.join(',')} style={{ display: 'none' }}
                        onChange={e => pickFile(e.target.files?.[0])} />
                      {errors.screenshot && <p className="err">{errors.screenshot}</p>}
                    </div>

                    <button type="submit" className="ph-paywall-btn" disabled={submitting} style={{ opacity: submitting ? 0.75 : 1 }}>
                      {submitting ? <><Spinner size={16} /> Submitting...</> : <><FileImage size={16} /> Submit payment of Rs {price}</>}
                    </button>
                    <p className="ph-paywall-note"><ShieldCheck size={14} /> Your screenshot is only seen by our team to confirm the payment.</p>
                  </form>
                )}
              </div>
            </div>

            {info && info.payments.length > 0 && (
              <div className="ph-pcard" style={{ marginTop: 24 }}>
                <h2 style={{ marginBottom: 12 }}>Your payments</h2>
                <div style={{ overflowX: 'auto' }}>
                  <table className="ph-history">
                    <thead><tr><th>Date</th><th>Method</th><th>Amount</th><th>Transaction ID</th><th>Status</th></tr></thead>
                    <tbody>
                      {info.payments.map(p => (
                        <tr key={p.id}>
                          <td style={{ whiteSpace: 'nowrap' }}>{fmtDate(p.submittedAt)}</td>
                          <td>{p.methodLabel}</td>
                          <td style={{ whiteSpace: 'nowrap' }}>Rs {p.amount.toLocaleString()}</td>
                          <td style={{ fontFamily: 'monospace' }}>{p.transactionId}</td>
                          <td>
                            <span className={`ph-pill-status ${p.status}`}>{p.status === 'pending' ? 'Under review' : p.status}</span>
                            {p.status === 'approved' && p.periodEnd && <span style={{ fontSize: 12, color: 'var(--muted)', marginLeft: 6 }}>until {fmtDate(p.periodEnd)}</span>}
                          </td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              </div>
            )}
          </>
        )}

        <div className="ph-pcard ph-faq" style={{ marginTop: 24 }}>
          <h2 style={{ marginBottom: 4 }}>Questions</h2>
          {FAQ.map(f => (
            <details key={f.q}>
              <summary>{f.q}</summary>
              <p>{f.a}</p>
            </details>
          ))}
        </div>
      </div>
      <Footer />
    </>
  );
}

function PlanCard({ price }: { price: number }) {
  return (
    <div className="ph-paywall" style={{ maxWidth: 'none', margin: 0 }}>
      <div className="ph-paywall-head">
        <span className="ph-paywall-icon"><Crown size={26} /></span>
        <h2>PrepHub Premium</h2>
        <p>One plan, everything included</p>
      </div>
      <div className="ph-paywall-body">
        <div className="ph-paywall-price"><strong>Rs {price}</strong><span>/ month</span></div>
        <ul>
          {FEATURES.map(f => <li key={f}><CheckCircle size={16} /> {f}</li>)}
        </ul>
        <p style={{ fontSize: 13, color: 'var(--muted)', margin: 0, lineHeight: 1.6, textAlign: 'center' }}>
          Job listings, the typing test and sample MCQs stay free for everyone.
        </p>
      </div>
    </div>
  );
}
