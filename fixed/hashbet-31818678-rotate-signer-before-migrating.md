---
id: hashbet-31818678-rotate-signer-before-migrating
format: 2
title: HashBet owner must hand ownership to a new key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Bets need the owner's ECDSA signature; it fails once the owner account takes real code, and ownership
  can move.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31818678bca9c98c3ffb7c8d32524923b95f7c2c'
  name: HashBet
  code: verified
  code_url: https://etherscan.io/address/0x31818678bca9c98c3ffb7c8d32524923b95f7c2c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfb0e7bb994748fbbd0854f96b214eae4840cdf0c'
value:
  usd: 123
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x31818678bca9c98c3ffb7c8d32524923b95f7c2c'
  file: HashBet.sol
  lines:
  - 327
  - 328
  has: require (owner() == signer, "ECDSA signature is not valid.");
  says: placeBet recovers the commit signature and requires the owner as signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x31818678bca9c98c3ffb7c8d32524923b95f7c2c'
  file: HashBet.sol
  lines:
  - 156
  - 160
  has: _owner = newOwner;
  says: the owner can name a new owner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x31818678bca9c98c3ffb7c8d32524923b95f7c2c'
  fn: owner()(address)
  is: '0xfb0e7bb994748fbbd0854f96b214eae4840cdf0c'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0xfb0e7bb994748fbbd0854f96b214eae4840cdf0c'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31818678-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: placeBet (lines 314-328) hashes commitLastBlock and commit, recovers the signer with ecrecover
    (v fixed at 27, all gas forwarded) and requires owner() == signer. The owner is the Ownable owner, an account
    with no code and nonce 42 at the block; transferOwnership (lines 156-160) lets it name a new owner. Settling,
    withdrawals and transferOwnership are onlyOwner by msg.sender, so they keep working for an owner with real code;
    refundBet is open to anyone after 43,200 blocks. INFORMATIONAL PQ-17 (was LOW), as the author found and the
    refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBet requires ecrecover to return owner() (lines 327-328) and transferOwnership lets the codeless owner rotate (lines 156-160), so PQ-17 INFORMATIONAL with liveness impact fits; every other owner path is msg.sender-based."
  claims: "7c301c43ddeb9d05166aec294c0cf4bb230f99f15050701b4374c7485bbd796e"
related: []
---

## What happens

HashBet accepts a bet only with a commit signed by its owner's key, checked with ECDSA. If the owner account takes real code, no new bet can be placed; an EIP-7702 delegation keeps working. The owner can hand ownership to another key first.

## Evidence

- [placeBet](https://etherscan.io/address/0x31818678bca9c98c3ffb7c8d32524923b95f7c2c#code) recovers the commit signature and requires it to be the owner.

## Reviewer notes

### Mechanism

placeBet (lines 314-328) hashes commitLastBlock and commit, recovers the signer with ecrecover (v fixed at 27, all gas forwarded) and requires owner() == signer. The owner is the Ownable owner, an account with no code and nonce 42 at the block; transferOwnership (lines 156-160) lets it name a new owner. Settling, withdrawals and transferOwnership are onlyOwner by msg.sender, so they keep working for an owner with real code; refundBet is open to anyone after 43,200 blocks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: placeBet compares the recovered address with owner() and has no other branch (lines 327-328).
- Ruled out: a direct path for gamblers: placeBet is the only way to bet, and it always needs the signature.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
