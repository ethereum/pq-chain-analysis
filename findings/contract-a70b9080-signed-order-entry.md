---
id: contract-a70b9080-signed-order-entry
format: 2
title: This CoW vault's signed orders stop if its fixed owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner key takes real code; it is fixed in the clone, and the vault cannot pre-sign orders.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa70b90806683585ea4dd899ab18dec945e1dd069"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14#code
  proxy_of: "0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14"
  copies: 1
  family: "0x11de6fd01784c270786b2765c95f3c942097e8a8e1864d9b78118dda4d2e90ea"
  upgradeable:
  admin: "0x5a4888e0c1a91a55d83de24cabe2d4c96d1bfc19"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before the owner key takes real code, move to a vault deployed with another owner key.
evidence_level: bytecode
checks:
- id: clone
  bytecode: "0xa70b90806683585ea4dd899ab18dec945e1dd069"
  has: "363d3d373d3d3d363d73a1ea3372e181aa2d039a63c6b3a6bbd857538d145af43d82803e903d91602b57fd5bf35a4888e0c1a91a55d83de24cabe2d4c96d1bfc19"
  says: the runtime is an EIP-1167 clone of 0xa1ea3372 with the owner appended
  for: [proxy_of, what, evidence-1, action]
- id: cmp
  bytecode: "0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14"
  has: "8086169116145f"
  says: isValidSignature compares the recovered address (EQ) with the appended owner
  for: [what, evidence-1]
- id: owner
  call: "0xa70b90806683585ea4dd899ab18dec945e1dd069"
  data: "0x8da5cb5b"
  is: "0x0000000000000000000000005a4888e0c1a91a55d83de24cabe2d4c96d1bfc19"
  says: owner() is the appended 0x5a48...fc19
  for: [what, evidence-2]
- id: owner-code
  code: "0x5a4888e0c1a91a55d83de24cabe2d4c96d1bfc19"
  is: empty
  says: the owner has no code
  for: [evidence-2]
- id: settlement
  call: "0xa70b90806683585ea4dd899ab18dec945e1dd069"
  data: "0x51160630"
  is: "0x0000000000000000000000009008d19f58aabd9ed0d60971565aa8510560ab41"
  says: settlement() is CoW Protocol's settlement contract
  for: [what, evidence-3]
- id: no-presign
  bytecode: "0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14"
  has: "63ec6cb13f"
  absent: true
  says: the implementation never calls setPreSignature
  for: [justification, evidence-3]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-21
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone shape names 0xa1ea3372 with owner 0x5a48 appended; isValidSignature compares with it; setPreSignature absent in the implementation"
  claims: "a5327183fb1048297318f265dbfe66157a507799c78c971f8a3a98539c718299"
related: []
---

## What happens

This margin vault places CoW Protocol orders through its isValidSignature, which accepts only signatures recovered with ecrecover to the owner fixed in its clone. If that key's account takes real code, its orders stop; no function pre-signs instead, and only a new vault changes the key.

## Evidence

- [The clone](https://etherscan.io/address/0xa70b90806683585ea4dd899ab18dec945e1dd069#code) runs [0xa1ea3372](https://etherscan.io/address/0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14#code) with the owner appended; isValidSignature compares the recovered address with it.
- The owner is [0x5a48...fc19](https://etherscan.io/address/0x5a4888e0c1a91a55d83de24cabe2d4c96d1bfc19), an account without code.
- settlement() is CoW Protocol's [settlement](https://etherscan.io/address/0x9008d19f58aabd9ed0d60971565aa8510560ab41); the vault never calls setPreSignature.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0xa1ea3372 whose runtime appends the owner 0x5a4888e0. isValidSignature recovers a 65-byte signature (ecrecover at pc 0x2549) and returns the magic value only when it equals the appended owner (pc 0x11be). The owner-only 0xe4f205d2 (CALLER == owner) calls the settlement's invalidateOrder (0x15337bc0), which cancels orders and places none; no function calls setPreSignature. Under EIP-8151 an owner with real code recovers nothing, so its CoW orders fail.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Live: isValidSignature has no guard, and the implementation has no pause (no paused() or pause()).
- Second reading at block 26,590,000: runtimes read from the node and matched; owner() and settlement() read.
- Corrected: proxy_of was empty (the clone shape names 0xa1ea3372); the pattern was PQ-21, but the key is a fixed owner, not the entrant.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the clone shape, the EIP-712 domain and the ERC-1271 branch at the block; the compare target is the intent signer named in the call, and code accounts survive through the ERC-1271 branch. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): compare target (the clone's appended owner) read; no pre-sign twin; moved to PQ-17; confirmed.
- 2026-12-11: rebased on #1563's reading; this reading keeps the clone owner as the only signer isValidSignature accepts over the intent-signer and ERC-1271 reading.
