---
id: v3automation-05ce1df1-entry-by-own-signature-only
format: 2
title: Position owners lose automation orders if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for owners with real code; the operator''s side takes a fee from each run, so it calls their wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  name: V3Automation
  code: verified
  code_url: https://etherscan.io/address/0x05ce1df115005e880f327f8d21b4177925713ae3#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell position owners to finish or cancel automation orders before their account takes real code; an operator
  sends execute.
evidence_level: source
checks:
- id: gate
  source: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  file: src/V3Automation.sol
  line: 84
  has: function execute(ExecuteParams calldata params) public payable onlyRole(OPERATOR_ROLE) whenNotPaused() {
  says: only an operator role can call execute, and only while not paused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-of
  source: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  file: src/V3Automation.sol
  line: 86
  has: address positionOwner = params.nfpm.ownerOf(params.tokenId);
  says: the actor is the owner of the NFT position
  for:
  - what
- id: validate
  source: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  file: src/V3Automation.sol
  line: 87
  has: _validateOrder(params.userOrder, params.orderSignature, positionOwner);
  says: execute validates the signed order against the position owner
  for:
  - what
- id: rec
  source: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  file: src/EIP712.sol
  line: 27
  has: return ECDSA.recover(digest, signature);
  says: recover uses ECDSA.recover
  for:
  - evidence-1
  - evidence-2
  - what
- id: ecdsa
  source: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover directly
  for:
  - evidence-2
  - what
- id: cmp
  source: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  file: src/V3Automation.sol
  line: 172
  has: require(userAddress == actor);
  says: the recovered address must equal the position owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: returns
  source: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  file: src/V3Automation.sol
  line: 167
  has: params.nfpm.transferFrom(address(this), positionOwner, params.tokenId);
  says: the position is returned to its owner after the run
  for:
  - evidence-3
- id: state-init
  storage: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  slot: '0x8'
  is: '0x1'
  says: the contract is initialized
  for:
  - evidence-3
- id: paused
  call: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: whitelist
  storage: '0x05ce1df115005e880f327f8d21b4177925713ae3'
  slot: '0x2'
  is: '0x3'
  says: three position managers are whitelisted
  for:
  - notes
- id: "fee-paid"
  source: "0x05ce1df115005e880f327f8d21b4177925713ae3"
  file: "src/Common.sol"
  line: 672
  has: "SafeERC20.safeTransfer(IERC20(params.token0), FEE_TAKER, feeAmount0);"
  says: "the fee goes to FEE_TAKER"
  for:
  - what
  - justification
- id: "fee-taker"
  call: "0x05ce1df115005e880f327f8d21b4177925713ae3"
  fn: "FEE_TAKER()(address)"
  is: "0x8c4f68b691bdc29dece2c4e569a6cff3f042676f"
  says: "FEE_TAKER is set at the block"
  for:
  - what
  - justification
- id: "fee-events"
  logs: "0x05ce1df115005e880f327f8d21b4177925713ae3"
  topic: "0x07b9ff32d43e39b450a13b642c1e93282a8ea460336f1422bddc6164b304c2da"
  from: 20895491
  to: 20895491
  count: 2
  says: "the last run deducted two fees, for gas and for the protocol"
  for:
  - what
  - justification
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05ce1df1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: third-party is the wrong reason; the signer (position owner) is the one who loses and
    only the operator sends execute, so the owner''s code cannot have run first and the reason is no-vouch, not
    third-party (third-party is for someone else losing or the actor gaining from the failure); write unfixed: no-vouch
    and say the owner cannot make its account vouch in the operator''s transaction. (the card was edited after this
    answer)'
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: V3Automation runs automation on Uniswap V3 positions: execute is onlyRole(OPERATOR_ROLE) and whenNotPaused,
    reads positionOwner from nfpm.ownerOf(tokenId), and _validateOrder recovers the order signer through EIP712.recover
    (ECDSA.recover, ecrecover) and requires it to equal positionOwner; _execute transfers the position in and back
    to the owner. PQ-21 INFORMATIONAL migration notice, unfixed: no-vouch: the operator sends execute, so a position
    owner whose account takes real code cannot vouch in that transaction and loses only the automation service.
    Initialized (slot 8 = 1), not paused, three position managers whitelisted. Reader correction after refuter r-05ce1df1
    disagreed: unfixed changed from third-party to no-vouch under the lead''s ruling (#3673), as the signer is the
    loser and only the operator sends execute. Draft written by the reader session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires OPERATOR_ROLE, recovers the order signer and requires it equal positionOwner; the operator sends, so an owner with real code cannot vouch (unfixed no-vouch)."
  claims: "ac358216ecfce27b1813e8d17b005a98433e0b0d9c418eb001ca523ffe015bbd"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: an operator sends execute and its fee account takes a cut of the position, so that side loses by a failure and calls the owner's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An operator sends execute and FEE_TAKER is paid (fee-paid, fee-events), so by the sender ruling the position owner's wallet can vouch first: covered."
  claims: "dc0537cf648b844801f804f67abab641bb16eb5596cc263ff239d4de3cc286ed"
related: []
---

## What happens

Position owners sign orders that an operator runs execute on their NFT positions. execute recovers the signer with ECDSA and requires it to equal the owner. The operator's fee account takes a cut of each run, so that side loses if the check fails and can call the owner's wallet first.

## Evidence

- [execute](https://etherscan.io/address/0x05ce1df115005e880f327f8d21b4177925713ae3#code) requires OPERATOR_ROLE, recovers the order signer and requires it to equal the position owner.
- [recover](https://etherscan.io/address/0x05ce1df115005e880f327f8d21b4177925713ae3#code) returns ECDSA.recover, which calls ecrecover.
- [execute](https://etherscan.io/address/0x05ce1df115005e880f327f8d21b4177925713ae3#code) returns the position to its owner after the run; the contract is initialized and not paused.

## Reviewer notes

### Mechanism

execute is restricted to OPERATOR_ROLE and whenNotPaused. It reads positionOwner = params.nfpm.ownerOf(params.tokenId), then _validateOrder recovers the user from the signed order through EIP712.recover, which calls ECDSA.recover (an ecrecover call), and requires the recovered address to equal positionOwner. _execute transfers the position in, adjusts or exits it, and transfers it back to positionOwner. The operator sends execute. It passes the fee rates in, each capped at 10%, and FEE_TAKER is paid them. With real code at the owner and no vouch, ecrecover returns no address and the call reverts, while the position stays in the owner's wallet; the operator then loses the fee, so it can call the owner's wallet first. cancelOrder checks the same signature against msg.sender. At the block the contract is initialized, not paused, and three position managers are whitelisted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch is on the path.
- Ruled out: A direct call by the owner: execute is onlyRole(OPERATOR_ROLE) and no other function runs an order.
- Ruled out: Owner funds locked: the position stays with the owner and execute returns it to positionOwner.
- Ruled out: State at the block: _initialized is true, paused is false, and three position managers are whitelisted.
- Fees (XATU): each of the 53 runs charged both a gas fee and a protocol fee.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: an operator sends execute and its fee account takes a cut of the position, so that side loses by a failure and calls the owner's wallet first.
