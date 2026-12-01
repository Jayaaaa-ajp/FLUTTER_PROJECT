/**
 * One-time setup for the REAL Firebase database (not the emulator):
 * adds the price settings and Court 1 / Court 2. Safe to run again
 * (it updates the same rows). Adds no test users or bookings.
 *
 * Run once, from the ember_app folder:
 *   npm install firebase-admin
 *   set GOOGLE_APPLICATION_CREDENTIALS=C:\path\to\firebase-key.json
 *   node tool/setup_prod.js
 *
 * The key file comes from Firebase console → Project settings →
 * Service accounts → Generate new private key. Keep it private and
 * outside this project folder.
 */
const { initializeApp, applicationDefault } = require('firebase-admin/app');
const { getDataConnect } = require('firebase-admin/data-connect');

const PROJECT = 'pickleballcourtbookingsystem';

const SETUP = `
mutation SetupEmber {
  settings_upsert(data: {
    id: "main", rateMorning: 400, rateMidday: 350, rateAfternoon: 450, rateEvening: 500,
    openHour: 6, closeHour: 22, paddleFee: 80, holdMinutes: 10, maxHours: 3,
    downPaymentPercent: 50, openPlayPrice: 100
  })
  court_upsertMany(data: [
    {
      id: "11111111-1111-4111-8111-111111111111", number: 1, name: "Court 1",
      description: "Covered court with LED night lights. Closest to the lounge and parking, so it is easy for groups with gear.",
      details: "Covered roof\\nLED night lights\\nUp to 4 players\\nFree parking\\nWater station"
    },
    {
      id: "22222222-2222-4222-8222-222222222222", number: 2, name: "Court 2",
      description: "Covered court with LED night lights and a spectator bench.",
      details: "Covered roof\\nLED night lights\\nUp to 4 players\\nSpectator bench\\nFree parking"
    }
  ])
}`;

async function main() {
  if (!process.env.GOOGLE_APPLICATION_CREDENTIALS) {
    console.error('Set GOOGLE_APPLICATION_CREDENTIALS to your service-account key file first (see the top of this file).');
    process.exit(1);
  }
  initializeApp({ credential: applicationDefault(), projectId: PROJECT });
  const dc = getDataConnect({ serviceId: 'emberapp', location: 'asia-southeast1' });
  await dc.executeGraphql(SETUP);
  const res = await dc.executeGraphql('query { courts(orderBy: { number: ASC }) { number name } settings(id: "main") { rateMorning rateEvening } }');
  console.log('Done. Courts:', res.data.courts.map((c) => c.name).join(', '));
  console.log('Prices: from', res.data.settings.rateMorning, 'to', res.data.settings.rateEvening, 'per hour');
  console.log('Pull down to refresh the app (or reopen it).');
}

main().catch((e) => {
  console.error('Setup failed:', e.message || e);
  process.exit(1);
});
