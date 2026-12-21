---
id: totleprimary-77208a60-rotate-signer-before-migrating
format: 2
title: Totle swaps stop if the quote signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key moves to real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77208a6000691e440026bed1b178ef4661d37426'
  name: TotlePrimary
  project: totle
  code: verified
  code_url: https://etherscan.io/address/0x77208a6000691e440026bed1b178ef4661d37426#code
  copies: 2
  family: 594cc5bf1639bb9769696bffc984116a
  upgradeable: 'no'
  admin: '0x583d03451406d179182efc742a1d811a9e34c36b'
value:
  usd: 15
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new swap signer with addSigner and remove the old one before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x77208a6000691e440026bed1b178ef4661d37426'
  file: TotlePrimary.sol
  lines:
  - 888
  - 898
  has: signers[ecrecover(
  says: the recovered address must be in the signers mapping or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x77208a6000691e440026bed1b178ef4661d37426'
  file: TotlePrimary.sol
  lines:
  - 909
  - 915
  has: validSignature(swaps)
  says: performSwapCollection runs only with a valid signature
  for:
  - what
- id: add
  source: '0x77208a6000691e440026bed1b178ef4661d37426'
  file: TotlePrimary.sol
  lines:
  - 955
  - 957
  has: function addSigner(address newSigner) public onlyOwner {
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x77208a6000691e440026bed1b178ef4661d37426'
  file: TotlePrimary.sol
  lines:
  - 959
  - 961
  has: function removeSigner(address signer) public onlyOwner {
  says: the owner can remove a signer
  for:
  - action
  - evidence-2
- id: owner
  call: '0x77208a6000691e440026bed1b178ef4661d37426'
  fn: owner()(address)
  is: '0x583d03451406d179182efc742a1d811a9e34c36b'
  says: the owner that can change the signers
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0x583d03451406d179182efc742a1d811a9e34c36b'
  is: 1019
  says: the owner account has sent 1,019 transactions
  for:
  - justification
- id: enabled
  call: '0x77208a6000691e440026bed1b178ef4661d37426'
  fn: signers(address)(bool)
  args:
  - '0xc2d7cf95645d33006175b78989035c7c9061d3f9'
  is: true
  says: this address is an enabled signer at the block
  for:
  - what
- id: deleg
  code: '0xc2d7cf95645d33006175b78989035c7c9061d3f9'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: the enabled signer holds an EIP-7702 delegation, not real code
  for:
  - what
- id: paused
  call: '0x77208a6000691e440026bed1b178ef4661d37426'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: proxyauth
  call: '0x74758acfce059f503a7e6b0fc2c8737600f9f2c4'
  fn: authorized(address)(bool)
  args:
  - '0x77208a6000691e440026bed1b178ef4661d37426'
  is: true
  says: the token transfer proxy still authorizes this contract
  for:
  - what
- id: team
  source: '0x77208a6000691e440026bed1b178ef4661d37426'
  file: TotlePrimary.sol
  line: 778
  has: /// @title The primary contract for Totle
  says: the verified source names Totle
  for:
  - project
  - what
- id: withdraw-owner
  source: '0x77208a6000691e440026bed1b178ef4661d37426'
  file: TotlePrimary.sol
  lines:
  - 114
  - 123
  has: function withdrawETH(uint256 _amount) external onlyOwner
  says: only the owner can take out what the contract holds
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x77208a6000691e440026bed1b178ef4661d37426'
  is: 8000000000000000
  says: the contract holds 0.008 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-77208a60, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: a confirmed card leaves value.whose empty; the dust can leave only through the owner''s
    withdrawETH and withdrawToken, so it should say operator; what happens: it should say the contract has been
    unused since mid-2020 (recoveries end at block 10,376,047; 0 calls in 90 days) and that the live owner could
    restart it (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TotlePrimary (Totle''s swap contract) runs a swap only with an ECDSA signature from an enabled
    address in its stored signers mapping; no ERC-1271 path. The live owner (an account with no code) adds and removes
    signers with addSigner and removeSigner. Every guard on the path reads open at the block (not paused; the token
    transfer proxy still authorizes it), so the path is live, though no signed swap has run since mid-2020. The
    enabled signer found holds an EIP-7702 delegation, which keeps recovering. Re-rated LOW to INFORMATIONAL (PQ-17).
    Author and refuter agree on mechanism and rating; reader''s corrections on the refuter''s objections: whose
    set to operator (only the owner''s withdrawETH and withdrawToken move what it holds), with the refuter''s checks;
    the dormancy objection is answered in the notes: disuse is not a guard, and the guards read open.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: performSwapCollection requires signers[ecrecover(...)] (TotlePrimary.sol:888-898), owner-only addSigner/removeSigner (955-961), and the node reads not paused and the proxy still authorizing it"
  claims: "b71873c397c21a64c6065f388aa4788cde15d47b135c7fe9d17784ae6f776c95"
related: []
---

## What happens

Totle's swap contract runs a swap only with an ECDSA signature from an address in its stored signer list. A signer whose account takes real code stops being accepted; an EIP-7702 delegation, which the enabled signer holds, keeps working. It is not paused and its token proxy still authorizes it.

## Evidence

- [validSignature](https://etherscan.io/address/0x77208a6000691e440026bed1b178ef4661d37426#code) recovers the signer with ecrecover and requires it in the signers list.
- [addSigner and removeSigner](https://etherscan.io/address/0x77208a6000691e440026bed1b178ef4661d37426#code) let the owner change the signer list.

## Reviewer notes

### Mechanism

performSwapCollection (lines 909-915) runs whenNotPaused, notExpired, validSignature and notAboveMaxGas. validSignature (lines 877-900) hashes the swaps, partner, expiry, id, max gas price and msg.sender, recovers with ecrecover over the eth_signed prefix, and requires signers[recovered]. signers is a mapping set in the constructor and changed by addSigner/removeSigner (lines 955-961), both onlyOwner. The owner is an account with no code and nonce 1019 at the block. Recovering the signature of tx 0x10bf40dc...fdb (block 9,593,371) off line gives 0xc2d7cf95645d33006175b78989035c7c9061d3f9, which signers() still returns true for; that account holds an EIP-7702 delegation to 0x8a67b502...408a, which EIP-8151 still recovers. Other enabled signers cannot be listed without logs (the mapping emits no event).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: validSignature has none (lines 877-900).
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover directly, which forwards the gas the compiler gives.
- Ruled out: a closed path: paused() is false and the TokenTransferProxy still authorizes this address at the block; the dossier shows no calls in the last 90 days and recoveries last recorded at block 10,376,047, so the contract is idle but can still run.
- Ruled out: funds that only the signed path releases: withdrawToken and withdrawETH (lines 114-123) let the owner move out what the contract holds.
- Ruled out: a closed or dormant path: every guard on the swap path reads open at the block (not paused, the token proxy still authorizes it), so the signed path is live; no signed swap has run here since mid-2020, which is disuse, not a guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
