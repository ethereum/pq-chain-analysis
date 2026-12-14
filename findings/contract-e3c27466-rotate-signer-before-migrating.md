---
id: contract-e3c27466-rotate-signer-before-migrating
format: 2
title: Vault validators must replace their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if validator accounts take real code; the validators can sign in new keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3c27466943903b390d06cddb265263091b2d752'
  code: bytecode
  code_url: https://etherscan.io/address/0xe3c27466943903b390d06cddb265263091b2d752#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: funds-locked
action: Have the validators sign setValidators with new keys before any validator's account takes real code.
evidence_level: bytecode
checks:
- id: validators
  call: '0xe3c27466943903b390d06cddb265263091b2d752'
  fn: getValidators()(address[])
  is:
  - '0x82c4e688d52f4a6a1a2fede737d29cb5ff25495d'
  - '0x7864a654505f2e2d7e5c2fe33014df2c25c2fee4'
  says: the stored validator list holds two addresses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xe3c27466943903b390d06cddb265263091b2d752'
  fn: threshold()(uint256)
  is: '1'
  says: one validator signature is enough
  for:
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xe3c27466943903b390d06cddb265263091b2d752'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - notes
- id: v1code
  code: '0x82c4e688d52f4a6a1a2fede737d29cb5ff25495d'
  is: empty
  says: the first validator has no code
  for:
  - evidence-2
- id: v2code
  code: '0x7864a654505f2e2d7e5c2fe33014df2c25c2fee4'
  is: empty
  says: the second validator has no code
  for:
  - evidence-2
- id: v1nonce
  nonce: '0x82c4e688d52f4a6a1a2fede737d29cb5ff25495d'
  min: 1
  says: the first validator has sent transactions
  for:
  - evidence-2
- id: v2nonce
  nonce: '0x7864a654505f2e2d7e5c2fe33014df2c25c2fee4'
  min: 1
  says: the second validator has sent transactions
  for:
  - evidence-2
- id: sel-release
  selector: '0xe3c27466943903b390d06cddb265263091b2d752'
  fn: release(address,address,uint256,uint256,bytes[])
  says: the code has the signed release function
  for:
  - what
- id: sel-setval
  selector: '0xe3c27466943903b390d06cddb265263091b2d752'
  fn: setValidators(address[],uint256,uint256,bytes[])
  says: the code has the signed validator rotation
  for:
  - action
  - justification
  - what
- id: tag-setval
  bytecode: '0xe3c27466943903b390d06cddb265263091b2d752'
  has: 5345545f56414c494441544f5253
  says: the rotation signs a SET_VALIDATORS tag
  for:
  - action
  - justification
- id: setval-sig
  call: '0xe3c27466943903b390d06cddb265263091b2d752'
  data: '0xb73ad9c500000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004151ed14554c73c439b937a3442df9ed9e80b15fff50d18dea4aff0617f30818760ad7166b5dc5738b432d82068aa1cc9f79e79378ad970933565055128b706b681c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'CreditChainVault: insufficient distinct valid signatures'
  says: a rotation signed by a key outside the validator list is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: release-sig
  call: '0xe3c27466943903b390d06cddb265263091b2d752'
  data: '0x9a46411c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004151ed14554c73c439b937a3442df9ed9e80b15fff50d18dea4aff0617f30818760ad7166b5dc5738b432d82068aa1cc9f79e79378ad970933565055128b706b681c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'CreditChainVault: insufficient distinct valid signatures'
  says: a release signed by a key outside the validator list is refused
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xe3c27466943903b390d06cddb265263091b2d752'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call to ask a validator with code
  for:
  - what
- id: no1271-legacy
  selector: '0xe3c27466943903b390d06cddb265263091b2d752'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call either
  for:
  - what
- id: noowner
  selector: '0xe3c27466943903b390d06cddb265263091b2d752'
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - notes
- id: releasetx
  tx: '0x54435f065cd686131613aa2e0d19a69c29e64b8d2cabcd91e148a2ea433f5ce5'
  to: '0xe3c27466943903b390d06cddb265263091b2d752'
  ok: true
  says: a signed release to this vault succeeded
  for:
  - evidence-3
  - what
