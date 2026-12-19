---
id: contract-d7448ccb-rotate-signer-before-migrating
format: 2
title: ZuckBots mint verifier key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier key's account takes real code; the owner can set a new verifier.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  code: decompiled
  code_url: code/0xc8d6378ff8fa3e7b4cd37aaa71de93cfa14aba24a20b37e08bc7bb826747d6f3.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x9a7a0670a66a6efe1a15b97f3dc0f8f47d7b11c3'
value:
  usd: 632
  whose: operator
  basis: held
activity:
  txs_90d: 166
impact: liveness
action: Set a new verifier with changeVerifier before the verifier key's account moves to real code.
evidence_level: bytecode
checks:
- id: ver
  storage: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  slot: '0x11'
  is: '0x0000000000000000000000008f64bb42cef0e3074b64a4485c4c27bb16206957'
  says: the stored verifier is 0x8f64bb42
  for:
  - evidence-1
  - justification
  - what
- id: rec
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  data: '0x3b51be4b661cfb8a8da25c0c346c8d098e16129d966df4ddc63f9833d36762b85897158b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041a9bc1257f50b1bdd476df742b3c22f200c6639d48b8cc1b4893cdc3bef4d8bca47d2a9bbfa4aea5c195abff155a2bdb7d7eba52712dd3272e83b15a4fb8704741b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000008f64bb42cef0e3074b64a4485c4c27bb16206957'
  says: the contract's recovery of a real mint signature returns the verifier
  for:
  - evidence-1
  - justification
  - what
- id: sig-ok
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  data: '0x6d20c792661cfb8a8da25c0c346c8d098e16129d966df4ddc63f9833d36762b85897158b0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041a9bc1257f50b1bdd476df742b3c22f200c6639d48b8cc1b4893cdc3bef4d8bca47d2a9bbfa4aea5c195abff155a2bdb7d7eba52712dd3272e83b15a4fb8704741b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8379ae5b257c4f20a502881f70a08c40ed1305a0'
  reverts_with: 'ZuckBots: The amount paid is not enough.'
  says: the real whitelist mint, sent again without value, passes the signer and supply checks and stops at the
    price
  for:
  - evidence-1
  - justification
  - what
- id: sig-no
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  data: '0x6d20c792661cfb8a8da25c0c346c8d098e16129d966df4ddc63f9833d36762b85897158b0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041a9bc1257f50b1bdd476df742b3c22f200c6639d48b8cc1b4893cdc3bef4d8bca47d2a9bbfa4aea5c195abff155a2bdb7d7eba52712dd3272e83b15a4fb8704741b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ZuckBots: You are not the one signed to mint.'
  says: the signature is bound to the buyer it was issued for
  for:
  - evidence-1
  - what
- id: ogs
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  data: '0x57f91f8a'
  is: '0x0000000000000000000000000000000000000000000000000000000000003640'
  says: OGs is 13,888
  for:
  - what
- id: idx1
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  fn: _AllIndexes(uint256)(uint256)
  args:
  - '1'
  is: '12245'
  says: the OG counter the signed mints check is at 12,245
  for:
  - what
- id: ver-code
  code: '0x8f64bb42cef0e3074b64a4485c4c27bb16206957'
  is: empty
  says: the verifier's account has no code
  for:
  - what
- id: owner
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  fn: owner()(address)
  is: '0x9a7a0670a66a6efe1a15b97f3dc0f8f47d7b11c3'
  says: the owner is 0x9a7a0670
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  nonce: '0x9a7a0670a66a6efe1a15b97f3dc0f8f47d7b11c3'
  is: 543
  says: the owner is an account that has sent 543 transactions
  for:
  - action
- id: cv-ok
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  data: '0xcf04fb94000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x9a7a0670a66a6efe1a15b97f3dc0f8f47d7b11c3'
  is: 0x
  says: the owner can call changeVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cv-no
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  data: '0xcf04fb94000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - action
  - evidence-2
  - justification
- id: first-tx
  tx: '0x05969289cac1d36e14864b017694ddf9dc1268f5ca25fcf7c79eabe6e519f5c9'
  to: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  ok: true
  says: a real whitelist mint paid 0.05 ETH with a verifier signature
  for:
  - evidence-1
- id: last-tx
  tx: '0x85fb68d2840249b76f5205c72f50b976d12d6c5783693d52ed8a7bcb3cc3bfe1'
  to: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  ok: true
  says: the last signed mint found, at block 15,867,437 (2022-10-31)
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: passes
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  fn: signaturePasses(address)(uint256)
  args:
  - '0x8379ae5b257c4f20a502881f70a08c40ed1305a0'
  is: '2'
  says: the buyer of the replayed mint has used 2 passes
  for:
  - evidence-1
