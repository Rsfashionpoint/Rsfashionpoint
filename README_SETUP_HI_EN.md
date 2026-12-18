# RS FASHION POINT — iPhone + Computer Cloud App

This is a responsive Progressive Web App (PWA) source package. It is designed to run in Safari on iPhone and in a modern desktop browser. Shared records are stored in Supabase so the same account can access them from both devices.

## Setup required before it works
This package is source code, not a hosted/live app. You need to create a Supabase project and publish the files to an HTTPS host.

### 1. Create cloud database
1. Create a project at https://supabase.com/
2. Open SQL Editor and run the complete `supabase_schema.sql` script.
3. Open Project Settings -> API.
4. Copy Project URL and anon/public key (never use service_role key in browser).

### 2. Configure the app
Open `config.js` and replace:
- `YOUR_SUPABASE_PROJECT_URL`
- `YOUR_SUPABASE_ANON_KEY`

### 3. Publish
Upload `index.html`, `config.js`, `manifest.json`, and `sw.js` to an HTTPS static host (for example, your existing website host or a static hosting provider). Keep all files in the same folder.

### 4. Open on devices
- iPhone: open the HTTPS URL in Safari -> Share -> Add to Home Screen.
- Computer: open the same HTTPS URL in Chrome, Edge, Safari, or Firefox.
- Sign up/login with the same account on both devices. Both connect to the same cloud database.

## Included
- Cloud login/signup with Supabase Auth
- Products: Shirt, T-Shirt, Jeans, Lower, Trouser; sizes S, M, L, XL, XXL, 28, 30, 32
- Stock quantities, colour, barcode number, purchase/selling prices
- Purchase and sales records; stock quantity changes on purchase/sale
- Customer name, mobile, address and WhatsApp opt-in
- Low-stock summary, sales/purchase/profit summary
- Responsive iPhone and desktop layout

## Not yet production-complete
- The current sales/purchase stock update is a simple client workflow, not a database transaction; simultaneous sales from two devices can cause a stock race. A production deployment should move these operations into secure Postgres RPC functions.
- Live camera barcode scanning, image storage/gallery, supplier ledger, GST invoice printing, returns, payment/credit ledger and automatic WhatsApp Business Platform broadcasts are not implemented in this source package.
- WhatsApp action currently opens a customer chat with a prefilled text. It does not send automatically. Bulk messaging requires Meta WhatsApp Business Platform setup, approved templates and customer opt-in.
- Configure Supabase Auth email settings and strong account security before real customer data is entered.
- Use HTTPS only. Back up business records regularly.