- id: deposit
  tx: '0xc783742de753d60771da5e2f981164fb862257ec23351f10073d8e4bc48fb016'
  to: '0xe3c27466943903b390d06cddb265263091b2d752'
  ok: true
  says: an outside account deposited about 0.0164 ETH into the vault
  for:
  - what
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe3c27466943903b390d06cddb265263091b2d752'
  is: '155093158653254'
  says: the vault holds about 0.000155 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e3c27466, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified CreditChainVault (not a Legion sale as the old note said): release and setValidators
    each need an ECDSA signature from one of two stored validators, with no ERC-1271 path. Re-rated LOW to INFORMATIONAL
    PQ-17, a migration notice; the validators sign in new keys with setValidators before moving to code. Bytecode
    evidence only, so it stays a candidate with open questions on the team and any ERC-20 holdings. Refuter agreed
    with no objections; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the signed release and setValidators selectors, no ERC-1271 selector, two validators without code with nonces, threshold 1, and out-of-list signatures refused; a signed release succeeded. Candidate with open questions; INFORMATIONAL PQ-17 fits."
  claims: "bf6b8122eb7ad182d555668a1286a37271e93af68a26025f1cd2c3cb7c95c3b8"
related: []
---

## What happens

This vault takes deposits; it releases ETH and tokens, and changes its validator list, only on ECDSA signatures from that list; one of its two validators is enough. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0xe3c27466943903b390d06cddb265263091b2d752#code): release and setValidators refuse a signature from a key outside the stored validator list.
- [Contract code](https://etherscan.io/address/0xe3c27466943903b390d06cddb265263091b2d752#code): two validators are set, both accounts without code that have sent transactions, and one signature suffices.
- [A release](https://etherscan.io/tx/0x54435f065cd686131613aa2e0d19a69c29e64b8d2cabcd91e148a2ea433f5ce5) signed by a validator paid out ETH from this vault on chain.

## Reviewer notes

### Mechanism

Unverified code; its revert strings name it CreditChainVault. Deposits come in through 0x110267ba (allowed tokens) and 0xefe16e48 (ETH). release(address,address,uint256,uint256,bytes[]) (0x9a46411c) sends ETH or tokens out; setValidators(address[],uint256,uint256,bytes[]) (0xb73ad9c5) and three other signed setters (SET_PAUSED, SET_TOKEN_ALLOWED, SET_PER_DEPOSITOR_CAPS tags) change settings. Each takes a nonce or releaseId and 65-byte signatures, requires at least threshold of them, recovers each with ecrecover (one STATICCALL that passes all remaining gas), counts distinct recovered addresses in the stored list and reverts with 'insufficient distinct valid signatures' below the threshold. At the block the list holds two EOAs, threshold 1, not paused, about 0.000155 ETH held. The release of block 25,883,101 recovered validator 0x7864...fee4 and succeeded. If one validator moves to real code, the other still signs and can rotate it out; if both do, no release or rotation passes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: an owner path: there is no owner() selector; of the dispatcher's other selectors, the ones that change state revert 'insufficient signatures' without signatures, and the rest answer as zero-argument reads.
- Ruled out: a fixed gas amount: the only STATICCALL is preceded by GAS, so the recovery gets all remaining gas; the latest releases used about 77,300 gas under a 99,460 limit, so 3,100 more fits.
- Ruled out: the earlier note calling this a Legion sale: the code's strings and functions are a validator-signed vault, the same code family as the vault at 0xefc496d4...b511, which shares validator 0x7864...fee4.
- Ruled out: an implementation-only address: it is not a proxy target, it holds ETH, receives deposits and released funds in its own transactions.

### Questions

- Which team runs this vault? Nothing on chain or in a verified source names it.
- Does the vault hold any ERC-20 tokens besides its ETH? Its token deposits were not listed; a read of its incoming token transfers would settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
