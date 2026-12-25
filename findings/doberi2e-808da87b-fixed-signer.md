---
id: doberi2e-808da87b-fixed-signer
format: 2
title: Dober invite rewards lock if the fixed signer's account takes real code
status: candidate
severity: CRITICAL
justification: Claims fail once the fixed signer's account has real code; claimants cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  name: DoberI2E
  code: verified
  code_url: https://etherscan.io/address/0x808da87bcb1a2cbf98620996bd5403889078d3d8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Pay out pending claims, or move the reward tokens to a new contract, before the signer's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  file: DoberI2E.sol
  line: 490
  has: ECDSA.recover(digest, signature) == cSigner,
  says: withdraw accepts a voucher only when the recovered address equals cSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  file: DoberI2E.sol
  line: 448
  has: address public immutable cSigner;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  file: DoberI2E.sol
  lines:
  - 462
  - 465
  has: cSigner = _cSigner;
  says: the signer is set once, in the constructor
  for:
  - action
  - justification
  - what
- id: withdraw-sender
  source: '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  file: DoberI2E.sol
  lines:
  - 478
  - 486
  has: msg.sender,
  says: the voucher names the claimant who calls withdraw
  for:
  - what
- id: pay
  source: '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  file: DoberI2E.sol
  lines:
  - 497
  - 502
  has: token.transfer(msg.sender, tokenAmount);
  says: a passing claim pays ETH and DOBER to the caller
  for:
  - evidence-1
  - what
- id: only-fns
  source: '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  file: DoberI2E.sol
  lines:
  - 505
  - 511
  has: function nonce(address user) public view returns (uint256) {
  says: 'after withdraw the contract has only nonce() and receive(): no setter or sweep'
  for:
  - action
  - evidence-2
  - what
- id: token
  call: '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  fn: token()(address)
  is: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  says: the reward token
  for:
  - what
- id: signer
  call: '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  fn: cSigner()(address)
  is: '0x4d865683a3076304906d996d8f30295f49dea77f'
  says: the fixed signer at the block
  for:
  - notes
- id: signer-eoa
  code: '0x4d865683a3076304906d996d8f30295f49dea77f'
  is: empty
  says: the signer has no code at the block, so it signs today
  for:
  - what
- id: dober-bal
  call: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  is: 9998928580000000000000000
  says: the contract holds DOBER tokens
  for:
  - evidence-2
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x808da87bcb1a2cbf98620996bd5403889078d3d8'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-808da87b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''its tokens stay locked'' is wrong under the amended text: the signer''s own account
    can vouch for a voucher naming itself in its own withdraw and take the whole pool; only claimants'' unredeemed
    vouchers are lost. The card should say claims by claimants fail while the team can still recover the pool.;
    whose: the DOBER held is a team-funded reward budget the signer can withdraw itself, not users'' funds; it should
    be operator (or empty at $0). (the card was edited after this answer)'
- who: reader-195, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DoberI2E pays invite rewards in DOBER and ETH to the caller of withdraw only for an EIP-712 voucher
    that recovers to the immutable cSigner, set once in the constructor; no setter, owner, sweep or proxy. PQ-17
    INFORMATIONAL funds-locked notice, unfixed third-party: claimants send withdraw themselves and cannot make the
    key vouch (2026-12-19 rulings). Fix: pay out pending vouchers before the signer''s account takes real code.
    Reader corrections per the refuter: what-2 no longer says the tokens stay locked, because withdraw pays any
    named caller up to the whole balance, so the signer can vouch for itself and withdraw the pool; whose (was users)
    is left empty with a question, since no check shows who funded the 9,998,928.58 DOBER or any per-user allocation.
    Candidate on its two questions.'
- who: "reader-195"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: immutable cSigner set in the constructor, ECDSA-only recover, withdraw is the only payout, balances as read."
  claims: "35ebbb89fd5c707d9fbbce28a964196f01793de14f035af2d47b4d76216659b1"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "1af109e885e7cfdec186bf7d66d9f82ad6e03d48a8046cdc71a0afd5887acf80"
related: []
---

## What happens

This contract pays invite rewards in DOBER tokens and ETH to a claimant holding a voucher from one signer key fixed at deployment. If that key's account takes real code, claimants' vouchers all fail and they cannot make it vouch; the signer itself can still withdraw the pool.

## Evidence

- [withdraw](https://etherscan.io/address/0x808da87bcb1a2cbf98620996bd5403889078d3d8#code) pays the caller only when the recovered address equals the immutable cSigner.
- [The contract](https://etherscan.io/address/0x808da87bcb1a2cbf98620996bd5403889078d3d8#code) holds DOBER tokens and no ETH; it has no function to replace the signer or sweep funds.

## Reviewer notes

### Mechanism

withdraw(etherAmount, tokenAmount, signature) builds an EIP-712 digest of the caller, the two amounts and the caller's nonce, and requires ECDSA.recover(digest, signature) == cSigner (lines 467-492). cSigner is immutable, set once in the constructor (lines 448, 462-465). On a match it raises the caller's nonce and pays ETH by a 2,300-gas transfer and DOBER by token.transfer to msg.sender (lines 494-502). The contract has no other function besides nonce() and receive() (lines 467-511), no owner and no proxy, so nothing replaces the key or moves the funds another way. At the block the signer 0x4d86...a77f has no code and nonce 0 (it only signs off chain), the contract holds no ETH and 0x8455b012383e8a8fa0000 base units of DOBER (0x1f39...8baa).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: withdraw only compares ECDSA.recover with cSigner (lines 489-492).
- Ruled out: a way to replace the key or move funds: no setter, owner, sweep or upgrade exists (lines 445-511); the tool found no proxy and no owner().
- Ruled out: a key already unusable: cSigner has no code at the block and is not zero.
- Ruled out: a voucher re-checked after the claimant acted on it (a rated issue): the voucher is the claimant's reward for invites made before it was issued; nothing the claimant does relies on it after issue, so this is the fixed-key notice, with unfixed third-party per the owner's rulings on service-signed vouchers.
- Ruled out: the 2,300-gas ETH payout: the contract holds no ETH, and the claimant chooses the calling account, so it is not a lock.
- Ruled out: anything failing with nobody migrating: withdraw forwards all gas to the recovery library (no fixed gas amount).

### Questions

- Whether anyone still claims here: only the Withdraw logs of this address show recent use; they were not read.
- Whose is the DOBER held: users' rewards owed or the team's own budget? No check shows who funded it or any per-user allocation, so whose is left empty.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
