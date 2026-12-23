---
id: contract-2ae6d53f-wallets-fixed-signers
format: 2
title: Two-owner multisig wallet locks if an owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves to real code; the two owners are fixed and both must sign.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ae6d53f3b6a24f11b3a6080772b25e91a8900ae'
  code: bytecode
  code_url: https://etherscan.io/address/0x2ae6d53f3b6a24f11b3a6080772b25e91a8900ae#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the wallet's funds to a new wallet before either owner moves its account to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x2ae6d53f3b6a24f11b3a6080772b25e91a8900ae'
  has: 631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd14610329575b
  says: the dispatcher has exactly six functions, the only state-changing one being the signed spend
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x2ae6d53f3b6a24f11b3a6080772b25e91a8900ae'
  has: 6000865af1
  says: the signature recovery call forwards all remaining gas
  for:
  - action
  - what
- id: owners
  call: '0x2ae6d53f3b6a24f11b3a6080772b25e91a8900ae'
  fn: getOwners()(address[])
  is:
  - '0x02C63D0b7EF23407128Ea7E7ACd93377F0FD72B2'
  - '0xA8A0802224769a61D950Ee70419FAd07CbA27ecd'
  says: the wallet has two owners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: required
  call: '0x2ae6d53f3b6a24f11b3a6080772b25e91a8900ae'
  fn: getRequired()(uint256)
  is: 2
  says: both owners must sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-add
  selector: '0x2ae6d53f3b6a24f11b3a6080772b25e91a8900ae'
  fn: addOwner(address)
  absent: true
  says: no function adds an owner
  for:
  - evidence-1
- id: no-replace
  selector: '0x2ae6d53f3b6a24f11b3a6080772b25e91a8900ae'
  fn: replaceOwner(address,address)
  absent: true
  says: no function replaces an owner
  for:
  - evidence-1
- id: o1
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: empty
  says: the first owner has no code
  for:
  - notes
- id: o2
  code: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: empty
  says: the second owner has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-2ae6d53f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Older Ownbit-style 2-of-2 multisig (unverified): every spend needs both stored owners'' ECDSA
    signatures, recovered with all remaining gas, and no function adds or replaces an owner. Re-rated from HIGH
    to INFORMATIONAL (PQ-17): nothing breaks unless an owner moves its account to real code, which then locks the
    wallet. It holds 0 ETH, nothing called it in 90 days, and its owners 0x02c63d0b and 0xa8a08022 (both plain,
    never sent a transaction) are also the owners of the rows 0x47d90914 and 0x79e1e61b. The refuter agreed. Stays
    a candidate: unverified code.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node shows two fixed EOA owners, getRequired 2 and only six dispatched selectors with no owner change; PQ-17 covers a wallet's signer set fixed at deployment."
  claims: "650c65bc420d22871d9807bedaaca98b0038cc5c5dd200af9eb18a5f34ec1dab"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the spend (no caller check) and first calls each migrated owner's wallet, which vouches; the 2,300-gas transfer (PUSH2 0x08fc at 0x3df) pays DUP6, the same calldata destination the signature check hashes (DUP7 into the check called at 0x3b0), and the runtime has no CALLER check, so the owners can pay a plain account."
related: []
---

## What happens

This multisig wallet sends ETH or tokens only when both of its two fixed owners sign with ECDSA. If an owner's account takes real code, its signature stops counting and nothing can replace that owner; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x2ae6d53f3b6a24f11b3a6080772b25e91a8900ae#code): one signed spend function and read-only getters; no function adds, removes or replaces an owner.
- [getOwners and getRequired](https://etherscan.io/address/0x2ae6d53f3b6a24f11b3a6080772b25e91a8900ae#code) return two owner addresses and a requirement of 2.

## Reviewer notes

### Mechanism

Unverified code (2,996 bytes), not a proxy. The dispatcher has six selectors: 0x98ad68a7 (a spend taking destination, token, value and three signature arrays) and view or pure getters (getOwners 0xa0e67e2b, getRequired 0x1398a5f6, nonce, message to sign, max owner count). The spend checks the signature arrays' lengths against the stored requirement, recovers each signature through the precompile with all remaining gas (GAS CALL), matches the recovered addresses with the stored owners, then increments the nonce in slot 3 and sends ETH (a 2,300-gas transfer) or calls the token. The only storage writes in the runtime code are the two nonce increments, so owners and requirement are set only at deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code has no isValidSignature call; only the recovery precompile is called with signature data.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (GAS CALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: owner keys already with code: both owners have no code and nonce 0 at the block (never sent a transaction, presumed live).
- Ruled out: the address holds 0 ETH and one priced token worth bash at the block; nobody called it in the scaffold's 90-day window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
