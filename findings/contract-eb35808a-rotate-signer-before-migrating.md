---
id: contract-eb35808a-rotate-signer-before-migrating
format: 2
title: Swap router's private swaps stop if its verifier key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier key's account moves to real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd'
  code: bytecode
  code_url: https://etherscan.io/address/0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd#code
  copies: 1
  admin: '0x9ce8fd5e2784505157afcc5262cb8efc0279da07'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set a new verifier with setVerifier before the current verifier's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd'
  has: 6007549091506001600160a01b03808316911614610bee5760405162461bcd60e51b815260040161051390613f76565b
  says: the recovered address is compared with the verifier in slot 7, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: unauth
  bytecode: '0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd'
  has: 556e617574686f72697a6564207472616e73616374696f6e
  says: the revert reason is "Unauthorized transaction"
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd'
  has: 5b5f546001600160a01b03163314610ef75760405162461bcd60e51b815260040161051390613c3d565b6001600160a01b038116610f4d5760405162461bcd60e51b815260206004820152601b60248201527f5a65726f206163636f756e74206973206e6f7420616c6c6f77656400000000006044820152606401610513565b600780546001600160a01b0319166001600160a01b0392909216919091179055
  says: setVerifier requires the caller to be the owner in slot 0, rejects the zero address and writes the new verifier
    to slot 7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-setter
  selector: '0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd'
  fn: setVerifier(address)
  says: the code dispatches setVerifier
  for:
  - action
  - evidence-2
- id: verifier
  storage: '0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd'
  slot: 7
  is: '0x000000000000000000000000dc0fc93e2fc60a7f7b85e5d5c6b8f5d2369adee6'
  says: the stored verifier is 0xdc0f...dee6
  for:
  - what
- id: verifier-eoa
  code: '0xdc0fc93e2fc60a7f7b85e5d5c6b8f5d2369adee6'
  is: empty
  says: the verifier's account has no code at the block
  for:
  - what
- id: owner
  call: '0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd'
  fn: owner()(address)
  is: '0x9cE8fd5e2784505157AFCc5262cB8efC0279da07'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x9ce8fd5e2784505157afcc5262cb8efc0279da07'
  is: 14
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: paused
  call: '0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd'
  fn: paused()(bool)
  is: false
  says: the router is not paused
  for:
  - what
- id: no1271
  selector: '0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb35808a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the swap router''s three private
    swaps need an ECDSA signature from the verifier in slot 7 (no ERC-1271 path); the live owner replaces it with
    setVerifier; unsigned swaps remain. Holds about $1. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing bytecode, storage or call check: the signed path compares the ECDSA-recovered address with one stored key and has no ERC-1271 path, and a live owner can replace that key. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "da604db0c7bee0092e552636e86d4c881f006111a03247f602e4d1cda4272f67"
related: []
---

## What happens

This unverified swap router runs its private swaps only when a stored verifier key signs them with ECDSA. If that key's account moves to real code, private swaps are refused until the owner sets a new verifier; an EIP-7702 delegation keeps working. At the block the router is not paused.

## Evidence

- The [bytecode](https://etherscan.io/address/0xeb35808ae34bf7d2e2ba8ffb5b87aae6ce3de0bd#code) recovers the signer with ECDSA and reverts with "Unauthorized transaction" unless it is the stored verifier.
- setVerifier, callable only by the [owner](https://etherscan.io/address/0x9ce8fd5e2784505157afcc5262cb8efc0279da07), replaces the verifier key.

## Reviewer notes

### Mechanism

Bytecode reading (unverified). Three private swap functions (selectors 0x5d013051, 0x4c42f616, 0xf8364cdf) jump to an internal routine at 0x1868 that calls the ecrecover precompile (address 1) forwarding all gas, then compare the result with storage slot 7 (sload at 0xbbf, 0x1016, 0x1ec5) and revert with "Unauthorized transaction" on mismatch; a per-caller nonce map rejects reuse. The fourth caller of 0x1868 is the view recoverSigner. setVerifier (0x5437988d) checks caller == slot 0 (owner), rejects the zero address and writes slot 7. Slot 7 holds 0xdc0fc93e2fc60a7f7b85e5d5c6b8f5d2369adee6, an account with no code and nonce 0, the one address recovered in 1,144 recoveries up to block 24,536,617 in the study's public recovery table. The owner 0x9ce8...da07 has no code and nonce 14. The public swap functions (0x3cf55aad, 0xc9ee6502, 0x77c82916) do not jump to 0x1868, so they take no signature (getPublicTax 25, getPrivateTax 100 at the block).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the selector 0x1626ba7e is absent and the only comparison is with slot 7.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS, so nothing fails with nobody migrating.
- Ruled out: an unused implementation: the address is not a proxy target in the dossier, its owner and verifier are set in its own storage.
- Ruled out: a successful private swap to cite: the dossier's example transaction 0x0ed30da9d02efe4edff6b70b479f110ec59ef381b5ee11c4bd83cba6eb11538f reverted, so none is cited; the only call in the 90 days was a contract creation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