- id: used-up
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  data: '0x6d20c792661cfb8a8da25c0c346c8d098e16129d966df4ddc63f9833d36762b85897158b0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041a9bc1257f50b1bdd476df742b3c22f200c6639d48b8cc1b4893cdc3bef4d8bca47d2a9bbfa4aea5c195abff155a2bdb7d7eba52712dd3272e83b15a4fb8704741b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8379ae5b257c4f20a502881f70a08c40ed1305a0'
  reverts_with: 'ZuckBots: You are asking for too much.'
  says: the same signed mint with nothing to pay passes the verifier and price checks and is refused because its
    allowance is used up
  for:
  - evidence-1
- id: wd-ok
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  data: '0x853828b6'
  from: '0x9a7a0670a66a6efe1a15b97f3dc0f8f47d7b11c3'
  is: 0x
  says: the owner can withdraw the contract's ETH
  for:
  - whose
- id: wd-no
  call: '0xd7448ccba6e1c01a5fbe4748e062c500fcfdf4f2'
  data: '0x853828b6'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can withdraw
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7448ccb, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: ''stops only at the price'' is false: that signature''s allowance is used up (signaturePasses
    = 2 > signed allowance 1) and the call is refused right after the price check (''You are asking for too much.'').
    Write: ''A real signed mint still passes the verifier check at the block; it is refused afterwards, at the price
    and its used-up allowance.'' and add checks passes and used-up; call it a signed mint, not a whitelist mint
    (a name not from the chain; the one-per-address mint is 0x7e74ef91 (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZuckBots NFT: two paid OG mints need the stored verifier''s signature (no ERC-1271), buyers''
    act, so not the automation ruling; sale open (12,245 of 13,888); last signed mint found 2022-10-31; the live
    owner can changeVerifier; 0.35 ETH mint proceeds withdrawable only by the owner (operator). LOW -> INFORMATIONAL
    PQ-17, liveness, candidate. Refuter''s evidence-1 and whose fixes applied by the reader with its checks; resubmitted
    ACCEPTED.'
related: []
---

## What happens

This NFT sells mints to buyers holding a signature from a stored verifier key; the sale is open below its cap, but the last signed mint found is from October 2022. If the verifier's account takes real code, signed mints stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- A real [signed mint](https://etherscan.io/tx/0x05969289cac1d36e14864b017694ddf9dc1268f5ca25fcf7c79eabe6e519f5c9) still passes the verifier check at the block; it is refused afterwards, at the price and its used-up allowance.
- The owner 0x9a7a0670 can call changeVerifier; others are refused. The [last signed mint found](https://etherscan.io/tx/0x85fb68d2840249b76f5205c72f50b976d12d6c5783693d52ed8a7bcb3cc3bfe1) is from 2022-10-31.

## Reviewer notes

### Mechanism

Unverified; read from a decompiler and calls. Two paid mints, 0x6d20c792 (whitelist, with amount) and 0x7e74ef91 (one per wallet), require the OG counter (_AllIndexes(1)) below OGs, compare a hash built from msg.sender with the hash argument, recover the signer with ecrecover and require it to equal the verifier stored in slot 0x11, then check the price. The public helper 0x3b51be4b returns the recovered address. changeVerifier (0xcf04fb94, onlyOwner) rewrites slot 0x11. Replaying the calldata of a real whitelist mint at the block from its sender, without value, reverts only at the price check, so the stored verifier still accepts that signature. No ERC-1271 call is made to the verifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path-closed: the OG counter is 12,245 against OGs 13,888, and a 2022 signature still passes the verifier check at the block; no sale flag closes these mints.
- Ruled out: signed-shortcut-lost: the signature gates a buyer's mint, not an act the verifier does itself; the owner's crusher mint is the owner's act, not the buyer's.
- Ruled out: signer-upgrade-only: the verifier is stored and the live owner can replace it with changeVerifier.
- Ruled out: an ERC-1271 route for a verifier with code: the recovered address is compared with the stored value; no isValidSignature call is made.
- Ruled out: breaks-by-itself: the dossier lists no replays and no recoveries since 2022; the recovery is not a fixed-gas call in the decompiled code.
- Ruled out: funds-locked: the 0.35 ETH it holds leaves by the owner's withdrawal, which needs no verifier signature.
- Ruled out: copies: the dossier names no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
