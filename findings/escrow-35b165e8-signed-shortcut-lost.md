---
id: escrow-35b165e8-signed-shortcut-lost
format: 2
title: Escrow senders lose the early refund if the receiver's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the receiver can vouch for its signature; the sender waits for the timed refund, the receiver still claims.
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
unfixed: third-party
action: Settle open escrows before the receiver's account takes real code; after that, the sender takes the timed refund.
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
- id: parties-commissions
  source: '0x35b165e803ad0eea31719737be8522294f7f2509'
  file: contracts/Escrow.sol
  line: 213
  has: escrows[hashlock] = EscrowData(
  says: createWithCommissions is the only other place an escrow's parties are written; create writes them at line 146
  for:
  - notes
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
- who: "skylenet:T-01a29f53-7e13-7620-a29b-eccc64596a0a, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: instantRefund (418-426) needs the stored receiver's ECDSA signature and refunds the sender; only create paths write the receiver (146, 213): the sender can't get a vouch, third-party"
  claims: "d78aa5bb060f8100b033ff064031cfd530083a3c37811b7f7aaf436ea5ed119d"
related: []
---

## What happens

This escrow holds tokens or ETH between a sender and a receiver, locked by a hash and a deadline. An early refund needs both parties' ECDSA signatures. If the receiver's account takes real code, the sender loses it and cannot make the receiver vouch; the claim and the timed refund stay direct.

## Evidence

- [instantRefund](https://etherscan.io/address/0x35b165e803ad0eea31719737be8522294f7f2509#code) recovers both parties' signatures with ECDSA and requires them to match the stored sender and receiver.

## Reviewer notes

### Mechanism

instantRefund (lines 400-433) builds an EIP-712 digest over hashlock, sender and receiver, recovers senderSignature and receiverSignature with OpenZeppelin ECDSA.recover and requires each to equal the stored party, then refunds the sender. No ERC-1271 path exists. release (261-300) lets the receiver claim with the preimage before the timelock by msg.sender; refund (340-361) lets the sender take the escrow back by msg.sender once the timelock passed. So a party with real code loses only the early mutual refund; the sender still recovers funds after the deadline. Under the amended text a sender with real code can send instantRefund and vouch for its own signature. The receiver's signature counts only when the receiver's own code vouches; the sender, who loses the early refund, can warm the receiver's address, which changes the price alone, but cannot make that code run, and nothing replaces the stored receiver, which only create and createWithCommissions write (lines 146 and 213): third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: instantRefund calls only ECDSA.recover (lines 418-426).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin with all gas.
- Ruled out: a rated signature recheck: the sender can already get the funds back after the timelock without the receiver's signature (refund, lines 340-361).
- Ruled out: coverage by the amended text: it covers the sender's own signature, since the sender can send the call; the receiver gains nothing from the refund and is the only one who can vouch for its signature.
- Ruled out: upgradeability: the contract has no proxy or admin (scaffold facts).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: read against the amended EIP-8151 and moved back from fixed/: the receiver's vouch is not the sender's to give (#4623).
