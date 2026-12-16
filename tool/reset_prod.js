/**
 * FRESH START for the REAL Firebase project. PERMANENT — there is no undo.
 *
 * Deletes every booking, booked/blocked hour, receipt, refund, report,
 * feedback, notification, open play session + join, queue entry and
 * announcement, and every account EXCEPT the one you name (its login,
 * profile and admin role are kept). Courts, prices and payment accounts
 * are kept.
 *
 *   set GOOGLE_APPLICATION_CREDENTIALS=C:\Users\angel\firebase-key.json
 *   node tool/reset_prod.js owner@email.com --yes
 */
const { initializeApp, applicationDefault } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');
const { getDataConnect } = require('firebase-admin/data-connect');

const PROJECT = 'pickleballcourtbookingsystem';

// Children first; the rest cascade anyway.
const WIPE = `
mutation ResetEmber($keep: String!) {
  receipt_deleteMany(all: true)
  refund_deleteMany(all: true)
  report_deleteMany(all: true)
  feedback_deleteMany(all: true)
  notification_deleteMany(all: true)
  openPlayJoin_deleteMany(all: true)
  blockedHour_deleteMany(all: true)
  openPlay_deleteMany(all: true)
  bookingHour_deleteMany(all: true)
  booking_deleteMany(all: true)
  queueEntry_deleteMany(all: true)
  announcement_deleteMany(all: true)
  user_deleteMany(where: { id: { ne: $keep } })
}`;

async function main() {
  const [keepEmail, flag] = process.argv.slice(2);
  if (!keepEmail || flag !== '--yes') {
    console.log('Usage: node tool/reset_prod.js <owner-email-to-keep> --yes');
    console.log('This PERMANENTLY deletes all records and every other account.');
    process.exit(1);
  }
  if (!process.env.GOOGLE_APPLICATION_CREDENTIALS) {
    console.error('Set GOOGLE_APPLICATION_CREDENTIALS to your service-account key file first.');
    process.exit(1);
  }
  initializeApp({ credential: applicationDefault(), projectId: PROJECT });
  const auth = getAuth();

  const keeper = await auth.getUserByEmail(keepEmail); // fails safely if the email is wrong
  console.log(`Keeping ${keeper.email} (${keeper.uid}), role: ${keeper.customClaims?.role ?? 'none'}`);

  // 1) Database records.
  const dc = getDataConnect({ serviceId: 'emberapp', location: 'asia-southeast1' });
  await dc.executeGraphql(WIPE, { variables: { keep: keeper.uid } });
  console.log('Database cleared (courts, prices and payment accounts kept).');

  // 2) Logins.
  let removed = 0;
  let pageToken;
  do {
    const page = await auth.listUsers(1000, pageToken);
    const uids = page.users.map((u) => u.uid).filter((uid) => uid !== keeper.uid);
    if (uids.length) {
      const res = await auth.deleteUsers(uids);
      removed += res.successCount;
      for (const e of res.errors) console.warn('Could not delete', uids[e.index], e.error.message);
    }
    pageToken = page.pageToken;
  } while (pageToken);
  console.log(`Deleted ${removed} other account(s).`);
  console.log('Done. Reopen the app; sign in again with the kept account.');
}

main().catch((e) => {
  console.error('Reset failed:', e.message || e);
  process.exit(1);
});
