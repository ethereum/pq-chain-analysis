---
id: bobudistributor-728e33ff-rotate-signer-before-migrating
format: 2
title: 'BobuDistributor: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No fractions are held to pay the signed claims. If a holder returns some, a signer with real code breaks both.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  name: BobuDistributor
  code: verified
  code_url: https://etherscan.io/address/0x728e33fff8348bf804247f136d8fe7b0988312be#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd45058bf25bbd8f586124c479d384c8c708ce23a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  file: contracts/BobuDistributor.sol
  line: 139
  has: address signingAddress = signedHash.recover(_signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  file: contracts/BobuDistributor.sol
  line: 140
  has: return signingAddress == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  file: contracts/BobuDistributor.sol
  line: 143
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim-payout-1
  source: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  file: contracts/BobuDistributor.sol
  line: 66
  has: fractional1155.safeTransferFrom(
  says: A phase 1 claim admitted by signature ends by handing out one fraction
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: claim-payout-2
  source: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  file: contracts/BobuDistributor.sol
  line: 100
  has: fractional1155.safeTransferFrom(
  says: A phase 2 claim admitted by signature ends by handing out fractions
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: token-embedded
  bytecode: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  has: '2079812353e2c9409a788fbf5f383fa62ad85be8'
  says: The fraction token 0x2079812353e2c9409a788fbf5f383fa62ad85be8 is immutable in the code
  for:
  - what
  - evidence-3
  - notes
- id: no-fractions
  call: '0x2079812353e2c9409a788fbf5f383fa62ad85be8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x728e33fff8348bf804247f136d8fe7b0988312be'
  - 1
  is: 0
  says: The distributor holds no fractions of id 1 at the block, so both claims revert at the payout
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: fraction-supply
  call: '0x2079812353e2c9409a788fbf5f383fa62ad85be8'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 50000
  says: 50,000 fractions of id 1 exist, held outside the distributor
  for:
  - what
  - evidence-3
  - notes
- id: holder
  source: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  file: contracts/BobuDistributor.sol
  line: 20
  has: contract BobuDistributor is Ownable, ReentrancyGuard, ERC1155Holder {
  says: The distributor accepts ERC-1155 transfers, so any holder can return fractions to it
  for:
  - what
  - evidence-2
  - notes
- id: sale-times
  call: '0x728e33fff8348bf804247f136d8fe7b0988312be'
  fn: saleDetails()(uint128,uint128)
  is:
  - 1646589600
  - 1646676000
  says: The phase start times are long past, so the sale-time gates pass and are not the blocker
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (lines 139-140) compares the ECDSA recovery with the stored signer and has no 1271 path; owner-only setSigner (line 143) is held by live EOA 0xd450\u2026, nonce 435"
  claims: "b8e4968964014d73f5c2bf949face4d066244ae6104439082be236525446e7b5"
- who: "parithosh:01a25af2-d710, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: _verify recovers the signer (line 139) and matches storage (140), both claims pay out fractions (66, 100), and the balance check shows the distributor holds 0 of the 50,000 fractions at the block, so both branches are shut. ERC1155Holder (line 20) lets any holder reopen them, and setSigner (143) is the owner-only fix the action names."
  claims: "e76d26df27bc21473210493dd6f3114ad0ad2f4f7af1af8d6c07f36668781c51"
related: []
---

## What happens

BobuDistributor's two signed claims are shut: it holds no fractions, so the payout transfer reverts after the signature passes. Any holder can send fractions back; then a signer with real code breaks both. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claimPhase1 and claimPhase2](https://etherscan.io/address/0x728e33fff8348bf804247f136d8fe7b0988312be#code) recover the signature with ECDSA against the stored signer and end by handing out one or more fractions.
- The contract is an [ERC1155Holder](https://etherscan.io/address/0x728e33fff8348bf804247f136d8fe7b0988312be#code), so any holder can return fractions to it and reopen the claims; [setSigner](https://etherscan.io/address/0x728e33fff8348bf804247f136d8fe7b0988312be#code) replaces the signer, and only the owner can call it.
- The distributor holds none of the 50,000 fractions of id 1 at the block. The fraction token is [0x2079…5be8](https://etherscan.io/address/0x2079812353e2c9409a788fbf5f383fa62ad85be8).

## Reviewer notes

### Mechanism

_verify (contracts/BobuDistributor.sol, line 136) recovers a signer on line 139 and tests it on line 140 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/BobuDistributor.sol, line 143) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimPhase1 (contracts/BobuDistributor.sol, line 42) and claimPhase2 (line 75) both end in fractional1155.safeTransferFrom (lines 66 and 100), and the distributor holds 0 of fraction id 1 at the block, so the transfer reverts after the signature passes. The sale-time gates are open: they only require the timestamp not to be before the phase times, and saleDetails returns 1646589600 and 1646676000, both long past. The path is not closed for good: the contract is an ERC1155Holder (line 20), so any of the 50,000 fraction holders can safeTransferFrom fractions back to it, and the sale phase 1 fresh-caller gates also pass.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the empty fraction inventory and any holder's way to refill it; migration notice and rating stand.
