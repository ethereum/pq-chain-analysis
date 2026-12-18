---
id: contract-2a17459e-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this router's claim or refund
status: candidate
severity: CRITICAL
justification: A blocked claim leaves the deposit to the owner, a blocked refund to the claimer later; the admin sets only fees.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2a17459ee21be2179a501a28dbbeb3db5402efb9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9507ef8aabaf7b763b0c7fd707a346a5c1ad072c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Check claim and refund secrets without ecrecover in a new router before EIP-8151 activates, and move swaps to it.
evidence_level: bytecode
checks:
- id: generator
  bytecode: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  has: "7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817989060405191848352601b"
  says: the code pushes the secp256k1 generator's x and sets v to 27, the setup of the multiply-by-G use of ecrecover
  for: [what, evidence-1]
- id: scalar-one
  call: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  fn: "scalarToAddress(bytes32)(address)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  says: scalarToAddress(1) returns the address of private key 1, so the router computes a key's address
  for: [what, evidence-1]
- id: claim-sel
  selector: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  fn: "claim((address,address,address,uint256,address,uint16,uint16,address,address,uint64,uint64,uint256),bytes32,(address,address,bytes,address,uint256,uint256,bytes))"
  says: the code dispatches the claim of the verified Kelex routers, with the same swap layout
  for: [what]
- id: refund-sel
  selector: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  fn: "refund((address,address,address,uint256,address,uint16,uint16,address,address,uint64,uint64,uint256),bytes32)"
  says: the code dispatches the owner's refund with a secret, as the verified Kelex routers
  for: [what, justification]
- id: real-claim
  tx: "0x95a09d5af680b450134aad30b18b364f001583db6eec0a282942d2068b1f26b8"
  to: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  ok: true
  says: its one real claim, of 2026-11-29, revealed its secret and succeeded
  for: [evidence-2]
- id: secret-is-key
  call: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  fn: "scalarToAddress(bytes32)(address)"
  args: ["0x0b8db3a275dedc350f7b07a0b88383326954c39e830cc849c61731ed833b6684"]
  is: "0x64704d4d5ea8bc5656610c67b7ac6bec98aa343f"
  says: the router's own scalarToAddress says that claim's secret is the key of 0x64704d4d, its claim commitment
  for: [what, evidence-2]
- id: key-empty
  code: "0x64704d4d5ea8bc5656610c67b7ac6bec98aa343f"
  is: "empty"
  says: that address holds no code, so whoever has the secret can still give it code
  for: [notes, evidence-2]
- id: real-deposit
  tx: "0x3431b75db095405f3b7bf3e34b9e22feae0ec0d6c08aac0dfa1b1827bb58753f"
  to: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  ok: true
  says: the swap's owner 0x6c0e7159 created it and locked its own funds
  for: [whose]
- id: replay-today
  replay: "0x95a09d5af680b450134aad30b18b364f001583db6eec0a282942d2068b1f26b8"
  run: today
  ok: true
  says: the real claim succeeds when replayed as it was
  for: [notes]
- id: replay-eip8151
  replay: "0x95a09d5af680b450134aad30b18b364f001583db6eec0a282942d2068b1f26b8"
  run: eip8151
  ok: true
  says: under EIP-8151 with no code at the secret's address the claim still succeeds
  for: [notes]
- id: replay-signer-code
  replay: "0x95a09d5af680b450134aad30b18b364f001583db6eec0a282942d2068b1f26b8"
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with code at the address of the revealed secret the claim reverts
  for: [notes]
- id: replay-signer-delegated
  replay: "0x95a09d5af680b450134aad30b18b364f001583db6eec0a282942d2068b1f26b8"
  run: eip8151_signer_delegated
  ok: true
  says: with a 7702 delegation there instead, the claim succeeds
  for: [notes]
- id: admin-fee
  selector: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  fn: "setProtocolFee(uint16,address)"
  says: the admin can set the protocol fee and its recipient
  for: [justification]
- id: admin-router
  selector: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  fn: "setApprovedDexRouter(address,bool)"
  says: the admin can approve the DEX routers a claim may pay through
  for: [justification]
- id: admin-transfer
  selector: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  fn: "transferAdmin(address)"
  says: the admin role can be handed to another address
  for: [notes]
- id: no-proxy
  storage: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable, justification]
