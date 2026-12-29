# FilterNet v2.6.0 (فیلترنت)

**Bilingual ISP Censorship Diagnostics (`Python` + Zero-Dependency `Go` Engine), Cyber Forensic Dark/Light Offline HTML UI, 24 Live DPI Probes, HTTP/2 Bare-IP DoH, Reality SNI Pool & CLI Diff**

**نسخه ۲.۶.۰ ابزار فیلترنت: رابط کاربری Cyber Forensic (تاریک/روشن) با فونت آفلاین Vazirmatn و JetBrains Mono، ۲۴ پروب DPI، مقابله با افت هاپ ۳ و سقوط `split_2b` و ابزار `filternet-go diff`**

Built by **Aiden Azad** — **[V7lthronyx](https://github.com/v7lthronyx1)**

> **[English Guide](#english)** · **[راهنمای کامل فارسی](#persian)** · **[Hiddify / Go Core API](docs/HIDDIFY_INTEGRATION.md)** · **[Beginner Guide (EN)](docs/BEGINNERS_GUIDE_EN.md)** · **[راهنمای ساده فارسی (FA)](docs/BEGINNERS_GUIDE_FA.md)** · **[Cross-Platform Setup](docs/CROSS_PLATFORM_GUIDE.md)** · **[Dedicated Persian Page (README_FA.md)](README_FA.md)**

---

<a id="english"></a>

## English Guide

### What Is New in FilterNet v2.6.0?

1. **Cyber Forensic Dark/Light Offline HTML UI (`~195 KB`) & Fixed `390px` Mobile Layout:**
   Embeds `Vazirmatn` (variable `100–900`) and `JetBrains Mono` (`400`/`700`) WOFF2 fonts directly inside the self-contained HTML report (zero external CDN), adds a Dark/Light toggle, stacks wide telemetry tables into readable 2-row cards under `640px`, fixes RTL/LTR bidi isolation, and displays a 6-layer health score breakdown (`DNS`, `Encrypted DNS`, `Transport`, `DPI`, `CDN/Cloud`, `Speed`).
2. **24 Live DPI Probes & MCI Audit #7 Countermeasures (`sni_end_shift`, `hdr_mid_sni`, `tls12_normal`):**
   Adds new fingerprint tags (`ISP_ACCESS_HOP_LOSS_DEGRADATION`, `INTL_UPLOAD_STALL_CHOKE`, `TCP_SPLIT_2B_BLOCKED_REC_REQUIRED`), prevents single-port transient false positives (`AltPortsBlocked` requires `>= 2` failures), and guides high-loss networks away from `split_2b` toward compact TLS record splitting (`tlshello,10-30,1-5` / `tlshello,10-20,10-20`) with VLESS Reality XHTTP/Vision and BBR.
3. **HTTP/2 Bare-IP DoH, Reality SNI Pool & 1-Click Hiddify/Xray Snippets:**
   Enables HTTP/2 on bare-IP DoH probes (`8.8.8.8`, `9.9.9.9`, `94.140.14.14`), probes a Reality SNI pool (`cloudflare.com`, `cdn.jsdelivr.net`, `microsoft.com`, `dns.google`), and injects `doh_fallbacks`, `loss_resilient_mux: true`, and the best healthy Reality SNI into copy-ready Hiddify/Xray snippets.
4. **Report Diff CLI (`filternet-go diff old.json new.json [--json]`):**
   Compares any two saved JSON reports side-by-side for score, layer deltas, domestic/international speed shifts, added/cleared DPI fingerprints, and gained/lost evasion techniques.
5. **Aggressive Anti-DPI Fingerprinting & Counter-Evasion Suite (`split_5b`, `rec_hdr_split`, `rec_split_10`, `sni_upper_mixed`, `pad_before_sni`, `clean_sni_reality`):**
   Detects operator **Anti-Fragmentation RST Traps** on Cloudflare CDNs (where classic `rec_split_2/5` fails with forged `TCP RST` even on clean domains) and automatically switches to proven sub-5B TLS header splits (`tlshello,1-5,5-15`), TLS header record splits (`2B+3B`), 10-record micro-splits, or mixed-case SNI normalization bypasses.
6. **Zero-Dependency Pure-Go Engine (`pkg/filternet`) + Standalone CLI (`cmd/filternet-go`) & Python Suite (`filternet v2.6.0`):**
   Pure Go `1.22+` standard library engine (`CGO_ENABLED=0`, zero external dependencies) designed for both standalone diagnostics (`filternet-go -i eth0 -redact -lang fa`) and **single-call embedding inside `hiddify-core` / `sing-box` / Android `VpnService` / Flutter apps** via `filternet.RunToHTML(ctx, opts)` (with `SocketProtector` & `CustomDialContext` tunnel-bypass hooks). See **[Hiddify / Go Core Integration Guide](docs/HIDDIFY_INTEGRATION.md)**.
2. **Self-Contained Bilingual Offline HTML Forensic Report (`RenderHTMLBytes` / `RunToHTML`):**
   Outputs a single offline-ready HTML file with live **`فارسی / English`** toggle, **Print / Save as PDF** styling for `195.cra.ir` regulatory complaints, embedded **vector SVG speed curves**, 3-way fault attribution cards, smart protocol/fragment recommendations, and SHA-256 report digest.
3. **Domestic (`IR`) vs International (`EXT`) Speedtest (`MeasureTCPBurst` + `RunMultiStreamDownload` + `MeasureHTTPUpload`):**
   Benchmarks multi-stream throughput, TCP RTT `p50`/`p95`, jitter, and packet loss against clean Iranian endpoints vs international routes simultaneously — proving objectively when international bandwidth collapses while domestic intranet stays fast.
4. **Zero-Stress Cross-Platform Python Menu & Adaptive Iran VPS Setup (`filternet` / `scripts/vps-setup.sh`):**
   Full `11`-protocol generator (`vless-reality-vision`, `vless-reality-xhttp`, `vless-reality-grpc`, `vless-ws-cdn`, `vless-xhttp-cdn`, `vmess-ws`, `trojan-tls`, `ss2022`, `hysteria2`, `tuic`, `wireguard`), terminal Unicode QR codes, adaptive VPS auditing, and Dec-2026 `V4-LAN` DPI/Fastly diagnostics (`~41 KB` & `5.5 KB` stalls, `DoQ 853`, `QUIC 443`, `rec_split_5`).

![FilterNet v2.0 Interactive Menu in Kali Linux](docs/images/01_filternet_overview.png)

### Live Forensic HTML Dashboard & Side-by-Side Filtering Proof (`v2.1.0`)

![Side-by-Side Comparison: Direct Iran MCI Filtering vs Clean Unfiltered Baseline](docs/images/06_filtering_vs_clean_comparison.png)

![Live E2E Verification Terminal: Reality+Fragment Tunnel Bypass Over Raw MCI](docs/images/07_live_e2e_terminal_verification.png)

### Real Dec-2026 Filtering Findings (`eth0` behind VPN on `AS197207`)

![Live FilterNet Probe Showing Dec-2026 Filtering](docs/images/02_how_filtering_breaks_things.png)

| What Breaks | Dec-2026 Empirical Finding | Built-in FilterNet v2.0 Fix |
| :--- | :--- | :--- |
| **Is it my antenna/modem or filtering?** | Tier 1 LAN `0.0%` loss (`0.59 ms`), Tier 2 IR domestic `15/15` OK (`32.61 Mbps`), Vultr-AMS `18.19 Mbps` clean vs VPN `16.7%–23.3%` loss | `filternet probe` 3-Way Attribution (`ISP_CORE_FILTERING_CONFIRMED`) |
| **Sites & DNS fail everywhere** | Forged PCAP DNS surged `102 -> 176` (`+72.5%`) on `53` & `5353`; `HTTPS RR` stripped (`22 -> 8`); `DoT 0/7`, `DoH-Dom 0/5`, `DoQ 0/2`, `HTTP/3 0/6` (`42 out / 0 in`) | `filternet dns-config --target apple|android|chrome|crossplatform|systemd` (Bare-IP `1.1.1.1` DoH) |
| **`apt` / `pip` freeze mid-download** | **Expanded to `3 / 4` Fastly POPs**: `.18.132` (`5.5 KB`, `75` retrans) + **`.130.132` & `.66.132` stall at `~41 KB` on full GET**; only `146.75.118.132` clean (`1.71 Mbps`) | `sudo filternet hosts-pin apply` (verifies full GET before pinning) |
| **DPI cuts connections at 51 ms** | `143` forged `TCP RST`s (`86.7%` `TTL=60`, `51.03 ms` vs `145.73 ms`, `p=3.51e-40`); `ECH GREASE = 0/18`, `rec_split_2/5 = 11/18` | Adaptive profiles with TLS Fragment (`tlshello`, `10-30`, `1-5`) + Reality `Vision` & `XHTTP` |
| **Some VPS IPs lag or drop completely** | `21/59` (`35.6%`) failed (`Linode 5/6`, `DO 6/7`, `OVH 4/5`); Hop-30 `10.71.111.x` loops to `7,628 ms` & `62.5%–75.0%` loss | `filternet server audit` flags high-risk ASNs & picks `iran-cdn-rescue` |

![Adaptive VPS Audit and Multi-Protocol Deploy Preview](docs/images/03_tools_and_fixes_preview.png)

### One-Command Quick Start (All Platforms & VPS)

![Multi-User Multi-Protocol Config Generator with Terminal QR](docs/images/04_cross_platform_quickstart.png)

**Windows 10/11 (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/v7lthronyx1/filternet/main/install.ps1 | iex
filternet
```

**macOS, Linux & Android (Termux):**
```bash
curl -fsSL https://raw.githubusercontent.com/v7lthronyx1/filternet/main/install.sh | bash
filternet
```

**One-Command Adaptive Iran VPS Deploy (Ubuntu / Debian / RHEL / Alpine):**
```bash
curl -fsSL https://raw.githubusercontent.com/v7lthronyx1/filternet/main/scripts/vps-setup.sh | sudo bash -s -- --count 5 --qr
```

**Daily Commands:**
```bash
filternet                                                                # Interactive bilingual wizard (--lang fa for Persian)
filternet probe -i eth0 --redact                                         # Live 3-way check, DNS, DoQ/QUIC, DPI, Fastly full GET & cloud test
sudo filternet hosts-pin apply                                           # Pin Fastly POPs verified on full download (fixes 5.5 KB & ~41 KB stalls)
filternet wg-prepare raw.conf -o clean.conf                              # Optimize WireGuard .conf (MTU 1280, Keepalive 25, DoH Endpoint)
filternet dns-config --target apple -o bare-ip-doh.mobileconfig          # Generate iOS/macOS bare-IP DoH profile (or android / chrome / systemd)
filternet gen --ip 203.0.113.10 --protocols all --count 5 --qr -o ./out  # Generate 11-protocol bundles for 5 users + Fragment + QR
sudo filternet server add-user --users ali,sara                          # Add users to an existing FilterNet VPS deployment
```

---

<a id="persian"></a>

## راهنمای کامل فارسی

### قابلیت‌های جدید نسخه ۲.۶.۰ فیلترنت

۱. **رابط کاربری Cyber Forensic (تاریک/روشن) و فونت آفلاین (`~195 KB`) + رفع کامل نمایش موبایل (`390px`):**
   تعبیه مستقیم فونت‌های `Vazirmatn` و `JetBrains Mono` به‌صورت WOFF2 داخل گزارش HTML (بدون وابستگی به CDN)، کلید تغییر تم تاریک/روشن، تبدیل جدول‌های عریض به کارت‌های دوخطی در موبایل، تراز دقیق راست‌به‌چپ (RTL/LTR) و نمودار ۶ لایه سلامت خط.
۲. **۲۴ پروب زنده DPI و مقابله با اختلالات اخیر همراه اول (`sni_end_shift`، `hdr_mid_sni`، `tls12_normal`):**
   افزودن برچسب‌های `ISP_ACCESS_HOP_LOSS_DEGRADATION`، `INTL_UPLOAD_STALL_CHOKE` و `TCP_SPLIT_2B_BLOCKED_REC_REQUIRED`، رفع خطای کاذب `AltPortsBlocked` (فعال‌سازی فقط با شکست حداقل ۲ پورت) و راهنمای دوری از `split_2b` روی خطوط پُرافت به نفع `TLS Record Split` و `VLESS Reality XHTTP/Vision`.
۳. **DoH آی‌پی خالص روی HTTP/2، استخر `Reality SNI` و کانفیگ یک‌کلیکی Hiddify / Xray:**
   پشتیبانی HTTP/2 برای `8.8.8.8`، `9.9.9.9` و `94.140.14.14`، پویش خودکار `cloudflare.com`، `cdn.jsdelivr.net`، `microsoft.com` و `dns.google` و افزودن خودکار `doh_fallbacks` و `loss_resilient_mux` به اسنیپت آماده کپی.
۴. **مقایسه دو گزارش با `filternet-go diff old.json new.json [--json]`:**
   محاسبه اختلاف امتیاز، تغییرات هر ۶ لایه، افت سرعت داخلی/بین‌المللی، تگ‌های اضافه‌شده یا پاک‌شده و روش‌های دورزدن جدید یا ازدست‌رفته.
۵. **موتور خالص Go بدون هیچ وابستگی خارجی (`pkg/filternet`) + ابزار مستقل خط فرمان (`cmd/filternet-go`):**
   طراحی‌شده با کتابخانه استاندارد Go `1.22+` (`CGO_ENABLED=0` برای لینوکس، اندروید، macOS، iOS و ویندوز) که با یک فراخوانی تابع `filternet.RunToHTML(ctx, opts)` مستقیم داخل هسته‌هایی مثل **`hiddify-core` / `sing-box`** اجرا می‌شود و از هوک‌های `SocketProtector` و `CustomDialContext` برای دور زدن تانل و تست مسیر واقعی اپراتور پشتیبانی می‌کند. راهنمای کامل: **[راهنمای اتصال به Hiddify / Go Core](docs/HIDDIFY_INTEGRATION.md)**.
۲. **گزارش HTML جرم‌شناسی کاملاً آفلاین و دوزبانه (`RunToHTML`):**
   خروجی یک فایل `.html` مستقل با دکمه تغییر زنده **`فارسی / English`**، استایل آماده چاپ و **PDF برای شکایت سامانه ۱۹۵**، نمودار برداری `SVG` سرعت داخلی در برابر بین‌المللی، تفکیک سه‌مسیره خطا، پیشنهاد پروتکل و فرگمنت و امضای `SHA-256`.
۳. **تست سرعت مقایسه داخل کشور (`IR`) در برابر خارج از کشور (`EXT`):**
   سنجش همزمان دانلود چندجریانه، آپلود، پینگ `p50`/`p95`، جیتر و Packet Loss روی سرورهای تمیز داخلی در مقایسه با مسیر بین‌المللی جهت اثبات علمی اختلال عمدی بین‌الملل.
۴. **منوی دوزبانه پایتون، استقرار تک‌دستوری VPS و تست‌های آذر ۱۴۰۵:**
   تولید `۱۱` پروتکل به هر تعداد کاربر + Xray Fragment + Sing-box + Clash + QR کد مستقیم در ترمینال + تشخیص قفل `~41 KB` و `5.5 KB` Fastly، `DoQ 853` و `HTTP/3 QUIC`.

**اجرای مستقیم ابزار Go (تست کامل + تولید گزارش HTML):**
```bash
go run ./cmd/filternet-go -i eth0 -redact -lang fa -o filternet-report.html
```

![پیش‌نمایش گزارش HTML جرم‌شناسی و مقایسه فیلترینگ در برابر مسیر تمیز](docs/images/06_filtering_vs_clean_comparison.png)

### نصب و اجرای فوری

**ویندوز (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/v7lthronyx1/filternet/main/install.ps1 | iex
filternet menu --lang fa
```

**مک، لینوکس و اندروید (Termux):**
```bash
curl -fsSL https://raw.githubusercontent.com/v7lthronyx1/filternet/main/install.sh | bash
filternet menu --lang fa
```

**راه‌اندازی یک‌دستوری سرور VPS (برای مثال برای ۵ کاربر همراه با QR کد):**
```bash
curl -fsSL https://raw.githubusercontent.com/v7lthronyx1/filternet/main/scripts/vps-setup.sh | sudo bash -s -- --count 5 --qr
```

---

## Docs & Companion Forensics

- [Hiddify / Go Core Integration Guide (`pkg/filternet` & `RunToHTML`)](docs/HIDDIFY_INTEGRATION.md)
- [Beginner Guide — No Tech Skills Needed (EN)](docs/BEGINNERS_GUIDE_EN.md) · [راهنمای ساده فارسی (FA)](docs/BEGINNERS_GUIDE_FA.md)
- [Cross-Platform Setup Guide (Windows, macOS, Linux, Android/Termux)](docs/CROSS_PLATFORM_GUIDE.md)
- [MCI (`AS197207`) Multi-Session Forensic Findings (V1–V4 Dec 2026)](docs/MCI_FORENSIC_FINDINGS.md)
- [Root Causes & Applied Fixes](docs/TIMELINE_AND_FIXES.md) · [Manual Diagnostics Guide](docs/DIAGNOSTICS_GUIDE.md)
- Full `dumpcap`/`tshark` PCAP captures & legal complaint bundles (`195.cra.ir`): **[shitnet](https://github.com/v7lthronyx1/shitnet)**

No private keys, subscriber IPs, or raw packet captures live in this repository ([SECURITY.md](SECURITY.md) · [CONTRIBUTING.md](CONTRIBUTING.md)).

MIT License — Copyright (c) 2026 **Aiden Azad (V7lthronyx)**
