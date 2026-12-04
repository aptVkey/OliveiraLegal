import type { Metadata } from 'next'
import './globals.css'
import { DialogHost } from '@/components/dialogs'

export const metadata: Metadata = {
  title: { default: 'Backoffice · Margarida A. Oliveira', template: '%s · Margarida A. Oliveira' },
  robots: { index: false, follow: false },
  icons: { icon: '/assets/brand/favicon.svg' },
}

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="pt-PT">
      <body>{children}<DialogHost /></body>
    </html>
  )
}
