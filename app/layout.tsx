import './globals.css';
import type { Metadata } from 'next';
export const metadata: Metadata = { title: 'Theological University', description: 'Personal theological learning portal' };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="en"><body>{children}</body></html>; }
