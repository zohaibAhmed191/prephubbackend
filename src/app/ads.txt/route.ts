// Serves /ads.txt for Google AdSense. Set ADSENSE_CLIENT (ca-pub-...) in Vercel;
// the publisher ID here is the same number without the "ca-" prefix.
export const dynamic = 'force-static';

export function GET() {
  const client = process.env.ADSENSE_CLIENT?.trim() || '';
  const pub = client.replace(/^ca-/, '');
  const body = pub
    ? `google.com, ${pub}, DIRECT, f08c47fec0942fa0\n`
    : '# ads.txt: no advertising partners yet\n';
  return new Response(body, { headers: { 'Content-Type': 'text/plain; charset=utf-8' } });
}
