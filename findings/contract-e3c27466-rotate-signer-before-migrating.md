---
id: contract-e3c27466-rotate-signer-before-migrating
format: 2
title: Vault releases stop for users once both validators' accounts take real code
status: candidate
severity: CRITICAL
justification: Users submit the validators' signatures and cannot make them vouch; only the validators' own signatures
  replace the set.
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
unfixed: third-party
action: Have the validators sign setValidators with new keys before any validator's account takes real code.
evidence_level: bytecode
checks:
- id: anyone-submits
  call: '0xe3c27466943903b390d06cddb265263091b2d752'
  data: '0x9a46411c00000000000000000000000093fb83cce7ad20a2b7e619ba222d2a8102904dd3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003844f5b23320000000000000000000000000000000000000000000000000c08d726ebdb5604700000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000418b84884f1261784ec8b735693ad8542745abbaa1431f66225f5ebbd8286bfbc75accc365edc6adcda6c187ac55d1a0bbef936cc94fa5fd6050bf4203d35fb45a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  at: 25883100
  is: '0x'
  says: the release that 0x1bcd...33b4 sent in block 25,883,101, paying 0x93fb...4dd3, also passes when an unrelated address sends it
  for: [what, justification]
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release and setValidators accept only validator signatures (release-sig, setval-sig, tag-setval) with threshold 1 of 2 (validators, threshold); the release of block 25,883,101 passes from an unrelated sender (anyone-submits), so users submit and cannot make validators vouch, and the set changes only by validator signatures: unfixed third-party; both validators migrating locks the vault. Every check re-ran ok."
  claims: "ff33ee7a21b473e1ba1643af8a1fdc15bdf771461505721a156e0cbd72df8377"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (setValidators), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "c5cc3d6f06ba0b05b13e008488776e75831c3f81a5375a13f51d130921704085"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (setValidators); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "470abd3c0e28a2a02fba454e43c79a6807175e3556ba744e0fa27e723c6d707b"
related: []
---

## What happens

This vault releases deposited ETH and tokens, and changes its validator list, only on ECDSA signatures from that list; one of its two validators is enough. Anyone submits a release, so users cannot make a migrated validator vouch: once both validators' accounts take real code, nothing is released.

## Evidence

- [Contract code](https://etherscan.io/address/0xe3c27466943903b390d06cddb265263091b2d752#code): release and setValidators refuse a signature from a key outside the stored validator list.
- [Contract code](https://etherscan.io/address/0xe3c27466943903b390d06cddb265263091b2d752#code): two validators are set, both accounts without code that have sent transactions, and one signature suffices.
- [A release](https://etherscan.io/tx/0x54435f065cd686131613aa2e0d19a69c29e64b8d2cabcd91e148a2ea433f5ce5) signed by a validator paid out ETH from this vault on chain.

## Reviewer notes

### Mechanism

Unverified code; its revert strings name it CreditChainVault. Deposits come in through 0x110267ba (allowed tokens) and 0xefe16e48 (ETH). release(address,address,uint256,uint256,bytes[]) (0x9a46411c) sends ETH or tokens out; setValidators(address[],uint256,uint256,bytes[]) (0xb73ad9c5) and three other signed setters (SET_PAUSED, SET_TOKEN_ALLOWED, SET_PER_DEPOSITOR_CAPS tags) change settings. Each takes a nonce or releaseId and 65-byte signatures, requires at least threshold of them, recovers each with ecrecover (one STATICCALL that passes all remaining gas), counts distinct recovered addresses in the stored list and reverts with 'insufficient distinct valid signatures' below the threshold. At the block the list holds two EOAs, threshold 1, not paused, about 0.000155 ETH held. The release of block 25,883,101 recovered validator 0x7864...fee4 and succeeded. If one validator moves to real code, the other still signs and can rotate it out; if both do, no release or rotation passes.

### Checks

- Amended EIP-8151: the release of block 25,883,101 replayed from an unrelated address at block 25,883,100 succeeds, so the
  sender need not be a validator, and the users who lose cannot make a validator vouch (unfixed: third-party); the list
  changes only by the validators' own signatures (setValidators), which the lead's ruling on #3442 does not count as a
  setter.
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
- 2026-12-11: rewritten from re-run checks.
- 2026-12-21: #3445: kept with unfixed: third-party; anyone submits a release (check anyone-submits).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading): a quorum needing no single key replaces keys (setValidators).
- 2026-12-26: HIGH to CRITICAL by the owner's answer on R4.
