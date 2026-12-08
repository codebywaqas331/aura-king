import { spawn } from "node:child_process";
import { access, cp, rm } from "node:fs/promises";

const vite = spawn(
  process.execPath,
  ["node_modules/vite/bin/vite.js", "build"],
  {
    stdio: "inherit",
    env: {
      ...process.env,
      NITRO_PRESET: "node-server",
    },
  },
);

const exitCode = await new Promise((resolve, reject) => {
  vite.once("error", reject);
  vite.once("exit", (code, signal) => {
    resolve(signal ? 1 : (code ?? 1));
  });
});

if (exitCode !== 0) {
  process.exitCode = exitCode;
} else {
  await access(".output/server/index.mjs");
  await rm("build", { recursive: true, force: true });
  await cp(".output", "build", { recursive: true });
  await access("build/server/index.mjs");
  console.log("Hostinger output ready in build/; Node server entry: .output/server/index.mjs");
}
