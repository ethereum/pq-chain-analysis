---
id: escrow-35b165e8-signed-shortcut-lost
format: 2
title: Escrow parties whose accounts take real code lose the early signed refund
status: confirmed
severity: INFORMATIONAL
justification: Only the early refund needs signatures; the timed refund and the hashlock claim are direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35b165e803ad0eea31719737be8522294f7f2509'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0x35b165e803ad0eea31719737be8522294f7f2509#code
  copies: 2
  family: 55d5b00b169d0e735efec67b36426bc9
  upgradeable: 'no'
value:
  usd: 115
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Settle open escrows before moving a sender or receiver account to real code, or use the timed refund after.
evidence_level: source
checks:
- id: instant
  source: '0x35b165e803ad0eea31719737be8522294f7f2509'
  file: contracts/Escrow.sol
  lines:
  - 418
  - 426
  has: address receiverSigner = ECDSA.recover(digest, receiverSignature);
  says: instantRefund recovers both signatures with ECDSA and compares them with the stored sender and receiver
  for:
  - action
  - evidence-1
  - justification
  - what
- id: release
  source: '0x35b165e803ad0eea31719737be8522294f7f2509'
  file: contracts/Escrow.sol
  lines:
  - 261
  - 278
  has: if (hashlock != sha256(abi.encodePacked(preimage))) {
  says: release pays the receiver, called directly by it with the preimage before the timelock
  for:
  - justification
  - what
- id: refund
  source: '0x35b165e803ad0eea31719737be8522294f7f2509'
  file: contracts/Escrow.sol
  lines:
  - 340
  - 360
  has: transfer(escrow.amount, asset, sender);
  says: refund pays the sender back, called directly by it after the timelock
  for:
  - action
  - justification
  - what
  - whose
- id: create
  source: '0x35b165e803ad0eea31719737be8522294f7f2509'
  file: contracts/Escrow.sol
  lines:
  - 146
  - 153
  has: payable(msg.sender),
  says: create records the caller as sender, the receiver, the timelock and the amount it deposits
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-35b165e8-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: instantRefund (lines 400-433) builds an EIP-712 digest over hashlock, sender and receiver, recovers
    senderSignature and receiverSignature with OpenZeppelin ECDSA.recover and requires each to equal the stored
    party, then refunds the sender. No ERC-1271 path exists. release (261-300) lets the receiver claim with the
    preimage before the timelock by msg.sender; refund (340-361) lets the sender take the escrow back by msg.sender
    once the timelock passed. So a party with real code loses only the early mutual refund; the sender still recovers
    funds after the deadline. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source confirms that instantRefund alone recovers both parties' ECDSA signatures (no ERC-1271), while release and the timed refund are direct msg.sender calls; PQ-19 migration notice at INFORMATIONAL with liveness impact fits, and every claim is backed by passing source checks."
  claims: "861c6421e90fb08e86f9a24740bf7a21fcb38684608ff1b62ee2220498356b1a"
related: []
---

## What happens

This escrow holds tokens or ETH between a sender and a receiver, locked by a hash and a deadline. An early refund needs ECDSA signatures from both parties; if either account takes real code, that path stops, while the receiver's claim and the sender's refund after the deadline stay direct calls.

## Evidence

- [instantRefund](https://etherscan.io/address/0x35b165e803ad0eea31719737be8522294f7f2509#code) recovers both parties' signatures with ECDSA and requires them to match the stored sender and receiver.

## Reviewer notes

### Mechanism

instantRefund (lines 400-433) builds an EIP-712 digest over hashlock, sender and receiver, recovers senderSignature and receiverSignature with OpenZeppelin ECDSA.recover and requires each to equal the stored party, then refunds the sender. No ERC-1271 path exists. release (261-300) lets the receiver claim with the preimage before the timelock by msg.sender; refund (340-361) lets the sender take the escrow back by msg.sender once the timelock passed. So a party with real code loses only the early mutual refund; the sender still recovers funds after the deadline.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: instantRefund calls only ECDSA.recover (lines 418-426).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin with all gas.
- Ruled out: a rated signature recheck: the sender can already get the funds back after the timelock without the receiver's signature (refund, lines 340-361).
- Ruled out: upgradeability: the contract has no proxy or admin (scaffold facts).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
