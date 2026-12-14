---
id: omega-4efb99f3-rotate-signer-before-migrating
format: 2
title: Omega allowlist mints fail if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  name: Omega
  code: verified
  code_url: https://etherscan.io/address/0x4efb99f348fb3790fe02c481bd8742d6fb82afcd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x556b25640a632695150200f1c83e04108d60ed4b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Replace the allowlist signer with setSigner before that key's account moves to real code or the allowlist
  reopens.
evidence_level: source
checks:
- id: recover
  source: '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  file: contracts/Omega.sol
  lines:
  - 88
  - 91
  has: .recover(signature) == signer, "SIG_FAILED");
  says: allowlistBuy recovers the signature with ECDSA and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  file: contracts/Omega.sol
  line: 85
  has: require(config.currentState == SaleState.ALLOWLIST || config.currentState == SaleState.PRESALE, "NOT_LIVE");
  says: allowlistBuy runs only in the ALLOWLIST or PRESALE state
  for:
  - what
- id: setsigner
  source: '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  file: contracts/Omega.sol
  lines:
  - 128
  - 130
  has: function setSigner(address user) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: setstate
  source: '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  file: contracts/Omega.sol
  lines:
  - 125
  - 127
  has: function setState(SaleState _state) external onlyOwner {
  says: the owner can set the sale state, reopening the allowlist
  for:
  - evidence-2
  - what
- id: state
  call: '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000001e610000000000000000000000000000000000000000000000000011c37937e080000000000000000000000000000000000000000000000000000011c37937e080000000000000000000000000000000000000000000000000000000000000000003'
  says: 'config(): the sale state is 3, PUBLIC, so the allowlist is closed at the block'
  for:
  - what
- id: signer
  call: '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  fn: signer()(address)
  is: '0xa7585c508b5be9389c04525783248aed8ed3db47'
  says: the stored allowlist signer
  for:
  - what
- id: signer-eoa
  code: '0xa7585c508b5be9389c04525783248aed8ed3db47'
  is: empty
  says: the signer's account has no code at the block, so it still signs here
  for:
  - what
- id: owner
  call: '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  fn: owner()(address)
  is: '0x556b25640a632695150200f1c83e04108d60ed4b'
  says: the owner that can call setSigner and setState
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x556b25640a632695150200f1c83e04108d60ed4b'
  min: 493
  says: the owner is an account that has sent 493 transactions, so it can act
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x556b25640a632695150200f1c83e04108d60ed4b'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: selfnft
  call: '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4efb99f348fb3790fe02c481bd8742d6fb82afcd'
  is: 0
  says: the contract holds none of its own tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-4efb99f3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Omega allowlistBuy accepts only the stored signer''s signature (lines
    84-91), owner setSigner. Dormant: state PUBLIC, live owner can reopen, 2,273 of 7,777. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlistBuy accepts only the stored signer (Omega.sol 84-91), owner setSigner/setState; state stated: allowlist closed, owner can reopen"
  claims: "ac8e5be006d74131d1faa969f61d2f29bfd2fcb2d357cc56190bb351aaa797e7"
related: []
---

## What happens

Omega's free allowlist mint accepts a buyer only with an ECDSA signature from one stored signer key. If that key's account takes real code, allowlist mints fail; an EIP-7702 delegation keeps working. The allowlist is closed today, as the sale is public; the owner can reopen it.

## Evidence

- [allowlistBuy](https://etherscan.io/address/0x4efb99f348fb3790fe02c481bd8742d6fb82afcd#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- The [owner](https://etherscan.io/address/0x556b25640a632695150200f1c83e04108d60ed4b) can replace the signer with setSigner and reopen the allowlist with setState.

## Reviewer notes

### Mechanism

allowlistBuy (Omega.sol, lines 84-94) requires the sale state to be ALLOWLIST or PRESALE (line 85), then recovers a personal_sign signature over keccak256(msg.sender, quantity) with OpenZeppelin ECDSA and requires it to equal the stored signer (lines 88-91); on success it marks the caller as claimed and mints quantity tokens for free. setSigner (lines 128-130, onlyOwner) replaces the signer; setState (lines 125-127, onlyOwner) sets the sale state. At block 26,438,999 the state is PUBLIC (3), so allowlistBuy reverts NOT_LIVE; the owner, an account without code that has sent 493 transactions, can set ALLOWLIST or PRESALE again. The signer 0xa758...db47 is an account without code (nonce 13); a public table lists it as the address this contract recovered in 96 calls between blocks 14,862,257 and 14,867,949 (May 2022).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: allowlistBuy has none (lines 88-91).
- Ruled out: a direct path to the same free mint: presaleBuy and publicMint charge a price, and ownerMint mints only to a fixed address (lines 96-115).
- Ruled out: path closed for good: the sale state is PUBLIC, but the owner is an account without code with 493 transactions and setState can reopen the allowlist.
- Ruled out: a rated issue: OpenZeppelin ECDSA calls the precompile with all remaining gas, so nothing fails under the change with nobody migrating; the three latest calls traced before the block are token transfers that recover nothing.
- Ruled out: holdings: the address holds 0 ETH and none of its own tokens at the block; withdraw (lines 116-119) lets the owner take any ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
