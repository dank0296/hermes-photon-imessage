import "dotenv/config";
import { Spectrum } from "spectrum-ts";
import { imessage } from "@spectrum-ts/imessage";
import { execSync } from "child_process";

const app = await Spectrum({
  projectId: process.env.PROJECT_ID!,
  projectSecret: process.env.PROJECT_SECRET!,
  providers: [imessage.config()],
});

console.log("📱 Photon iMessage bridge ready");

for await (const [space, message] of app.messages) {
  if (message.content.type !== "text") continue;

  const text = message.content.text;
  console.log(`📩 ${text}`);

  try {
    const reply = execSync(
      `hermes chat -q "${text.replace(/"/g, '\\"')}" --quiet`,
      { timeout: 120_000, encoding: "utf-8" }
    );
    const clean = reply.trim() || "I'm not sure how to respond.";
    await space.send(clean);
  } catch {
    try { await space.send("Sorry, something went wrong."); } catch {}
  }
}