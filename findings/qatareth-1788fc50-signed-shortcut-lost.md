---
id: qatareth-1788fc50-signed-shortcut-lost
format: 2
title: QATARETH's signed trading switch stops if the owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signed twin of the owner's direct call; it stops when that account takes real code, and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  name: QATARETH
  code: verified
  code_url: https://etherscan.io/address/0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc#code
  copies: 2
  family: 501b3a31aee6d3908c2821676a04659d
  upgradeable: 'no'
  admin: '0xf3ee2dd85e41ee8e1e2ffde141d7b1614408bc29'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use enableTrading directly after the owner account takes real code, or hand ownership to a new key first.
evidence_level: source
checks:
- id: name
  source: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  file: QATARETH.sol
  line: 579
  has: constructor() ERC20("QATARETH", "QETH")
  says: the verified source names the token QATARETH with symbol QETH
  for:
  - what
- id: permit-recover
  source: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  file: QATARETH.sol
  line: 666
  has: address sender = ecrecover(digest, v, r, s);
  says: the signed function recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  file: QATARETH.sol
  line: 667
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must be the current owner, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: permit-flags
  source: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  file: QATARETH.sol
  lines:
  - 669
  - 670
  has: tradingActive = true;
  says: on success the signed function turns trading and swaps on
  for:
  - evidence-2
- id: direct
  source: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  file: QATARETH.sol
  line: 634
  has: function enableTrading() external onlyOwner {
  says: enableTrading is an owner-only direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-flags
  source: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  file: QATARETH.sol
  lines:
  - 635
  - 636
  has: swapEnabled = true;
  says: the direct call sets the same two flags as the signed one
  for:
  - evidence-2
- id: rotate
  source: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  file: QATARETH.sol
  line: 37
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another address
  for:
  - action
- id: owner
  call: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  fn: owner()(address)
  is: '0xf3ee2dd85e41ee8e1e2ffde141d7b1614408bc29'
  says: the owner at the block is 0xf3ee2dd85e41ee8e1e2ffde141d7b1614408bc29
  for:
  - action
- id: owner-code
  code: '0xf3ee2dd85e41ee8e1e2ffde141d7b1614408bc29'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xf3ee2dd85e41ee8e1e2ffde141d7b1614408bc29'
  is: 18
  says: the owner has sent 18 transactions, a live key
  for:
  - notes
- id: trading
  call: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  fn: tradingActive()(bool)
  is: true
  says: trading is already on at the block
  for:
  - what
- id: swap
  call: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  fn: swapEnabled()(bool)
  is: true
  says: swaps are already on at the block
  for:
  - what
- id: no-1271
  bytecode: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector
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
- who: r-1788fc50, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: QATARETH token: enableTradingWithPermit accepts only the owner''s ECDSA signature, but the owner
    can set the same flags directly with enableTrading. Moved by the author from rotate-signer-before-migrating
    (PQ-17) to signed-shortcut-lost (PQ-19), INFORMATIONAL; trading on, owner live, path open through updateSwapEnabled.
    Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableTradingWithPermit (QATARETH.sol:639-671) requires ecrecover == owner() and sets the same flags as owner-only enableTrading (634-637); live plain-key owner, both flags true"
  claims: "76b65b538bdbc131d8c6a9d78901dd821aaf1178f0dfc5775b4bfe7b302624f1"
related: []
---

## What happens

QATARETH is an ERC-20 whose owner can switch trading on by a direct call or by an ECDSA signature anyone submits. If the owner account takes real code, the signed way reverts; the direct call keeps working, and an EIP-7702 delegation still signs. Trading and swaps are already on at the block.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc#code) recovers the signature with ecrecover and accepts only the current owner.
- [enableTrading](https://etherscan.io/address/0x1788fc50924c35b8a9d7800eb56a7820fb55dfdc#code) is the owner's direct call and sets the same two flags.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 639-671) builds an EIP-712 digest of a fixed 'Enable Trading' message with nonce 0, recovers it with ecrecover (line 666) and requires the result to equal owner() (line 667); it then sets tradingActive and swapEnabled to true (lines 669-670). The owner-only enableTrading (lines 634-637) sets the same two flags without a signature. The owner at the block is 0xf3ee2dd85e41ee8e1e2ffde141d7b1614408bc29, an account with no code that has sent 18 transactions. transferOwnership (lines 37-40) lets the owner hand the key over. Both flags are already true at the block; updateSwapEnabled (owner-only, line 731-733) can turn swaps off, and the signed path or the direct call can turn them on again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a rated issue: the signature is used in the same call that sets the flags, and the recovery forwards all gas (plain ecrecover), so nothing breaks with nobody migrating.
- Ruled out: the old root issue (a stored key to rotate): the owner keeps the same act by the direct call enableTrading, so the choosing rule gives the signed-shortcut notice.
- Ruled out: a closed path: the owner is a live plain key (no code, 18 transactions), and the signed function has no already-enabled guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
