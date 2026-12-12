'use client';
import Link from 'next/link';
import { Crown, CheckCircle, Lock, Clock } from 'lucide-react';
import { useAuth } from '@/lib/auth-context';
import { PREMIUM_PRICE } from '@/lib/api';

const FEATURES = [
  'Every MCQ for your job, with answers and explanations',
  'Unlimited timed mock tests with instant results',
  'Topic notes, key points and past questions',
  'Progress tracking and weak-area analysis',
];

type Props = {
  /** Short line above the features, e.g. "Mock tests are part of Premium." */
  title?: string;
  message?: string;
  /** Opens the login modal for logged-out visitors. */
  onLogin?: () => void;
  /** 'page' adds outer spacing for a full-page lock screen. */
  variant?: 'page' | 'inline';
};

/** Shown in place of premium content (MCQs, mock tests, prep material). */
export default function Paywall({ title = 'Unlock PrepHub Premium', message, onLogin, variant = 'inline' }: Props) {
  const { user } = useAuth();

  return (
    <div className={`ph-paywall${variant === 'page' ? ' page' : ''}`}>
      <div className="ph-paywall-head">
        <span className="ph-paywall-icon"><Crown size={26} /></span>
        <h2>{title}</h2>
        <p>{message || 'Subscribe to unlock all MCQs, mock tests and prep material for every job.'}</p>
      </div>
      <div className="ph-paywall-body">
        <div className="ph-paywall-price">
          <strong>Rs {PREMIUM_PRICE}</strong><span>/ month</span>
        </div>
        <ul>
          {FEATURES.map(f => (
            <li key={f}><CheckCircle size={16} /> {f}</li>
          ))}
        </ul>
        {user ? (
          <Link href="/premium" className="ph-paywall-btn">
            <Crown size={16} /> Get Premium
          </Link>
        ) : (
          <button type="button" onClick={onLogin} className="ph-paywall-btn">
            <Lock size={16} /> Log in to subscribe
          </button>
        )}
        <p className="ph-paywall-note"><Clock size={13} /> Pay with any bank app, Easypaisa or JazzCash. Activated within a few hours.</p>
      </div>
    </div>
  );
}
