---
id: contract-2358693f-rotate-signer-before-migrating
format: 2
title: G Tag merges stop if its signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and the admin can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  code: decompiled
  code_url: code/0x6dd15be5b2206f31bdd6004b1b85577898cc0caf5aa03600e7fea86e0f8db4be.sol
  proxy_of: '0x3e265130a2b970ababbe9f6a3ae585620befeaf6'
  copies: 2
  family: d7da40139a76d8418461c8114d120195
  upgradeable: 'yes'
  admin: '0x8fda7f45b1427f2d4444f4c6d44d2b5d1cb46b53'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1155
impact: liveness
action: Replace the merge signer with setSigner before moving the signer key's account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  fn: name()(string)
  is: G Tag
  says: the token's name on chain is G Tag
  for:
  - what
- id: sel-merge
  selector: '0x3e265130a2b970ababbe9f6a3ae585620befeaf6'
  fn: batchMerge(uint256[][],bytes[])
  says: the implementation dispatches batchMerge
  for:
  - what
- id: signer-guard
  bytecode: '0x3e265130a2b970ababbe9f6a3ae585620befeaf6'
  has: 610237546001600160a01b031661138257604051
  says: batchMerge reverts when the signer in slot 0x237 is unset
  for:
  - what
- id: cmp
  bytecode: '0x3e265130a2b970ababbe9f6a3ae585620befeaf6'
  has: 610237546040516000916001600160a01b0316906135e9906135cc90899089908990602001614b39
  says: the merge check loads the signer from slot 0x237 and hashes the merge data
  for:
  - evidence-1
  - justification
  - what
- id: cmp-eq
  bytecode: '0x3e265130a2b970ababbe9f6a3ae585620befeaf6'
  has: a01b0316149695505050505050
  says: the recovered address is compared for equality with the stored signer
  for:
  - notes
- id: recover
  bytecode: '0x3e265130a2b970ababbe9f6a3ae585620befeaf6'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to the ecrecover precompile at address 1 with all gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3e265130a2b970ababbe9f6a3ae585620befeaf6'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer-slot
  storage: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  slot: '0x237'
  is: '0x000000000000000000000000f059d82a9383ba5adb9132d99d54f49d88c28d40'
  says: the stored merge signer is 0xf059…8d40
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xf059d82a9383ba5adb9132d99d54f49d88c28d40'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: setter-admin
  call: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8fda7f45b1427f2d4444f4c6d44d2b5d1cb46b53'
  is: 0x
  says: the admin's setSigner call succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-other
  call: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3c33de0da3ad349963d8f5503ce7b15d2762656d'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: setSigner is refused to an account without the admin role
  for:
  - action
  - evidence-3
- id: admin-role
  call: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8fda7f45b1427f2d4444f4c6d44d2b5d1cb46b53'
  is: true
  says: 0x8fda…6b53 holds the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-count
  call: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has one member
  for:
  - evidence-3
- id: merge-tx
  tx: '0x8be37a8c9289653a4a77aebca9a109e779cf5a257f9a2bf21bee8c11aae7da51'
  to: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  ok: true
  says: a holder's batchMerge call succeeded
  for:
  - evidence-2
  - what
  - whose
- id: merge-logs
  logs: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 18164602
  to: 18164602
  count: 5
  has: 0000000000000000000000000000000000000000000000000000000000004e20
  says: the Transfer logs of that block include the mint of token 20000 that followed the burn of tokens 82 and
    83
  for:
  - evidence-2
  - what
  - whose
- id: not-paused
  call: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: minted
  storage: '0x2358693f4faec9d658bb97fc9cd8885f62105dc1'
  slot: '0x227'
  is: '0x0000000000000000000000000000000000000000000000000000000000003cef'
  says: the minted counter is 15,599, below the 20,000 cap batchMerge checks
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2358693f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: G Tag NFT proxy (unverified implementation): batchMerge needs the stored signer''s ECDSA signature;
    the sole admin (live EOA) can setSigner. Merge path open at the block. PQ-17 INFORMATIONAL candidate. Refuter
    agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show batchMerge compares ecrecover with the slot-0x237 signer, no 1271; the sole admin role holder, a live EOA, can setSigner. Candidate on bytecode; PQ-17 INFORMATIONAL fits. Trace refused by the gateway."
  claims: "11597751dfcc5e4ddc2390a6a97801a1cd05b344af8566c75c86e2c7b243ed6c"
related: []
---

## What happens

Holders merge G Tag tokens into a new one with a signature from one signer key kept in storage. If that key's account takes real code, merges stop until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x3e265130a2b970ababbe9f6a3ae585620befeaf6#code) recovers each merge signature with ecrecover and compares it with the stored signer.
- [A merge](https://etherscan.io/tx/0x8be37a8c9289653a4a77aebca9a109e779cf5a257f9a2bf21bee8c11aae7da51) burned two tags and minted a new one to their holder.
- setSigner replaces the key; the single admin, [0x8fda…6b53](https://etherscan.io/address/0x8fda7f45b1427f2d4444f4c6d44d2b5d1cb46b53), can call it and others cannot.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x3e26…eaf6. batchMerge(uint256[][],bytes[]) (selector 0x4659c8d1, entry 0x11b3) checks the caller against the Chainalysis sanctions oracle in slot 0x229, requires the merge start in slot 0x22d (1695074400) to have passed, requires the minted counter in slot 0x227 (15,599) to be below the first merged id in slot 0x22e (20,000), and requires the signer in slot 0x237 to be set (offset 0x1359). For each group it hashes the merge data, recovers the signature through the ecrecover precompile with all gas (offset 0x3f85) and compares the result with slot 0x237 (offset 0x35a3 to 0x35f4). A merge burns the group's tokens and mints a new id to the caller. setSigner (0x6c19e783) writes slot 0x237 and is gated by DEFAULT_ADMIN_ROLE, which has one member, the EOA 0x8fda…6b53, also owner(). The same admin can upgrade the UUPS proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is absent from the implementation's code, and the recovery result is compared directly with the stored signer.
- Ruled out: a closed path: at the block the contract is not paused, the merge start time has passed, the minted counter (15,599) is below 20,000, and the signer is set; the latest recoveries the study's table holds are at block 19,236,413 (February 2024), so merges appear unused since, but the path is open.
- Ruled out: an unset or already-migrated key: slot 0x237 holds 0xf059…8d40, which has no code and a nonce of 0 at the block (it only signs off chain).
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so the higher recovery price breaks nothing by itself.
- Ruled out: the three latest transactions to the address (selectors 0x34fcd5be, 0x87201b41, 0xe9ae5c53) made no recovery here; they are transfers through other contracts.
- Ruled out: the copy of this code (the row's family has two addresses) is not named in the dossier and is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
