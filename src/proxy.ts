import { NextResponse, type NextRequest } from 'next/server';

// Guards the /api/* path of the website.
//
// 1. Someone opening www.prephubpk.com/api/... directly in a browser (or a
//    simple scraper) gets a plain 404. Only requests made by this website's
//    own code (src/lib/api.ts adds the X-PH-Client header) are let through.
// 2. Requests that are let through get the secret FRONTEND_API_KEY header
//    before they are forwarded to the Laravel backend, which rejects any
//    API request without it. So the backend cannot be used directly either.
//
// FRONTEND_API_KEY is a server-only environment variable (set in Vercel),
// it is never sent to the browser.
export function proxy(request: NextRequest) {
  if (request.headers.get('x-ph-client') !== 'web') {
    return NextResponse.json({ message: 'Not found.' }, { status: 404, headers: { 'X-Robots-Tag': 'noindex' } });
  }

  const headers = new Headers(request.headers);
  headers.delete('x-ph-key');
  const key = process.env.FRONTEND_API_KEY;
  if (key) headers.set('x-ph-key', key);

  return NextResponse.next({ request: { headers } });
}

export const config = {
  matcher: '/api/:path*',
};
