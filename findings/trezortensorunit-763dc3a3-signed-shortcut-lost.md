---
id: trezortensorunit-763dc3a3-signed-shortcut-lost
format: 2
title: Token owner loses its signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path is lost if the owner moves to real code; the owner can still enable trading
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x763dc3a3aa27893a374c4f50e198f1096f27f581'
  name: TrezorTensorUnit
  code: verified
  code_url: https://etherscan.io/address/0x763dc3a3aa27893a374c4f50e198f1096f27f581#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd3798993664168367f40965667c63d7770782756'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call enableTrading directly from the owner account instead of signing a permit once that account has real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x763dc3a3aa27893a374c4f50e198f1096f27f581'
  file: TrezorTensorUnit.sol
  lines:
  - 674
  - 675
  has: require(sender == owner(), "Invalid signature");
  says: the permit recovers the signer with ecrecover and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-effect
  source: '0x763dc3a3aa27893a374c4f50e198f1096f27f581'
  file: TrezorTensorUnit.sol
  lines:
  - 677
  - 678
  has: tradingActive = true;
  says: a valid permit switches trading and swaps on
  for:
  - what
- id: direct
  source: '0x763dc3a3aa27893a374c4f50e198f1096f27f581'
  file: TrezorTensorUnit.sol
  lines:
  - 642
  - 645
  has: function enableTrading() external onlyOwner {
  says: the owner can switch trading on directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x763dc3a3aa27893a374c4f50e198f1096f27f581'
  fn: owner()(address)
  is: '0xd3798993664168367f40965667c63d7770782756'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  code: '0xd3798993664168367f40965667c63d7770782756'
  is: empty
  says: the owner's account has no code at the block, so its permit still recovers today
  for:
  - what
- id: trading-off
  call: '0x763dc3a3aa27893a374c4f50e198f1096f27f581'
  fn: tradingActive()(bool)
  is: false
  says: trading is not enabled at the block
  for:
  - what
- id: direct-call
  call: '0x763dc3a3aa27893a374c4f50e198f1096f27f581'
  data: '0x8a8c523c'
  from: '0xd3798993664168367f40965667c63d7770782756'
  is: 0x
  says: enableTrading called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-owner
  call: '0x763dc3a3aa27893a374c4f50e198f1096f27f581'
  data: '0x8a8c523c'
  reverts_with: 'Ownable: caller is not the owner'
  says: enableTrading from another account reverts
  for:
  - evidence-2
- id: bad-sig
  call: '0x763dc3a3aa27893a374c4f50e198f1096f27f581'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: a permit not signed by the owner reverts
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-763dc3a3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Study LOW to INFORMATIONAL, moved to signed-shortcut-lost (PQ-19): Trezor Tensor Unit''s permit
    to enable trading accepts only the owner''s ECDSA signature, no ERC-1271; a direct enableTrading call from the
    owner (keyless, nonce 19) passes at the block. Trading still off; holds /bin/bash. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "f9904d652dd24112758107320c5f2bafe9300a3d22df397306870a7774d94bb3"
related: []
---

## What happens

This token starts trading when its owner calls enableTrading or signs an ECDSA permit that anyone can submit. Trading is not enabled at this block. If the owner's account takes real code, the permit stops working; the direct call still works, and an EIP-7702 delegation keeps the permit.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x763dc3a3aa27893a374c4f50e198f1096f27f581#code) recovers the signer with ecrecover and requires it to be the owner.
- [enableTrading](https://etherscan.io/address/0x763dc3a3aa27893a374c4f50e198f1096f27f581#code) lets the owner switch trading on with no signature.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 647-680) builds an EIP-712 digest over a fixed message with nonce 0, recovers it with ecrecover (line 674) and requires the result to equal owner() (line 675), then sets tradingActive and swapEnabled (lines 677-678). enableTrading (lines 642-645) sets the same two flags behind onlyOwner. owner() at the block is an account with no code, and tradingActive is false. Under EIP-8151 an owner whose account has real code no longer recovers, so the permit path fails, while a direct call from that account still passes onlyOwner. The owner can also hand ownership over with transferOwnership.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: enableTradingWithPermit has none; the direct call enableTrading serves instead.
- Ruled out: a fixed gas amount: the source calls ecrecover directly with all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature checked later on behalf of another party: the permit is used in the same call that checks it.
- Ruled out: a non-owner enabling trading: a junk signature reverts with Invalid signature and a direct call from another account reverts with the Ownable error.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
