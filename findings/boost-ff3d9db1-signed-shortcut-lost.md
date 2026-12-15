---
id: boost-ff3d9db1-signed-shortcut-lost
format: 2
title: BOOST owner loses its signed trading switch after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signed shortcut stops once its account has real code; its direct call still turns
  trading on.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  name: BOOST
  code: verified
  code_url: https://etherscan.io/address/0xff3d9db147f85cd11684d08bed3b70f1b55e71aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0xef084692a0639b4307d4bb584a354a9f376c40fb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Turn trading on with activateTrading from the owner account, not the signed permit, once that account has
  real code.
evidence_level: source
checks:
- id: signed-entry
  source: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  file: BOOST.sol
  line: 517
  has: function activateTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed function is external and takes only the signature, so anyone may submit it
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  file: BOOST.sol
  line: 536
  has: address sender = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  file: BOOST.sol
  line: 537
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must be the stored owner; no ERC-1271 call is made
  for:
  - evidence-1
  - justification
  - what
- id: signed-sets
  source: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  file: BOOST.sol
  lines:
  - 539
  - 540
  has: bTradingActive = true;
  says: the signed path turns trading and fee swaps on
  for:
  - evidence-1
- id: twin
  source: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  file: BOOST.sol
  lines:
  - 512
  - 515
  has: function activateTrading() external onlyOwner {
  says: activateTrading sets the same two flags on a direct call from the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-owner
  source: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  file: BOOST.sol
  line: 32
  has: require(owner() == _msgSender(), "Invalid owner");
  says: onlyOwner admits a direct call from the owner address, whatever its code
  for:
  - action
  - what
- id: rotate
  source: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  file: BOOST.sol
  line: 40
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand the role to another address
  for:
  - notes
- id: gate
  source: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  file: BOOST.sol
  lines:
  - 655
  - 658
  has: require(bExcludedFromTax[from] || bExcludedFromTax[to], "Trading is not active.");
  says: while limits apply and trading is off, only owner or tax-excluded transfers pass
  for:
  - what
- id: owner
  call: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  fn: owner()(address)
  args: []
  is: '0xef084692a0639b4307d4bb584a354a9f376c40fb'
  says: the owner at the block is a non-zero address
  for:
  - action
  - what
- id: owner-code
  code: '0xef084692a0639b4307d4bb584a354a9f376c40fb'
  is: empty
  says: the owner account has no code at the block, so it can sign
  for:
  - action
  - what
- id: trading
  call: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  fn: bTradingActive()(bool)
  args: []
  is: false
  says: trading is still off at the block
  for:
  - what
- id: limits
  call: '0xff3d9db147f85cd11684d08bed3b70f1b55e71aa'
  fn: limitsInEffect()(bool)
  args: []
  is: true
  says: transfer limits, and with them the trading gate, apply at the block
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
- who: r-ff3d9db1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BOOST token: activateTradingWithPermit checks an ECDSA signature against owner(), and the owner''s
    direct activateTrading sets the same flags, so this is a signed shortcut (PQ-19), not a signer to rotate: moved
    from rotate-signer-before-migrating, INFORMATIONAL (was LOW), impact liveness. Trading is still off at the block
    and the owner is a key with no code. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: activateTradingWithPermit requires ecrecover to equal owner() (536-537), activateTrading is the onlyOwner twin (512-515); trading off, owner has no code"
  claims: "81a3c38c8a8f9c4e6d0c23c43375a8e6a2188d7b27aad9519731dcced86e3bdc"
related: []
---

## What happens

BOOST is a token whose owner turns trading on by a direct call or by an ECDSA signature anyone may submit. At the block trading is still off and the owner's account has no code. If that account takes real code, the signature stops counting and the direct call still works.

## Evidence

- [activateTradingWithPermit](https://etherscan.io/address/0xff3d9db147f85cd11684d08bed3b70f1b55e71aa#code) enables trading on the owner's ECDSA signature; activateTrading, on the owner's direct call.

## Reviewer notes

### Mechanism

activateTradingWithPermit (BOOST.sol, lines 517-541) builds a fixed EIP-712 digest (nonce always 0), recovers it with ecrecover (line 536), requires the result to equal owner() (line 537), then sets bTradingActive and bSwapEnabled (lines 539-540). No flag, window or counter guards it: the owner's signature is the only condition. activateTrading (lines 512-515) sets the same two flags on a direct call from the owner (onlyOwner, line 32). While limitsInEffect is true and bTradingActive false, transfers between addresses that are neither the owner nor tax-excluded revert (lines 655-658). At the block bTradingActive is false and limitsInEffect true, so the signed path is live and not yet used for its effect; the owner is an account without code. transferOwnership (line 40) can hand the role to another address. An EIP-7702 delegation at the owner keeps the signature working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the signed function only compares the ecrecover result with owner() (lines 536-537).
- Ruled out: a lost act: activateTrading (lines 512-515) does the same for the owner by a direct call, so nothing is locked.
- Ruled out: the row's rotate-signer reading: the signed act has a direct twin for the same key holder, so it is a signed shortcut.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
