---
id: bridgeassiste-01af5d9f-entry-by-own-signature-only
format: 2
title: Dormant bridge users lose token collection if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner sends collect, so a user whose account takes real code cannot vouch; the owner has
  been idle since 2022.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01af5d9f6a606a22f1becd36f3ef3336d776020d'
  name: BridgeAssistE
  code: verified
  code_url: https://etherscan.io/address/0x01af5d9f6a606a22f1becd36f3ef3336d776020d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xedd0b05c567b5cceee2fc151dc5616a9217677bd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users the bridge is dormant (owner idle since 2022) and the contract cannot change; a new deployment
  must accept contract signatures.
evidence_level: source
checks:
- id: collect
  source: '0x01af5d9f6a606a22f1becd36f3ef3336d776020d'
  file: Bridge ETH controller.sol
  lines:
  - 70
  - 72
  has: function collect(address _sender, uint256 _amount, uint256 _nonce, bytes32 sigR, bytes32 sigS, uint8 sigV
    ) external restricted returns (bool success) {
  says: collect is restricted and calls verify
  for:
  - evidence-1
  - evidence-3
  - what
- id: restricted
  source: '0x01af5d9f6a606a22f1becd36f3ef3336d776020d'
  file: Bridge ETH controller.sol
  lines:
  - 49
  - 51
  has: require(msg.sender == owner, "This function is restricted to owner");
  says: only the owner can call collect
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: verify
  source: '0x01af5d9f6a606a22f1becd36f3ef3336d776020d'
  file: Bridge ETH controller.sol
  lines:
  - 95
  - 98
  has: return signer == ecrecover(hashBridge(_amount, _nonce), sigV, sigR, sigS);
  says: verify compares the signer with ecrecover
  for:
  - evidence-1
  - evidence-2
  - what
- id: cmp
  source: '0x01af5d9f6a606a22f1becd36f3ef3336d776020d'
  file: Bridge ETH controller.sol
  line: 97
  has: return signer == ecrecover(hashBridge(_amount, _nonce), sigV, sigR, sigS);
  says: the recovered signer must equal the sender named in the call
  for:
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x01af5d9f6a606a22f1becd36f3ef3336d776020d'
  file: Bridge ETH controller.sol
  line: 72
  has: require(TKN.transferFrom(_sender, address(this), _amount), "transferFrom() failure. Make sure that your balance
    is not lower than the allowance you set");
  says: collect pulls the user's tokens by transferFrom
  for:
  - evidence-3
  - what
- id: owner
  call: '0x01af5d9f6a606a22f1becd36f3ef3336d776020d'
  fn: owner()(address)
  is: '0xeDD0b05c567b5cCeee2fc151dc5616A9217677Bd'
  says: the owner that collect restricts to is 0xedd0...77bd
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xedd0b05c567b5cceee2fc151dc5616a9217677bd'
  is: empty
  says: the owner is an EOA with no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0xedd0b05c567b5cceee2fc151dc5616a9217677bd'
  is: 227
  says: the owner's transaction count is 227 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce-before
  nonce: '0xedd0b05c567b5cceee2fc151dc5616a9217677bd'
  is: 226
  at: 15755746
  says: the owner's nonce was 226 before block 15,755,747
  for:
  - action
  - evidence-3
- id: transfer-owner
  source: '0x01af5d9f6a606a22f1becd36f3ef3336d776020d'
  file: Bridge ETH controller.sol
  line: 84
  has: function transferOwnership(address _newOwner) external restricted {
  says: transferOwnership is restricted to the owner
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01af5d9f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 / the card: the bridge is dormant and the card does not say so: the owner, the only sender
    of collect, has sent no transaction since block 15,755,747 (2022-10-15); its nonce is 226 at block 15,755,746
    and 227 at block 15,755,747 and at block 26,438,999. What happens and the action must state the dormancy (a
    live owner key could restart it), as the other BridgeAssistE cards do.; justification / unfixed / evidence:
    no check reads the owner: add owner() = 0xedd0b05c567b5cceee2fc151dc5616a921 (the card was edited after this
    answer)'
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeAssistE, verified source: a user signs a bridge message; collect is restricted to the owner,
    recovers the user with ecrecover and requires it to equal _sender, then pulls tokens by transferFrom. The owner
    0xeDD0b05c567b5cCeee2fc151dc5616A9217677Bd is an EOA with no code whose nonce has been 227 since block 15,755,747
    (2022-10-15), and transferOwnership is restricted to it with no upgrade function: the bridge is dormant and
    cannot change. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: only the owner sends collect, so a user
    whose account takes real code cannot vouch. Refuter objected that the card must state the dormancy and back
    the owner and sender claims with checks; reader agreed and added owner, owner-code, owner-nonce, owner-nonce-before
    and transfer-owner checks and rewrote title, what, evidence-3, justification, action, mechanism and ruled_out.
    Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collect is owner-restricted and requires ecrecover to equal _sender; the owner is an EOA idle since block 15,755,747 so the bridge is dormant; checks pass."
  claims: "d2aff7689e0a08d065afe155c6029599d359317aa7d6eb9aeff6f408b7b785b4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner sends the call and is paid nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "a864e333598a08468e9de17fd44cb5fd8dd0aad9e09995a001f643f6645e7c56"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: restricted shows only the owner calls collect and the owner is paid nothing on it, so a user cannot vouch: no-vouch holds"
  claims: "a864e333598a08468e9de17fd44cb5fd8dd0aad9e09995a001f643f6645e7c56"
related: []
---

## What happens

A user signs a bridge message that the owner submits through collect. collect is restricted, and verify recovers the user with ecrecover and requires it to equal the sender. A user with real code cannot vouch, so the collection stops; the bridge is dormant and the contract cannot change.

## Evidence

- [collect](https://etherscan.io/address/0x01af5d9f6a606a22f1becd36f3ef3336d776020d#code) is restricted to the owner and requires verify on the signature.
- [verify](https://etherscan.io/address/0x01af5d9f6a606a22f1becd36f3ef3336d776020d#code) returns signer == ecrecover(hashBridge(amount, nonce), v, r, s).
- [collect](https://etherscan.io/address/0x01af5d9f6a606a22f1becd36f3ef3336d776020d#code) pulls the user's tokens by transferFrom; the owner has been idle since block 15,755,747.

## Reviewer notes

### Mechanism

collect carries the restricted modifier, which requires msg.sender == owner. It calls verify(_sender, _amount, _nonce, sigR, sigS, sigV), which requires _nonce == nonces[signer] and returns signer == ecrecover(hashBridge(_amount, _nonce), sigV, sigR, sigS). On passing it transfers _amount from _sender to the contract by transferFrom and increments nonces[_sender]. Only the owner can send collect. The tokens go to the bridge contract and the owner is paid nothing by the call, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The owner is 0xeDD0b05c567b5cCeee2fc151dc5616A9217677Bd, an EOA with no code whose transaction count has been 227 since block 15,755,747 (2022-10-15): the bridge is dormant. transferOwnership is restricted to the owner and there is no upgrade function, so the contract cannot change while the owner is idle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: verify calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call by the user: collect is restricted to the owner.
- Ruled out: Tokens stay in the user's wallet under allowance and move only when collect passes.
- Ruled out: State at the block: the next nonce nonces[signer] is accepted.
- Ruled out: The bridge is dormant: owner 0xeDD0b05c567b5cCeee2fc151dc5616A9217677Bd is an EOA with no code and its nonce has not changed since block 15,755,747 (2022-10-15); transferOwnership is restricted to that owner and there is no upgrade function.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's sender ruling of 2026-12-23: the owner sends the call and is paid nothing, so it stays no-vouch.
