'use client';
import { createContext, useContext, useEffect, useState, useCallback, ReactNode } from 'react';
import toast from 'react-hot-toast';
import { api, getToken, setToken, User, ApiError, SESSION_ENDED_EVENT } from './api';

interface AuthContextValue {
  user: User | null;
  loading: boolean;
  login: (email: string, password: string) => Promise<void>;
  register: (data: { first_name: string; last_name: string; email: string; phone: string; province: string; password: string }) => Promise<{ email: string }>;
  loginWithGoogle: (credential: string) => Promise<User>;
  logout: () => Promise<void>;
  completeProfile: (data: { first_name?: string; last_name?: string; phone: string; province: string }) => Promise<void>;
  resendVerification: (email: string) => Promise<void>;
  /** Re-read the user from the API (e.g. after a payment is approved). */
  refreshUser: () => Promise<User | null>;
  googleClientId: string;
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined);

// googleClientId is read from the server-only GOOGLE_CLIENT_ID env var in
// app/layout.tsx and passed down here, so no NEXT_PUBLIC_ variable is needed.
export function AuthProvider({ children, googleClientId = '' }: { children: ReactNode; googleClientId?: string }) {
  const [user, setUser] = useState<User | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const token = getToken();
    if (!token) {
      setLoading(false);
      return;
    }
    api
      .me()
      .then(res => setUser(res.user))
      // Only a 401 (handled in request()) means the login is invalid. A network
      // blip or server error must not sign the user out.
      .catch(() => { /* keep the token; a 401 already cleared it */ })
      .finally(() => setLoading(false));
  }, []);

  // Single-session enforcement (frontend side). The backend deletes all other
  // tokens when the account signs in somewhere else; here we notice that and
  // sign this device out with a clear message instead of failing silently.
  useEffect(() => {
    const onEnded = () => {
      setUser(prev => {
        if (prev) {
          toast.error('You have been signed out because your account was signed in on another device.', {
            id: 'session-ended',
            duration: 7000,
          });
        }
        return null;
      });
    };
    window.addEventListener(SESSION_ENDED_EVENT, onEnded);
    return () => window.removeEventListener(SESSION_ENDED_EVENT, onEnded);
  }, []);

  // Check the session when the tab becomes active again and every 2 minutes,
  // so an idle device is signed out soon after the account logs in elsewhere.
  useEffect(() => {
    if (!user) return;
    const check = () => {
      if (document.visibilityState === 'visible' && getToken()) {
        api.me().catch(() => { /* a 401 fires SESSION_ENDED_EVENT */ });
      }
    };
    const timer = window.setInterval(check, 120000);
    document.addEventListener('visibilitychange', check);
    window.addEventListener('focus', check);
    return () => {
      window.clearInterval(timer);
      document.removeEventListener('visibilitychange', check);
      window.removeEventListener('focus', check);
    };
  }, [user]);

  const login = useCallback(async (email: string, password: string) => {
    const res = await api.login({ email, password });
    setToken(res.token);
    setUser(res.user);
  }, []);

  const register = useCallback(async (data: { first_name: string; last_name: string; email: string; phone: string; province: string; password: string }) => {
    const res = await api.register(data);
    return { email: res.email };
  }, []);

  const loginWithGoogle = useCallback(async (credential: string) => {
    const res = await api.loginWithGoogle(credential);
    setToken(res.token);
    setUser(res.user);
    return res.user;
  }, []);

  const logout = useCallback(async () => {
    try {
      await api.logout();
    } catch {
      // ignore network errors on logout, still clear local state
    }
    setToken(null);
    setUser(null);
  }, []);

  const completeProfile = useCallback(async (data: { first_name?: string; last_name?: string; phone: string; province: string }) => {
    const res = await api.completeProfile(data);
    setUser(res.user);
  }, []);

  const resendVerification = useCallback(async (email: string) => {
    await api.resendVerification(email);
  }, []);

  const refreshUser = useCallback(async () => {
    if (!getToken()) return null;
    try {
      const res = await api.me();
      setUser(res.user);
      return res.user;
    } catch {
      return null;
    }
  }, []);

  return (
    <AuthContext.Provider value={{ user, loading, login, register, loginWithGoogle, logout, completeProfile, resendVerification, refreshUser, googleClientId }}>
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  const ctx = useContext(AuthContext);
  if (!ctx) throw new Error('useAuth must be used within AuthProvider');
  return ctx;
}

export { ApiError };