- id: no-upgrade
  selector: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  call: "0x2a17459ee21be2179a501a28dbbeb3db5402efb9"
  fn: "owner()(address)"
  reverts: true
  says: the router answers no owner
  for: [justification, action]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: scalarToAddress computes key addresses (key 1 gives 0x7e5f4552), the claim and refund selectors dispatch, the real claim's secret resolved to its commitment, and the admin sets only fees and routers"
  claims: "8c1ea7502f9d6420b9fe7abf7e09da62188fc8650fe3e8c73acc843cdba4f0f4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kept claims rest on running checks (ecrecover use, the real claim, the key's empty address, no upgrade path); sentences only an unrecorded replay proves are now Questions, so a candidate."
  claims: "6628001b08ef1867420d9430293b6eb3932caa148944cfc739497986357543fd"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "760bb69274d2ac2353c0c5e724511e08722260cdfd52961dc56dcea82d1bf923"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what and evidence-2 settled: the real claim's secret maps via the router's own scalarToAddress to the commitment in the swap struct, its address holds no code, and no upgrade or owner path exists"
  claims: "89e14ebaea1246e4bcfb13c89f6ae299730e9d38c78263fc564bfc31f236a5f4"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by re-run checks: scalarToAddress computes a key's address (key 1 verifies), the real claim's secret maps to its commitment, codeless, with only swap, fee and admin selectors in code."
  claims: "b61f09e10aa987ce1108dd8ce8a548c471a9fce3fa6edc96c160b77223aec294"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks settle every claim: scalarToAddress maps the real claim's revealed secret to its codeless commitment (the trace's ecrecover agrees); no owner, upgrade or rescue path exists."
  claims: "6628001b08ef1867420d9430293b6eb3932caa148944cfc739497986357543fd"
related: []
---

## What happens

Swaps here pay the claimer, or refund the owner between two deadlines, when each reveals a secret key checked with ecrecover. Whoever sees a secret first can give its address code, and the reveal then fails. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [The unverified code](https://etherscan.io/address/0x2a17459ee21be2179a501a28dbbeb3db5402efb9#code) computes a key's
  address with `ecrecover(0, 27, gx, key·gx)` and dispatches the claim and the refund of the verified Kelex routers.
- [Its one real claim](https://etherscan.io/tx/0x95a09d5af680b450134aad30b18b364f001583db6eec0a282942d2068b1f26b8) revealed a
  key whose address holds no code.

## Reviewer notes

### Mechanism

The code is unverified. Its claim (`0x201710ef`) and refund (`0x7868bd97`) selectors are those of the verified Kelex
routers, so the swap and claim parameters have the same layout; `scalarToAddress` (`0x030e5c42`) is the same
recovery: `ecrecover(0, 27, gx, secret·gx mod n)`. A claim (READY stage) reveals the claim secret, the owner's refund
the refund secret; each is the private key of the commitment it must match. A blocked claim leaves the deposit to the owner's refund between the deadlines (after `timeout2` nothing
pays it out); a blocked refund leaves it to the claimer after `timeout2`. Its protocol fee is 25 basis points, paid to `0x9507ef8a`.

### Checks

- Block 26,588,000: not a proxy, no upgrade function, no owner(). `admin()` answers `0x9507ef8a`, also the fee
  recipient; its functions, by selector and in decompiled code, set the protocol fee (at most 25 basis points), approve
  DEX routers and hand the role over. None was seen to move escrowed funds or change the secret checks.
- Use: created at 26,521,897 (2026-11-29) by Kelex's deployer `0x5807a52e`. One swap: 50 USDC locked by `0x6c0e7159` on 2026-11-29 and claimed the same day by the deployer, the swap's claimer (49.875 USDC, the fee to `0x9507ef8a`).
- Calls simulated on the node (`eth_simulateV1` on the state of block 26,588,000: an ETH swap created and set ready,
  then each call at a later time): the claim passes before `timeout1` and from `timeout2` on and reverts between them; the owner's refund with its secret passes only between `timeout1` and `timeout2`; another caller's refund and a wrong secret revert.
- Found by a scan of every block from 24,700,000 to 26,589,000 for transactions whose input holds the generator's x
  (task #282): created after the study's code snapshot.

### Questions

- Rests on replays of tx 0x95a09d5af680b450134aad30b18b364f001583db6eec0a282942d2068b1f26b8, which the published record lacks: whoever sees a secret first can give its address code (EIP-8151 with EIP-7851), so that claim or refund fails for good; the real claim, replayed, succeeds today and under EIP-8151, reverts with code or `0xef0101` at the key's address, succeeds with `0xef0100`.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282); filed as its own entry on the owner's request (one per version).
- 2026-12-09: confirmed for #669 (parithosh:01a25b38-79e8, Zhipu (GLM)); which router Kelex sends users to and the
- 2026-12-18: rewritten for the amended EIP-8151.
  other-chain loss decide neither filing nor rating (the owner's rule of 2026-12-07).
- 2026-12-09: the admin question settled on the confirming read: the dispatcher's selectors at the block are the
  swap surface, the fee and admin set, constants and the ready-signature set; none touches escrowed funds or the
  secret checks.
- 2026-12-13: claims resting on unrecorded replays moved to Questions (#2320)
