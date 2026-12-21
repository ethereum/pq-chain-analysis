---
id: contract-a939b017-rotate-signer-before-migrating
format: 2
title: Trading contract's runs stop if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the cold wallet can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa939b017bfebe625f31e8dc09f153ee1529ddc61"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa939b017bfebe625f31e8dc09f153ee1529ddc61#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 732
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the cold wallet set a fresh signer before the current signer key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0xa939b017bfebe625f31e8dc09f153ee1529ddc61"
  has: 604435604084015216606082015282805260015afa
  says: the code lays out a digest, v, r and s and STATICCALLs precompile 1, ecrecover
  for: [what, evidence-1]
- id: run-tx
  tx: "0x8fdfe0788b7ecf2431c511c1b1712cb72431c2bcf350c3cc379426960edb5011"
  to: "0xa939b017bfebe625f31e8dc09f153ee1529ddc61"
  ok: true
  says: a real run (0xc0406226) by the executor succeeded
  for: [what, evidence-1]
- id: run-other
  call: "0xa939b017bfebe625f31e8dc09f153ee1529ddc61"
  data: "0xc04062260000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x7c214f04"
  says: run is refused to anyone but the executor
  for: [what]
- id: signer
  call: "0xa939b017bfebe625f31e8dc09f153ee1529ddc61"
  fn: signer()(address)
  is: "0x5673b92434d02d7d284212215b8985ff36e1d812"
  says: the signer is 0x5673...d812
  for: [evidence-2]
- id: signer-slot
  storage: "0xa939b017bfebe625f31e8dc09f153ee1529ddc61"
  slot: "0x3"
  is: "0x0000000000000000000000005673b92434d02d7d284212215b8985ff36e1d812"
  says: it is stored in slot 3
  for: [evidence-2]
- id: signer-code
  code: "0x5673b92434d02d7d284212215b8985ff36e1d812"
  is: empty
  says: the signer is a plain key
  for: [justification]
- id: set-other
  call: "0xa939b017bfebe625f31e8dc09f153ee1529ddc61"
  data: "0xb77e3918000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000cafe"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x220eb5ad"
  says: the setter 0xb77e3918 is refused to anyone but the cold wallet
  for: [evidence-2]
- id: set-cold
  call: "0xa939b017bfebe625f31e8dc09f153ee1529ddc61"
  data: "0xb77e3918000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000cafe"
  from: "0x8ba3765af93538054e38998c93c30a94b9c7572f"
  is: "0x"
  says: and accepted from the cold wallet 0x8ba3...572f
  for: [justification, action, evidence-2]
- id: sweep
  call: "0xa939b017bfebe625f31e8dc09f153ee1529ddc61"
  data: "0x01681a620000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x"
  says: anyone can sweep the ETH, which goes to the cold wallet written in the code
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The cited run recovered the stored signer (slot 3); only the cold wallet passes the 0xb77e3918 setter; the signer is a plain key and sweep goes to the cold wallet."
  claims: "346d287c7a0701c75a5b2324ce2a6b11cc2470bf9b9dce1454933e16797a986f"
related: []
---

## What happens

This unverified trading contract runs a trade only when its executor sends one signed by its signer key, recovered
with ECDSA. If the signer key's account takes real code, runs stop until the cold wallet sets another signer. Its
funds can always be swept to the cold wallet.

## Evidence

- [A real run](https://etherscan.io/tx/0x8fdfe0788b7ecf2431c511c1b1712cb72431c2bcf350c3cc379426960edb5011) by the
  executor succeeded; the code checks the run's signature with the ecrecover precompile.
- [The contract](https://etherscan.io/address/0xa939b017bfebe625f31e8dc09f153ee1529ddc61#readContract) names its signer, a plain key; only the cold wallet can
  replace it.

## Reviewer notes

### Mechanism

The code is unverified. run (0xc0406226) requires the executor (slot 2) as caller and an ECDSA signature: in the real
run cited the precompile returned the stored signer (slot 3). It is the only function that reaches the precompile
call. The setter 0xb77e3918, callable only by the cold wallet `0x8ba3765a` written in the code, rewrites slots 2 and 3
(seen in a debug_traceCall's state diff). sweep sends the ETH or a token balance to the cold wallet. Under EIP-8151 a
signer whose account has real code is not recovered, so runs stop.

### Checks

- Header facts at block 26,590,000; row 698 of the post-snapshot rows (#465, task #604), family `0xe4644231`.
- 130 runs since block 26,438,000; the executor key has nonce 2,434. The contract holds 0.52 ETH, the operator's own.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #604).
