#!/usr/bin/env node
/**
 * Gives a Firebase account the owner role (custom claim role: "owner").
 * The server checks this claim on every admin query and mutation.
 *
 * Local emulator (no setup needed, emulators must be running):
 *   node tool/make_owner.js owner@email.com
 *
 * Real Firebase project (run once, from a trusted computer):
 *   npm install firebase-admin
 *   set GOOGLE_APPLICATION_CREDENTIALS=path\to\service-account.json
 *   node tool/make_owner.js owner@email.com --prod
 *
 * The owner must log out and back in afterwards so the app sees the claim.
 */
const PROJECT = 'pickleballcourtbookingsystem';
const AUTH_EMU = process.env.FIREBASE_AUTH_EMULATOR_HOST || '127.0.0.1:9099';

async function emulator(email) {
  const base = `http://${AUTH_EMU}/identitytoolkit.googleapis.com/v1/projects/${PROJECT}`;
  const headers = { 'Content-Type': 'application/json', Authorization: 'Bearer owner' };
  const found = await fetch(`${base}/accounts:lookup`, {
    method: 'POST', headers, body: JSON.stringify({ email: [email] }),
  }).then((r) => r.json());
  const user = found.users && found.users[0];
  if (!user) throw new Error(`No emulator account for ${email}. Sign up in the app first.`);
  const res = await fetch(`${base}/accounts:update`, {
    method: 'POST', headers,
    body: JSON.stringify({ localId: user.localId, customAttributes: JSON.stringify({ role: 'owner' }) }),
  });
  if (!res.ok) throw new Error(await res.text());
  return user.localId;
}

async function production(email) {
  // firebase-admin v12+ style (v14 removed admin.auth()).
  const { initializeApp, applicationDefault } = require('firebase-admin/app');
  const { getAuth } = require('firebase-admin/auth');
  initializeApp({ credential: applicationDefault(), projectId: PROJECT });
  const auth = getAuth();
  const user = await auth.getUserByEmail(email);
  await auth.setCustomUserClaims(user.uid, { ...(user.customClaims || {}), role: 'owner' });
  return user.uid;
}

(async () => {
  const [email, flag] = process.argv.slice(2);
  if (!email) {
    console.log('Usage: node tool/make_owner.js <email> [--prod]');
    process.exit(1);
  }
  const uid = flag === '--prod' ? await production(email) : await emulator(email);
  console.log(`${email} (${uid}) is now the Pickleball App owner${flag === '--prod' ? '' : ' on the emulator'}.`);
  console.log('Log out and back in on the phone, then use "Owner? Admin login" or Profile → Open admin app.');
})().catch((e) => {
  console.error(e.message || e);
  process.exit(1);
});
