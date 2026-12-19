---
id: artem-768a7f5e-signed-shortcut-lost
format: 2
title: Artem AI owner loses its signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only a shortcut is lost: the owner keeps the direct call, and trading and swaps are already on.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  name: Artem
  code: verified
  code_url: https://etherscan.io/address/0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b529744f1ebcdde0b8b975a8181c5dd30a1ed13'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use enableTrading or updateSwapEnabled from the owner account once it has real code; the signed shortcut
  will refuse it.
evidence_level: source
checks:
- id: name
  call: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  fn: name()(string)
  is: Artem AI
  says: the token's name is Artem AI
  for:
  - what
- id: recover
  source: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  file: Artem.sol
  line: 674
  has: address sender = ecrecover(digest, v, r, s);
  says: enableTradingWithPermit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  file: Artem.sol
  line: 675
  has: require(sender == owner(), "Invalid signature");
  says: the recovered signer must be the owner
  for:
  - evidence-1
  - what
- id: effect
  source: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  file: Artem.sol
  lines:
  - 677
  - 678
  has: tradingActive = true;
  says: a valid signature turns trading and swaps on
  for:
  - what
- id: direct
  source: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  file: Artem.sol
  lines:
  - 642
  - 645
  has: function enableTrading() external onlyOwner {
  says: the owner turns trading and swaps on by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swapdirect
  source: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  file: Artem.sol
  lines:
  - 729
  - 731
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner sets swaps on or off by a direct call
  for:
  - action
- id: owner
  call: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  fn: owner()(address)
  is: '0x0b529744f1ebcdde0b8b975a8181c5dd30a1ed13'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  code: '0x0b529744f1ebcdde0b8b975a8181c5dd30a1ed13'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: owner-live
  nonce: '0x0b529744f1ebcdde0b8b975a8181c5dd30a1ed13'
  min: 39
  says: the owner account has sent transactions
  for:
  - action
- id: trading
  call: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  fn: tradingActive()(bool)
  is: true
  says: trading is already on at the block
  for:
  - justification
  - what
- id: swap
  call: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  fn: swapEnabled()(bool)
  is: true
  says: fee swaps are already on at the block
  for:
  - justification
  - what
- id: bad-sig
  call: '0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: a signature that is not the owner's is refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-768a7f5e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Study LOW to INFORMATIONAL, moved to signed-shortcut-lost (PQ-19): Artem AI''s signed trading switch
    requires the owner''s ECDSA signature (lines 674-675); the owner (keyless, 39 txs) can call enableTrading and
    updateSwapEnabled directly. Trading and swaps already on; holds /bin/bash. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "f5a33e3d1e88afd358f6ede55fd4ce726945336540de36d4cec96cb222d10e81"
related: []
---

## What happens

The Artem AI token turns trading and fee swaps on when its owner calls enableTrading, or when anyone submits the owner's ECDSA signature. If the owner's account takes real code, that signature stops counting; the direct call still works. Both switches are already on.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x768a7f5ef44a925f05c1f3a7b7f04455de87ca7a#code) recovers the signer with ecrecover and requires it to be the owner; enableTrading does the same for the owner directly.

## Reviewer notes

### Mechanism

enableTradingWithPermit (Artem.sol, lines 647-680) builds a fixed EIP-712 digest ('Enable Trading', nonce 0), recovers the signer with ecrecover (line 674) and requires it to equal owner() (line 675), then sets tradingActive and swapEnabled to true (lines 677-678). enableTrading (lines 642-645) sets the same two flags for the owner by a direct call, and updateSwapEnabled (lines 729-731) lets the owner set swapEnabled either way. At the block the owner is an account without code that has sent 39 transactions, and both flags are already true, so the signed path today only re-sets them. Under EIP-8151 an owner whose account takes real code no longer recovers, so only the signed shortcut is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key the holder must rotate (the old root issue): the owner can do the same act by the direct onlyOwner call enableTrading (lines 642-645), so this is a lost shortcut, not a key to rotate.
- Ruled out: an ERC-1271 path for an owner with code: enableTradingWithPermit has none (lines 647-680).
- Ruled out: a call with a signature that is not the owner's: it reverts with 'Invalid signature' at the block.
- Ruled out: the key state: owner() is 0x0b529744f1ebcdde0b8b975a8181c5dd30a1ed13, an account without code and with nonce 39 at the block, so it can sign and call today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
