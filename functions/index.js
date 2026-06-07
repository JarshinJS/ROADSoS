const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();

exports.cleanupExpiredSessions =
  functions.pubsub
    .schedule("every 30 minutes")
    .onRun(async (context) => {
      const db = admin.database();
      const now = Date.now();
      const snap = await db.ref("sos_sessions").once("value");
      const updates = {};
      snap.forEach((child) => {
        const expiresAt = child.val()?.meta?.expiresAt;
        if (expiresAt && expiresAt < now) {
          updates[child.key] = null;
        }
      });
      if (Object.keys(updates).length > 0) {
        await db.ref("sos_sessions").update(updates);
        console.log(`Cleaned up ${Object.keys(updates).length} expired sessions.`);
      }
      return null;
    });
