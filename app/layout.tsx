import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Poupa+ | Descubra oportunidades de poupança",
  description: "Peça uma análise gratuita às suas despesas de energia e descubra oportunidades de poupança em eletricidade e gás.",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="pt-PT"><body>{children}</body></html>;
}