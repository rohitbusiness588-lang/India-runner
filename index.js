const { onCall, onRequest, HttpsError } = require("firebase-functions/v2/https");
const { initializeApp } = require("firebase-admin/app");
const { getFirestore, FieldValue } = require("firebase-admin/firestore");
const crypto = require("crypto");

initializeApp();
const db = getFirestore();

exports.submitScore = onCall({ enforceAppCheck: false }, async (request) => {
  if (!request.auth) throw new HttpsError("unauthenticated", "Login required.");
  const score = Number(request.data?.score);
  if (!Number.isSafeInteger(score) || score < 0 || score > 10000000) {
    throw new HttpsError("invalid-argument", "Invalid score.");
  }
  const uid = request.auth.uid;
  const ref = db.collection("players").doc(uid);
  await db.runTransaction(async (tx) => {
    const snap = await tx.get(ref);
    const old = snap.exists ? Number(snap.get("highScore") || 0) : 0;
    tx.set(ref, {
      uid,
      displayName: String(request.auth.token.name || "Runner").slice(0, 24),
      highScore: Math.max(old, score),
      updatedAt: FieldValue.serverTimestamp()
    }, { merge: true });
  });
  return { accepted: true };
});

exports.getLeaderboard = onCall({ enforceAppCheck: false }, async (request) => {
  if (!request.auth) throw new HttpsError("unauthenticated", "Login required.");
  const snap = await db.collection("players").orderBy("highScore", "desc").limit(50).get();
  return { entries: snap.docs.map((d, i) => ({
    rank: i + 1, uid: d.id, displayName: d.get("displayName") || "Runner",
    highScore: d.get("highScore") || 0
  })) };
});

exports.claimDailyReward = onCall({ enforceAppCheck: false }, async (request) => {
  if (!request.auth) throw new HttpsError("unauthenticated", "Login required.");
  const uid = request.auth.uid;
  const playerRef = db.collection("players").doc(uid);
  const claimRef = db.collection("dailyClaims").doc(uid);
  const result = await db.runTransaction(async (tx) => {
    const claim = await tx.get(claimRef);
    const now = Date.now();
    const last = claim.exists ? Number(claim.get("claimedAtMs") || 0) : 0;
    const remaining = 86400000 - (now - last);
    if (remaining > 0) return { success: false, remainingMs: remaining, coins: 0 };
    tx.set(claimRef, { claimedAtMs: now, updatedAt: FieldValue.serverTimestamp() });
    tx.set(playerRef, {
      coins: FieldValue.increment(100),
      updatedAt: FieldValue.serverTimestamp()
    }, { merge: true });
    return { success: true, coins: 100, remainingMs: 86400000 };
  });
  return result;
});

// AdMob SSV callback. Configure this exact URL in the rewarded ad unit's SSV settings.
// Set custom_data to the Firebase UID. Verify signature before granting any reward.
exports.admobSsv = onRequest({ cors: false }, async (req, res) => {
  try {
    const raw = req.originalUrl.split("?")[1] || "";
    const params = new URLSearchParams(raw);
    const signature = params.get("signature");
    const keyId = Number(params.get("key_id"));
    if (!signature || !Number.isFinite(keyId)) return res.status(400).send("missing signature");
    const signedPart = raw.split("&signature=")[0];
    const keysResp = await fetch("https://www.gstatic.com/admob/reward/verifier-keys.json");
    if (!keysResp.ok) return res.status(503).send("key service unavailable");
    const keyData = await keysResp.json();
    const key = (keyData.keys || []).find(k => Number(k.keyId) === keyId);
    if (!key) return res.status(400).send("unknown key");
    const publicKey = key.pem
      ? crypto.createPublicKey(key.pem)
      : crypto.createPublicKey({
          key: { kty: "EC", crv: "P-256", x: key.x, y: key.y },
          format: "jwk"
        });
    const sig = Buffer.from(signature.replace(/-/g, "+").replace(/_/g, "/"), "base64");
    // AdMob SSV uses ECDSA with SHA-256 and DER-encoded signature.
    const valid = crypto.verify("sha256", Buffer.from(signedPart), {
      key: publicKey, dsaEncoding: "der"
    }, sig);
    if (!valid) return res.status(400).send("invalid signature");
    const uid = params.get("custom_data") || params.get("user_id");
    const transactionId = params.get("transaction_id");
    if (!uid || !transactionId) return res.status(400).send("missing claim data");
    const claimRef = db.collection("adClaims").doc(transactionId);
    const playerRef = db.collection("players").doc(uid);
    await db.runTransaction(async tx => {
      const prior = await tx.get(claimRef);
      if (prior.exists) return;
      tx.create(claimRef, { uid, transactionId, createdAt: FieldValue.serverTimestamp() });
      tx.set(playerRef, { coins: FieldValue.increment(50), updatedAt: FieldValue.serverTimestamp() }, { merge: true });
    });
    return res.status(200).send("OK");
  } catch (err) {
    console.error("AdMob SSV failure", err);
    return res.status(500).send("verification error");
  }
});
