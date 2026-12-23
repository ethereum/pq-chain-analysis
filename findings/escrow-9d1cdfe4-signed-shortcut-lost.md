---
id: escrow-9d1cdfe4-signed-shortcut-lost
format: 2
title: Escrow senders lose the early refund if the receiver's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the receiver can vouch for its signature, so the sender waits; the timed refund pays standard-bool
  tokens.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 98
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
unfixed: third-party
action: Send instantRefund before the receiver's account takes real code; later, refund pays only tokens that return
  the standard bool.
evidence_level: source
checks:
- id: instant-refund
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 412
  has: address senderSigner = ECDSA.recover(digest, senderSignature);
  says: instantRefund recovers the sender's signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender-match
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 413
  has: if (senderSigner != sender) {
  says: the recovered address must equal the escrow's stored sender
  for:
  - evidence-1
  - justification
  - what
- id: receiver-match
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 418
  has: if (receiverSigner != escrow.receiver) {
  says: the receiver's recovered address must equal the stored receiver
  for:
  - evidence-1
  - justification
  - what
- id: instant-pays
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 426
  has: transfer(escrow.amount, escrow.asset, sender);
  says: instantRefund pays the escrowed amount back to the sender
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a party with code is never asked its account
  for:
  - what
- id: receiver-set-once
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 213
  has: escrows[hashlock] = EscrowData(
  says: createWithCommissions is the other place an escrow's parties are written; create writes them at line 146
  for:
  - notes
- id: escrowed-funds
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  lines:
  - 146
  - 147
  has: escrows[hashlock] = EscrowData( payable(msg.sender),
  says: create records the caller as the escrow's sender
  for:
  - what
  - whose
- id: create-pulls
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  lines:
  - 167
  - 171
  has: msg.sender, address(this), adjustedAmount
  says: create pulls the escrowed tokens from the creator's own balance
  for:
  - what
  - whose
- id: refund-fn
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 337
  has: function refund(bytes32 hashlock) external nonReentrant {
  says: refund is a direct call that takes no signature
  for:
  - evidence-2
  - justification
  - what
- id: refund-timelock
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 343
  has: if (timelock > block.number) {
  says: refund pays out only once the escrow's timelock has passed
  for:
  - action
  - what
- id: refund-pays
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 354
  has: transfer(escrow.amount, asset, sender);
  says: refund returns the escrowed amount to the stored sender
  for:
  - evidence-2
  - what
  - whose
- id: release-fn
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 261
  has: function release(bytes32 hashlock, bytes32 preimage) external nonReentrant {
  says: release is a direct call that takes no signature
  for:
  - evidence-2
  - what
- id: release-preimage
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 273
  has: if (hashlock != sha256(abi.encodePacked(preimage))) {
  says: release succeeds once the preimage hashes to the escrow's hashlock
  for:
  - what
- id: release-pays
  source: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  file: Escrow.sol
  line: 296
  has: transfer(remainder, asset, receiver);
  says: release pays the remainder to the stored receiver
  for:
  - evidence-2
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  is: 73780001
  says: the escrow held 73.78 USDC at the block
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  is: 24190574
  says: the escrow also held 24.19 USDT at the block
  for:
  - notes
- id: usdt-empty-return
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  is: 0x
  says: USDT's transfer succeeds but returns no returndata at the block; USDC returns the standard 32-byte true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refund-reverts-a
  call: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  data: '0x7249fbb6a3ee3c240f40427ca410d7cf0f9cc76f530456e131e4e442f2326649b7e5168f'
  reverts: true
  says: refund on the live, past-timelock USDT escrow reverts with empty data at the block
  for:
  - evidence-2
  - what
- id: refund-reverts-b
  call: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  data: '0x7249fbb6bc060d83b7f2f8c580959d1bf1c973b1a098620edbe074b62a0c5beb930abcbd'
  reverts: true
  says: refund on the second USDT escrow reverts the same way
  for:
  - notes
- id: refund-reverts-c
  call: '0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea'
  data: '0x7249fbb651e98cc3f38a346ec414e63b0707739662127293e630734b76b67283e807e2d1'
  reverts: true
  says: refund on the third USDT escrow reverts the same way
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d1cdfe4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: refund does not pay the sender for USDT escrows - it reverts with empty data on the escrow''s
    three USDT escrows, whose timelocks passed about 1.7 million blocks ago; say the direct path pays only tokens
    that return the standard bool; what-1 and evidence-2: instantRefund does not return the held funds for USDT
    escrows either, since it pays through the same helper; of the $98 held, the 24.19 USDT (15.74 of it in those
    three escrows) has no exit at all; justification: ''the timed refund stil (the card was edited after this answer)'
- who: reader-41, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An escrow for token swaps: instantRefund returns the held funds early when both parties sign over
    EIP-712 (both ECDSA, no ERC-1271 fallback), so a party whose account takes real code loses the early exit until
    the code is gone; an EIP-7702 delegation still verifies. At the block it holds 73.78 USDC plus 24.19 USDT, with
    no owner, pause or upgrade path. The refuter''s objection corrected the card''s fallback claim: all payout paths
    route through one transfer helper that requires the token''s standard 32-byte return, USDT''s transfer returns
    nothing, and the three live, past-timelock USDT escrows (3.5, 6.12 and 6.12 USDT) revert on refund at the block
    (my read reproduces the empty revert), so the card now scopes refund, release and instantRefund to standard-bool
    tokens and the justification and action name the USDT exception; the USDT lock predates any migration and is
    left for the lead to route, since it is a classical transfer-return defect and fits no PQ pattern. The row''s
    old LOW severity became INFORMATIONAL under the migration-notice rubric; the 13-calls-in-90-days figure is the
    study''s table only and stays unre-runnable.'
- who: "reader-41"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks re-run at the block pass: instantRefund recovers both parties with no ERC-1271 selector anywhere in the code, refund and release take no signature, and the three live USDT escrows' refunds revert, as the card says."
  claims: "90c13fa21089d6afdbae2acc5dd81ca14c24a15d96cbfab1ea5df0c07ab8af3e"
- who: "skylenet:T-01a29f53-7e13-7620-a29b-eccc64596a0a, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: instantRefund needs the stored receiver's ECDSA signature (line 418) and pays the sender (426); only create paths write the receiver (146, 213), so the sender can't get a vouch: third-party"
  claims: "2c88ad6caac10f77b22b730e0740498cd8d02eed26700dbaeec9706d543ff713"
related: []
---

## What happens

The escrow holds swap funds; instantRefund returns them early on both parties' signatures. If the receiver's account takes real code, the sender loses this exit and cannot make the receiver vouch. Refund and release need no signature and pay standard-bool tokens; USDT reverts.

## Evidence

- [instantRefund](https://etherscan.io/address/0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea#code) recovers each signature with ECDSA and requires it to equal the stored sender and receiver.
- [refund and release](https://etherscan.io/address/0x9d1cdfe4224bf0b3b8e72f3da605e2a351b84fea#code) pay the sender back after the timelock and the receiver on the preimage for tokens that return the standard bool; neither takes a signature, and for USDT every payout reverts.

## Reviewer notes

### Mechanism

instantRefund (Escrow.sol, lines 394-427) hashes an EIP-712 InstantRefund message over the escrow's hashlock, sender and receiver, recovers the sender's signature with ECDSA (line 412) and requires it to equal the stored sender (lines 413-415), then recovers the receiver's signature and requires it to equal the stored receiver (lines 417-420). It marks the escrow Refunded and pays the whole amount to the sender (lines 422-426); it has no timelock check, so it is the early exit beside refund's gated one. Under EIP-8151 the precompile returns nothing for an account that holds real code, the library reverts on the empty recovery (ECDSA.sol, lines 149-150 and 172-173), and the call fails whenever either party's account has real code; an EIP-7702 delegation still recovers. The same exit needs no signature otherwise: refund (lines 337-355) pays the sender once the timelock has passed, and release (lines 261-297) pays the receiver on the sha256 preimage before it. The code has no owner, pause or upgrade path. Under the amended text a sender with real code sends instantRefund and vouches for itself. Only the receiver's own code can vouch for the receiver's signature; the sender, who loses the early refund, can warm that address, which changes the price alone, but not make the code run, and only create and createWithCommissions write the receiver (146, 213): third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a party with code: both recoveries compare directly with the stored sender and receiver (lines 413 and 418), and the isValidSignature selector is absent from the code.
- Ruled out: A second signed function: only instantRefund recovers a signature; create, topUp, refund, release and the commission claims act on the caller, the preimage or the timelock.
- Ruled out: A rated rechecked-signature case: both signatures are checked in the same call that pays out, not a signature another party holds and acts on first.
- Ruled out: A fixed gas amount on the recovery: the call is the compiler's ecrecover with no gas constant, and the study's scan records none for this code.
- Ruled out: A closed or paused path: the source has no owner, pause or upgrade function, so nothing can disable instantRefund.
- Ruled out: An unused contract: the study's table counts 13 calls in the 90 days to block 26,207,450, and the address held 73.78 USDC and 24.19 USDT at the block.
- Ruled out: Money other than users': the balance is escrow money that create pulled from its sender and that refund and release return to the escrow's parties; any unclaimed commission share is paid from the same escrow by the same direct paths.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: read against the amended EIP-8151 and moved back from fixed/: the receiver's vouch is not the sender's to give (#4623).
