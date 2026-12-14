// Copies the SMQR verifier from @smqr/core (packages/smqr in smqr-api) into this site, so the site
// builds on its own and runs exactly the verifier the app and API use.
// Run after changing packages/smqr/src in smqr-api: npm run sync-verifier
// Source folder: $SMQR_CORE_DIR, or ../smqr-api/packages/smqr next to this repository.
import { copyFileSync, existsSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const core = resolve(process.env.SMQR_CORE_DIR ?? join(here, "../../smqr-api/packages/smqr"));
const from = join(core, "src");
const to = join(here, "../src/smqr");
if (!existsSync(join(from, "profile-e.ts"))) {
  console.error(`No verifier source at ${from}. Clone smqr-api next to this repository, or set SMQR_CORE_DIR.`);
  process.exit(1);
}
for (const f of ["encoding.ts", "profile-e.ts"]) {
  copyFileSync(join(from, f), join(to, f));
  console.log(`copied ${f}`);
}
