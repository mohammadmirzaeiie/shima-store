# شیما — Shima

A Persian RTL nail beauty storefront built with Next.js, React, Tailwind CSS, Lucide, and locally hosted Vazirmatn.

```sh
npm ci
npm run dev
```

Open `http://localhost:3000`. To run the production build, use `npm run build` followed by `npm start`.

The sample catalog is in `app/data.js`. Use coupon `NAIL10` for 10% off. Shipping is 65,000 tomans and becomes free at 1,500,000 tomans.

The cart, favorites, recent searches, and demo profile stay in the browser. The API saves trial orders, reviews, questions, and newsletter signups in local JSONL files under `.store/`; this requires a writable disk. Checkout does not collect payment. The local profile does not verify identity.

Before a public launch, connect a real catalog and inventory service, authenticated accounts, durable storage, payment and fulfillment services, and moderation. Replace the placeholder contact details and Enamad badge with verified details.
