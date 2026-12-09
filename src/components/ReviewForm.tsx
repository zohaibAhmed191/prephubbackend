'use client';
import { useState } from 'react';
import toast from 'react-hot-toast';
import { Star, Send, CheckCircle2, MessageSquareHeart } from 'lucide-react';
import { api, ApiError } from '@/lib/api';
import { useAuth } from '@/lib/auth-context';

const LABELS = ['', 'Poor', 'Fair', 'Good', 'Very good', 'Excellent'];
const MAX_MESSAGE = 2000;

/** "Rate us" form on the homepage. Saves to the reviews table via /api/reviews. */
export default function ReviewForm() {
  const { user } = useAuth();
  const [rating, setRating] = useState(0);
  const [hover, setHover] = useState(0);
  const [nameInput, setNameInput] = useState<string | null>(null);
  const [message, setMessage] = useState('');
  const [website, setWebsite] = useState(''); // honeypot, hidden from people
  const [errors, setErrors] = useState<Record<string, string>>({});
  const [submitting, setSubmitting] = useState(false);
  const [done, setDone] = useState(false);

  // Pre-fill the name for logged-in users until they type their own.
  const defaultName = user ? [user.first_name, user.last_name].filter(Boolean).join(' ') || user.name || '' : '';
  const name = nameInput ?? defaultName;
  const shown = hover || rating;

  const validate = () => {
    const e: Record<string, string> = {};
    if (rating < 1) e.rating = 'Please choose a star rating.';
    if (name.trim().length < 2) e.name = 'Please enter your name.';
    if (message.trim().length < 5) e.message = 'Please write a little more so we can understand your suggestion.';
    return e;
  };

  const onSubmit = async (ev: React.FormEvent) => {
    ev.preventDefault();
    const e = validate();
    setErrors(e);
    if (Object.keys(e).length) return;
    setSubmitting(true);
    try {
      await api.submitReview({ name: name.trim(), rating, message: message.trim(), website });
      setDone(true);
      toast.success('Thank you for your feedback!');
    } catch (err) {
      if (err instanceof ApiError && err.errors) {
        const fe: Record<string, string> = {};
        Object.entries(err.errors).forEach(([k, v]) => { if (v[0]) fe[k] = v[0]; });
        setErrors(fe);
      }
      toast.error(err instanceof ApiError ? err.message : 'Could not send your feedback. Please try again.');
    } finally {
      setSubmitting(false);
    }
  };

  const reset = () => {
    setRating(0);
    setHover(0);
    setMessage('');
    setNameInput(null);
    setErrors({});
    setDone(false);
  };

  return (
    <section className="rv-wrap" aria-labelledby="rate-us-title">
      <div className="rv-intro">
        <span className="rv-badge"><MessageSquareHeart size={14} /> Your feedback</span>
        <h2 id="rate-us-title">Rate us and help us improve</h2>
        <p>
          PrepHub PK is built for students like you. Tell us what you like and what we should add or fix.
          We read every message.
        </p>
      </div>

      <div className="rv-card">
        {done ? (
          <div className="rv-done" role="status" aria-live="polite">
            <CheckCircle2 size={40} color="#16A34A" />
            <h3>Thank you, {name.trim().split(' ')[0] || 'friend'}!</h3>
            <p>Your feedback has been sent. It helps us make PrepHub PK better for everyone.</p>
            <button type="button" className="rv-btn-ghost" onClick={reset}>Send another response</button>
          </div>
        ) : (
          <form onSubmit={onSubmit} noValidate>
            <fieldset className="rv-field" aria-describedby={errors.rating ? 'rv-err-rating' : undefined}>
              <legend className="rv-label">How would you rate PrepHub PK? <span aria-hidden="true">*</span></legend>
              <div className="rv-stars" role="radiogroup" aria-label="Star rating" onMouseLeave={() => setHover(0)}>
                {[1, 2, 3, 4, 5].map(n => (
                  <label key={n} className="rv-star" onMouseEnter={() => setHover(n)}>
                    <input
                      type="radio"
                      name="rating"
                      value={n}
                      checked={rating === n}
                      onChange={() => { setRating(n); setErrors(p => ({ ...p, rating: '' })); }}
                      aria-label={`${n} star${n > 1 ? 's' : ''}: ${LABELS[n]}`}
                    />
                    <Star size={34} fill={n <= shown ? '#F59E0B' : 'none'} color={n <= shown ? '#F59E0B' : '#CBD5E1'} strokeWidth={1.6} />
                  </label>
                ))}
                <span className="rv-star-label" aria-hidden="true">{shown ? LABELS[shown] : 'Tap a star'}</span>
              </div>
              {errors.rating && <p className="rv-error" id="rv-err-rating">{errors.rating}</p>}
            </fieldset>

            <div className="rv-field">
              <label className="rv-label" htmlFor="rv-name">Your name <span aria-hidden="true">*</span></label>
              <input
                id="rv-name"
                className={`rv-input${errors.name ? ' invalid' : ''}`}
                value={name}
                onChange={e => { setNameInput(e.target.value); setErrors(p => ({ ...p, name: '' })); }}
                maxLength={100}
                autoComplete="name"
                placeholder="e.g. Ali Khan"
                aria-invalid={!!errors.name}
                aria-describedby={errors.name ? 'rv-err-name' : undefined}
              />
              {errors.name && <p className="rv-error" id="rv-err-name">{errors.name}</p>}
            </div>

            <div className="rv-field">
              <label className="rv-label" htmlFor="rv-message">How can we improve? <span aria-hidden="true">*</span></label>
              <textarea
                id="rv-message"
                className={`rv-input rv-textarea${errors.message ? ' invalid' : ''}`}
                value={message}
                onChange={e => { setMessage(e.target.value.slice(0, MAX_MESSAGE)); setErrors(p => ({ ...p, message: '' })); }}
                rows={4}
                placeholder="Tell us what you liked, what is missing, or what we should add next..."
                aria-invalid={!!errors.message}
                aria-describedby={errors.message ? 'rv-err-message' : 'rv-count'}
              />
              <div className="rv-under">
                {errors.message ? <p className="rv-error" id="rv-err-message">{errors.message}</p> : <span />}
                <span className="rv-count" id="rv-count">{message.length}/{MAX_MESSAGE}</span>
              </div>
            </div>

            {/* Honeypot: hidden from people, bots fill it and get ignored */}
            <div className="rv-hp" aria-hidden="true">
              <label htmlFor="rv-website">Website</label>
              <input id="rv-website" tabIndex={-1} autoComplete="off" value={website} onChange={e => setWebsite(e.target.value)} />
            </div>

            <button type="submit" className="rv-btn" disabled={submitting}>
              {submitting ? <span className="spinner" style={{ width: 16, height: 16, borderWidth: 2 }} /> : <Send size={16} />}
              {submitting ? 'Sending...' : 'Submit feedback'}
            </button>
          </form>
        )}
      </div>

      <style>{`
        .rv-wrap{display:grid;grid-template-columns:minmax(240px,1fr) 1.4fr;gap:32px;align-items:center;margin:0 auto 64px}
        .rv-badge{display:inline-flex;align-items:center;gap:6px;background:#FFFBEB;color:#B45309;font-size:12px;font-weight:700;padding:5px 12px;border-radius:999px;margin-bottom:14px}
        .rv-intro h2{font-size:26px;font-weight:700;color:var(--dark);margin-bottom:10px}
        .rv-intro p{font-size:15px;color:var(--muted);line-height:1.7;margin:0}
        .rv-card{background:var(--white);border:1.5px solid var(--border);border-radius:20px;padding:24px;box-shadow:0 10px 30px -18px rgba(15,23,42,.25)}
        .rv-field{border:0;padding:0;margin:0 0 16px;min-width:0}
        .rv-label{display:block;font-size:14px;font-weight:700;color:var(--dark);margin-bottom:8px;padding:0}
        .rv-label span{color:#DC2626}
        .rv-stars{display:flex;align-items:center;gap:4px;flex-wrap:wrap}
        .rv-star{position:relative;cursor:pointer;line-height:0;padding:2px;border-radius:8px;transition:transform .12s}
        .rv-star:hover{transform:scale(1.08)}
        .rv-star input{position:absolute;opacity:0;width:1px;height:1px;margin:0}
        .rv-star:has(input:focus-visible){outline:2px solid var(--primary);outline-offset:2px}
        .rv-star-label{margin-left:10px;font-size:14px;font-weight:600;color:var(--muted)}
        .rv-input{width:100%;border:1.5px solid var(--border);border-radius:12px;padding:11px 14px;font-size:15px;font-family:inherit;color:var(--dark);background:var(--white);outline:none;transition:border-color .15s,box-shadow .15s}
        .rv-input:focus{border-color:var(--primary);box-shadow:0 0 0 4px var(--primary-light)}
        .rv-input.invalid{border-color:#DC2626}
        .rv-textarea{resize:vertical;min-height:110px;line-height:1.6}
        .rv-under{display:flex;justify-content:space-between;align-items:flex-start;gap:12px;margin-top:4px}
        .rv-count{font-size:12px;color:var(--muted-light);white-space:nowrap}
        .rv-error{font-size:13px;color:#DC2626;margin:6px 0 0}
        .rv-hp{position:absolute;left:-10000px;top:auto;width:1px;height:1px;overflow:hidden}
        .rv-btn{display:inline-flex;align-items:center;justify-content:center;gap:8px;width:100%;padding:13px 18px;border:0;border-radius:12px;background:var(--primary);color:#fff;font-size:15px;font-weight:700;font-family:inherit;cursor:pointer;transition:background .15s}
        .rv-btn:hover:not(:disabled){background:var(--primary-dark)}
        .rv-btn:disabled{opacity:.7;cursor:not-allowed}
        .rv-btn:focus-visible,.rv-btn-ghost:focus-visible{outline:2px solid var(--primary);outline-offset:2px}
        .rv-done{text-align:center;padding:24px 8px}
        .rv-done h3{font-size:20px;font-weight:700;color:var(--dark);margin:12px 0 6px}
        .rv-done p{font-size:15px;color:var(--muted);margin:0 0 18px}
        .rv-btn-ghost{border:1.5px solid var(--border);background:var(--white);color:var(--primary);font-weight:700;font-size:14px;padding:9px 16px;border-radius:11px;cursor:pointer;font-family:inherit}
        @media(max-width:900px){.rv-wrap{grid-template-columns:1fr;gap:20px}}
        @media(max-width:480px){.rv-card{padding:18px}.rv-star svg{width:30px;height:30px}}
      `}</style>
    </section>
  );
}
