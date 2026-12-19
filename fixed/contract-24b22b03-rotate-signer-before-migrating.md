---
id: contract-24b22b03-rotate-signer-before-migrating
format: 2
title: Bridge authority key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the authority key moves to real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  label: 'deployed by Blockchain Brawlers: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6#code
  proxy_of: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  copies: 2
  family: fcac02a7e5fc258dd467f6a91c7a9d07
  upgradeable: 'yes'
  admin: '0x8a6344d2b0a0d80763cde48281ff06d2845004ce'
value:
  usd: 38770
  basis: held
activity:
  txs_90d: 400
impact: liveness
action: Replace the authority key with updateAuthority before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: auth
  call: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  fn: waxAuthority()(address)
  is: '0xa85bb41096bbdb725994dfaa996e3451610a5250'
  says: the stored authority key is 0xa85b...5250, the address recovered in recent releases
  for:
  - evidence-1
  - justification
  - what
- id: auth-slot
  storage: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  slot: '0xcc'
  is: '0x000000000000000000000001a85bb41096bbdb725994dfaa996e3451610a5250'
  says: slot 0xcc holds the authority key and the active flag set to 1
  for:
  - what
- id: withdraw-sel
  bytecode: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  has: '0x353a25c0'
  says: the implementation has the signed release function
  for:
  - what
- id: rotate-sel
  selector: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  fn: updateAuthority(address)
  says: the implementation has updateAuthority, owner-only, which writes the authority key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth-sel
  selector: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  fn: waxAuthority()
  says: the implementation exposes the authority key
  for:
  - evidence-2
- id: owner
  call: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  fn: owner()(address)
  is: '0x0ce0e6844ba73dd9d34850cb4ae5b19e100395ce'
  says: the owner is a multisig contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-threshold
  call: '0x0ce0e6844ba73dd9d34850cb4ae5b19e100395ce'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner multisig needs 2 of its 3 owners
  for:
  - action
  - what
- id: safe-nonce
  call: '0x0ce0e6844ba73dd9d34850cb4ae5b19e100395ce'
  fn: nonce()(uint256)
  is: '24'
  says: the owner multisig has executed 24 transactions, so it is live
  for:
  - action
  - evidence-2
- id: tx-recent
  tx: '0x99a4e8d06a93564f1685cf41f12a72cf94868bf838000416fcbf20c7a5963696'
  to: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  ok: true
  says: a signed release succeeded at block 26,351,932
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-24b22b03, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A token bridge proxy (unverified implementation, decompiled): releases pay out only on an ECDSA
    signature equal to the stored authority key (slot 0xcc, an account with no code, used in a release at block
    26,351,932); updateAuthority, owner only, replaces it, and the owner is a live 2-of-3 Safe. An authority that
    takes real code stops releases: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, a candidate
    on bytecode evidence. Function names come from the decompiler''s selector matches. This address only, not its
    one copy. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tx 0x99a4e8d0's EIP-712 release signature recovers to 0xa85b...5250, which 0x353a25c0 compares with slot 0xcc; updateAuthority writes slot 0xcc behind owner (Safe 1.3.0, 2 of 3)"
  claims: "103fb9ff4a69776396a06dafaad357c6242682977f638967c12f9a1b4333d96a"
related: []
---

## What happens

This contract releases tokens when one stored authority key signs with ECDSA, and is in use: it did so in recent transactions. If that key's account moves to real code, signed releases stop; an EIP-7702 delegation keeps working. The owner, a 2-of-3 multisig, can set a new key.

## Evidence

- [A release](https://etherscan.io/tx/0x99a4e8d06a93564f1685cf41f12a72cf94868bf838000416fcbf20c7a5963696) signed by the authority key succeeded shortly before the review block.
- The [code](https://etherscan.io/address/0xfbccab8bf6c874db3b7591a292063f3987d86a13#code) is unverified; it has updateAuthority and waxAuthority, and the owner is a live multisig.

## Reviewer notes

### Mechanism

Function 0x353a25c0 (decompiled lines 255-300) checks the token is approved, recovers a 65-byte signature with the ecrecover precompile, requires the result to equal the address stored in slot 0xcc (read by waxAuthority()), marks the tx hash used, then transfers the token to the recipient. Function 0x94fbd02b (lines 397-470) does the same for ERC-721 releases. updateAuthority(address) (selector 0x3c716e08) is owner-only and writes slot 0xcc. owner() is a Safe 1.3.0, threshold 2 of 3, nonce 24. The authority key 0xa85b... has nonce 0 and no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for the authority: the decompiled release paths compare the ecrecover result with the stored key only (lines 269-275, 409-415).
- Ruled out: a dead owner: owner() is a Safe with threshold 2 and nonce 24 at the block.
- Ruled out: dormancy: a release succeeded at block 26,351,932 and the dossier's trace window shows 20 recoveries up to block 26,438,485.
- Ruled out: a direct path: adminTransfer (owner-only) can move tokens out without a signature, so funds are not locked if releases stop.
- Ruled out: the other copy of this code (family of 2 addresses) is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
