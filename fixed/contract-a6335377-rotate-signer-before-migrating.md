---
id: contract-a6335377-rotate-signer-before-migrating
format: 2
title: Subscription claim signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed claims stop if the signer takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa633537739864be595e37af7c0a681dcb90b8304'
  code: bytecode
  code_url: https://etherscan.io/address/0xa633537739864be595e37af7c0a681dcb90b8304#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7784f0b98d049bb73435044c5879cc78365f168'
value:
  usd: 1076
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setSignerAddress with a new key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa633537739864be595e37af7c0a681dcb90b8304'
  has: 60019360a0808401949293601f19830193908390039091019190865af1158015
  says: the runtime code calls precompile address 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  bytecode: '0xa633537739864be595e37af7c0a681dcb90b8304'
  has: 5369676e6174757265204d69736d617463686564
  says: the code carries the revert text "Signature Mismatched"
  for:
  - evidence-1
  - what
- id: claimsel
  bytecode: '0xa633537739864be595e37af7c0a681dcb90b8304'
  has: 46daae9b
  says: the function with selector 0x46daae9b is in the runtime code
  for:
  - evidence-2
  - what
- id: signerslot
  storage: '0xa633537739864be595e37af7c0a681dcb90b8304'
  slot: 6
  is: '0x3e3673232d6099ea92cbe285d71cd86402bff1db'
  says: storage slot 6 holds the signer address that the signature is compared with
  for:
  - evidence-1
  - what
- id: signertx
  tx: '0x246697d1b2002dcf08edd9b54f9235795b6de4337a02d387a6e1af08534dbe9d'
  to: '0xa633537739864be595e37af7c0a681dcb90b8304'
  ok: true
  says: a real call to selector 0x46daae9b with a 65-byte signature succeeded
  for:
  - evidence-2
  - what
- id: signereoa
  code: '0x3e3673232d6099ea92cbe285d71cd86402bff1db'
  is: empty
  says: the signer is an account with no code today
  for:
  - what
- id: setter
  selector: '0xa633537739864be595e37af7c0a681dcb90b8304'
  fn: setSignerAddress(address)
  says: setSignerAddress(address) is in the runtime code
  for:
  - action
  - justification
  - what
- id: owner-only
  call: '0xa633537739864be595e37af7c0a681dcb90b8304'
  fn: setSignerAddress(address)
  args:
  - '0x3e3673232d6099ea92cbe285d71cd86402bff1db'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: an unrelated address cannot call setSignerAddress
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xb7784f0b98d049bb73435044c5879cc78365f168'
  min: 2719
  says: the owner account is an ordinary account that has sent 2,719 transactions
  for:
  - action
  - justification
- id: owner-slot
  storage: '0xa633537739864be595e37af7c0a681dcb90b8304'
  slot: 0
  is: '0xb7784f0b98d049bb73435044c5879cc78365f168'
  says: storage slot 0 (the only owner check of setSignerAddress) holds the owner address
  for:
  - action
  - what
- id: owner-eoa
  code: '0xb7784f0b98d049bb73435044c5879cc78365f168'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: owner-whitelisted
  call: '0xa633537739864be595e37af7c0a681dcb90b8304'
  fn: hasRole(address,string)(bool)
  args:
  - '0xb7784f0b98d049bb73435044c5879cc78365f168'
  - whitelist
  is: true
  says: the owner already holds the whitelist role that the bulk-subscription function requires
  for:
  - notes
- id: bulk-sub-selector
  bytecode: '0xa633537739864be595e37af7c0a681dcb90b8304'
  has: 2d3ba82a
  says: the role-gated function 0x2d3ba82a that copies subscription expiries from a contract the caller names is
    in the code
  for:
  - notes
- id: idle-balance-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa633537739864be595e37af7c0a681dcb90b8304'
  is: 596000000000000000
  says: the contract holds 0.596 ETH at the block
  for:
  - what
- id: idle-balance-2023
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa633537739864be595e37af7c0a681dcb90b8304'
  at: 17676484
  is: 596000000000000000
  says: 'it held the same 0.596 ETH right after the last recorded signed call (block 17,676,483): no payment in
    or out since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a6335377, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: owner holds the whitelist role and 0x2d3ba82a sets users'' subscription expiry directly,
    so same act by direct call: PQ-19, not PQ-17; dormancy not stated: balance 0.596 ETH identical at block 17,676,484
    and 26,438,999, last signed call 2023; add the sentence with checks idle-balance-now/idle-balance-2023; no check
    ties the nonce''d account to the owner: add owner-slot and owner-eoa (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Subscription claim signer must be replaced before its account takes real code. A subscription claim
    needs a signature that recovers (ECDSA) to the one stored signer key. If the signer takes real code, signed
    claims stop until the owner sets a new key; a 7702 delegation keeps working. Its ETH is unchanged since block
    17.68M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose None. Refuter: disagree.
    Re-rated back to PQ-17 after a card reviewer read it: the signer has no direct path (the owner''s bulk function
    is another party''s different act).'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show ecrecover compared with slot-6 signer (Signature Mismatched), rotatable only by the live EOA owner via setSignerAddress; a past call succeeded."
  claims: "3c657ee41b0b60fc1e8e4a925629ca141660927618ce013e8f9841c0834d6551"
related: []
---

## What happens

A subscription claim needs a signature that recovers (ECDSA) to the one stored signer key. If the signer takes real code, signed claims stop until the owner sets a new key; a 7702 delegation keeps working. Its ETH is unchanged since block 17.68M.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0xa633537739864be595e37af7c0a681dcb90b8304#code) calls ecrecover and reverts with "Signature Mismatched" if the signer differs.
- [A 2019 call](https://etherscan.io/tx/0x246697d1b2002dcf08edd9b54f9235795b6de4337a02d387a6e1af08534dbe9d) to the signed function succeeded.

## Reviewer notes

### Mechanism

Unverified code; read from the deployed bytecode and a decompiler (a lead). The function with selector 0x46daae9b takes an id, a period and a 65-byte signature, hashes them with the caller and this contract, recovers the signer with a CALL to precompile 1 (all gas forwarded) and requires it to equal the address in storage slot 6 (revert 'Signature Mismatched'); then it adds the period to the caller's subscription. Slot 6 is written only by setSignerAddress(address) (selector 0x046dc166), which requires msg.sender to be the owner in slot 0. The stored signer is an account with no code that has never sent a transaction. Use: no calls in the 90 days before the block; the latest recoveries in a public table end at block 17,676,483 (leads, not checked). The owner also holds a whitelist role and a role-gated bulk function that copies expiries from a contract the caller names, which is a different act from the signer's per-user claim, so a migrated signer's service stops for its users (PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code has no STATICCALL or DELEGATECALL and its only calls are the precompile, ETH transfers and the listed shop/game contracts; the signer is never asked.
- Ruled out: a direct shortcut (PQ-19): no function lets the owner or the signer grant the same time without a signature; subscribe(address) is a paid act of another kind.
- Ruled out: a fixed gas amount (PQ-14): the ecrecover CALL forwards all gas.
- Ruled out: the contract holds 0.596 ETH, which only the withdrawer (the owner's address) can take out with withdraw; the signature path does not touch it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
