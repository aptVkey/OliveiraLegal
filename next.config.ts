import type { NextConfig } from 'next'

const noindex = [{ key: 'X-Robots-Tag', value: 'noindex, nofollow' }]
const security = [
  { key: 'X-Frame-Options', value: 'DENY' },
  { key: 'X-Content-Type-Options', value: 'nosniff' },
  { key: 'Referrer-Policy', value: 'strict-origin-when-cross-origin' },
  { key: 'Permissions-Policy', value: 'camera=(), microphone=(), geolocation=()' },
]

// Cache do site estático: fontes nunca mudam de conteúdo; imagens raramente;
// CSS/JS podem mudar a cada deploy, por isso o browser revalida em segundo plano.
const cache = (value: string) => [{ key: 'Cache-Control', value }]

const nextConfig: NextConfig = {
  devIndicators: false,
  // Gerador de PDF das notas de honorários: corre em Node, fora do bundle
  serverExternalPackages: ['@react-pdf/renderer'],
  poweredByHeader: false,
  // O site público continua a ser o HTML estático em public/index.html
  // Uma só morada para a página inicial: /index.html redireciona para /
  async redirects() {
    return [
      { source: '/index.html', destination: '/', permanent: true },
      { source: '/politica-de-privacidade.html', destination: '/politica-de-privacidade', permanent: true },
      { source: '/aviso-legal.html', destination: '/aviso-legal', permanent: true },
      { source: '/en/index.html', destination: '/en', permanent: true },
      { source: '/fr/index.html', destination: '/fr', permanent: true },
    ]
  },
  async rewrites() {
    return { beforeFiles: [
      { source: '/', destination: '/index.html' },
      { source: '/politica-de-privacidade', destination: '/politica-de-privacidade.html' },
      { source: '/aviso-legal', destination: '/aviso-legal.html' },
      // Páginas iniciais em inglês e francês (geradas por scripts/i18n/build-home.py)
      { source: '/en', destination: '/en/index.html' },
      { source: '/fr', destination: '/fr/index.html' },
    ], afterFiles: [], fallback: [] }
  },
  async headers() {
    return [
      { source: '/:path*', headers: security },
      { source: '/assets/fonts/:file*', headers: cache('public, max-age=31536000, immutable') },
      { source: '/assets/img/:file*', headers: cache('public, max-age=2592000, stale-while-revalidate=604800') },
      { source: '/assets/brand/:file*', headers: cache('public, max-age=604800, stale-while-revalidate=604800') },
      { source: '/assets/(css|js)/:file*', headers: cache('public, max-age=300, stale-while-revalidate=86400') },
      { source: '/login', headers: noindex },
      { source: '/backoffice/:path*', headers: noindex },
      // Notas de honorários públicas (link secreto): nunca indexadas nem com o link enviado a outros sites
      { source: '/nota/:path*', headers: [...noindex, { key: 'Referrer-Policy', value: 'no-referrer' }, { key: 'Cache-Control', value: 'private, no-store' }] },
      { source: '/backoffice', headers: noindex },
      { source: '/auth/:path*', headers: noindex },
      { source: '/definir-palavra-passe', headers: noindex },
      { source: '/recuperar', headers: noindex },
    ]
  },
}

export default nextConfig
