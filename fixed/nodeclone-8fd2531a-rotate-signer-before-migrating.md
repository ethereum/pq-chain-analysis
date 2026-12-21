---
id: nodeclone-8fd2531a-rotate-signer-before-migrating
format: 2
title: NodeClone's signed trading switch stops if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed trading switch stops only if the owner moves to real code; ownership can be handed over
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  name: NodeClone
  code: verified
  code_url: https://etherscan.io/address/0x8fd2531a16224ace1b36b2f58578a1c121dff7ab#code
  copies: 3
  family: 6433fde706e21e62876184cd381f2c94
  upgradeable: 'no'
  admin: '0x7b0269fdebc99ed1ccbf84442248d0b876c26085'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Start trading, or hand ownership to a new key with transferOwnership, before the owner's account takes real
  code.
evidence_level: source
checks:
- id: permit-fn
  source: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  file: NodeClone.sol
  line: 517
  has: function activateTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: activateTradingWithPermit takes a signature and has no access modifier
  for:
  - action
  - what
- id: ecdsa
  source: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  file: NodeClone.sol
  lines:
  - 536
  - 537
  has: require(sender == owner(), "Invalid signature");
  says: the signer is recovered with ecrecover and must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: flags
  source: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  file: NodeClone.sol
  lines:
  - 539
  - 540
  has: bTradingActive = true;
  says: a valid signature sets the trading and swap flags
  for:
  - what
- id: bad-sig
  call: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  fn: activateTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Invalid signature
  says: a call from another account fails on the signature check, not on the caller
  for:
  - what
- id: trading
  call: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  fn: bTradingActive()(bool)
  is: false
  says: trading is not active at the block
  for:
  - what
- id: swap
  call: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  fn: bSwapEnabled()(bool)
  is: false
  says: swaps are not enabled at the block
  for:
  - what
- id: limits
  call: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  fn: limitsInEffect()(bool)
  is: true
  says: the limits, and with them the trading gate, are in effect at the block
  for:
  - what
- id: gate
  source: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  file: NodeClone.sol
  lines:
  - 601
  - 604
  has: Trading is not active.
  says: the trading gate applies only while limitsInEffect is true
  for:
  - what
- id: rmlimits
  source: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  file: NodeClone.sol
  lines:
  - 670
  - 673
  has: limitsInEffect = false;
  says: removeLimits is owner-only and turns the limits off
  for:
  - what
- id: rm-owner
  call: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  data: '0x751039fc'
  from: '0x7b0269fdebc99ed1ccbf84442248d0b876c26085'
  is: 0x
  says: removeLimits succeeds when the owner calls it
  for:
  - what
- id: setter
  source: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  file: NodeClone.sol
  lines:
  - 46
  - 49
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership replaces the owner and is owner-only
  for:
  - action
  - justification
- id: xfer-owner
  call: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7b0269fdebc99ed1ccbf84442248d0b876c26085'
  is: 0x
  says: transferOwnership succeeds when the owner calls it
  for:
  - action
  - justification
- id: xfer-other
  call: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Invalid owner
  says: transferOwnership reverts for another account
  for:
  - notes
- id: owner
  call: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  fn: owner()(address)
  is: '0x7b0269fdebC99eD1CCbF84442248D0B876c26085'
  says: the owner at the block
  for:
  - action
- id: ownercode
  code: '0x7b0269fdebc99ed1ccbf84442248d0b876c26085'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: ownernonce
  nonce: '0x7b0269fdebc99ed1ccbf84442248d0b876c26085'
  is: 21
  says: the owner's account has sent transactions
  for:
  - notes
- id: no1271
  selector: '0x8fd2531a16224ace1b36b2f58578a1c121dff7ab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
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
- who: r-8fd2531a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''must hand over ownership before its account takes real code'' overstates it; onlyOwner
    checks msg.sender only, so transferOwnership (and removeLimits) still succeed from the owner once it has code;
    the title should say the owner should hand over ownership, or start trading, before migrating, and the notes
    that rotation stays open afterwards by a direct call (the card was edited after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s title objection applied (the owner can still rotate after migrating, since onlyOwner checks
    only the caller). PQ-17 holds, not PQ-19: no owner call sets the trading flag directly. INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: activateTradingWithPermit requires ecrecover == owner() (NodeClone.sol:536-537); bTradingActive false at the block, so live; transferOwnership succeeds from the owner"
  claims: "c3205777bcb45dba342ec57e39be24e2fc1bb2c283b12b22d748532e141af2d7"
related: []
---

## What happens

NodeClone starts trading when anyone sends a signature that ecrecover ties to the owner. Trading is off at the block, so the path is live. An owner with real code is refused; an EIP-7702 delegation keeps working. The owner can also lift the gate with removeLimits, which drops the size limits too.

## Evidence

- [activateTradingWithPermit](https://etherscan.io/address/0x8fd2531a16224ace1b36b2f58578a1c121dff7ab#code) recovers the signer with ecrecover and requires it to equal owner().

## Reviewer notes

### Mechanism

activateTradingWithPermit (NodeClone.sol line 517) has no access modifier; it hashes a fixed EIP-712 message, recovers the signer with ecrecover and requires it to equal owner() (lines 536-537), then sets bTradingActive and bSwapEnabled (lines 539-540). A call with a wrong signature from another account reverts with Invalid signature. While limitsInEffect is true, transfers between accounts not excluded from tax need bTradingActive (lines 601-604). At the block bTradingActive, bSwapEnabled are false and limitsInEffect is true. removeLimits (lines 670-673) is onlyOwner and sets limitsInEffect false; a call from the owner succeeds. transferOwnership (lines 46-49) is onlyOwner (line 38): a call from the owner succeeds and one from another account reverts with Invalid owner. The owner is an account with no code that has sent 21 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: a signed-shortcut notice: removeLimits lifts the gate but does not set bTradingActive or bSwapEnabled and also drops the size limits (lines 670-673), so it is not the same act.
- Ruled out: a closed path: bTradingActive is false at the block, so a valid owner signature would still change state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
