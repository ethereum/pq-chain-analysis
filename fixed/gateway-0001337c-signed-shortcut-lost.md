---
id: gateway-0001337c-signed-shortcut-lost
format: 2
title: Order owners whose accounts take real code lose off-chain signing
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain signed path stops, and only for an owner whose account takes real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  name: Gateway
  label: 'deployed by Opcode: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 232
impact: liveness
action: Tell order owners to pre-sign their orders with setPreSignature, or use an ERC-1271 account, before moving
  an account to real code.
evidence_level: source
checks:
- id: settle-fn
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  line: 408
  has: function settle(OrderLib.Trade[] calldata trades, Module calldata mid)
  says: settle is the entry that verifies and fills signed orders
  for:
  - what
- id: only-solver
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  line: 246
  has: if (!solverList.isSolver(msg.sender)) {
  says: only an allow-listed solver may call settle
  for:
  - what
- id: recover
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  line: 576
  has: function recoverOwner(bytes32 orderDigest, bytes calldata signature) private view returns (address owner)
  says: recoverOwner derives the order owner from the signature
  for:
  - evidence-1
- id: recover-call
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  line: 496
  has: address owner = recoverOwner(digest, trade.signature);
  says: _verify calls recoverOwner for each trade
  for:
  - what
- id: ecdsa
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  line: 640
  has: signer = ecrecover(digest, v, r, s);
  says: schemes 0 and 1 recover the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  lines:
  - 641
  - 643
  has: revert InvalidSignature();
  says: a recovery that returns the zero address is refused
  for:
  - evidence-1
  - justification
  - what
- id: scheme2
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  line: 597
  has: IERC1271(owner).isValidSignature(orderDigest, payload[20:])
  says: scheme 2 asks the owner contract through ERC-1271
  for:
  - action
  - what
- id: presign
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  line: 332
  has: function setPreSignature(bytes32 orderDigest, bool signed) external {
  says: setPreSignature is a direct call that authorises an order
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presign-slot
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  line: 336
  has: preSignatures[fillKey(orderDigest, msg.sender)] = signed;
  says: it records the pre-signature for the caller
  for:
  - evidence-2
  - what
- id: scheme3
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  line: 611
  has: if (!preSignatures[fillKey(orderDigest, owner)]) {
  says: scheme 3 accepts a pre-signed order without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: invalidate
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  line: 320
  has: function invalidateOrder(bytes32 orderDigest) external {
  says: an order owner can cancel an order by a direct call
  for:
  - notes
- id: pull
  source: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  file: src/Gateway.sol
  lines:
  - 544
  - 545
  has: verified[i].sellToken, verified[i].owner, address(executor), verified[i].executedSellAmount
  says: a settle pulls the order owner's sell tokens into the Executor
  for:
  - what
- id: settle-tx
  tx: '0x89a3bde391b008204f774b1e6a847309c02af52d00469e1f36b12a3210337475'
  to: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  ok: true
  says: a real settle of this Gateway succeeded at block 26,356,992
  for:
  - evidence-3
  - what
- id: trade
  logs: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  topic: '0x207bdd4bc09afcc562d729418fb78ff66daae1d18623e0f5d2ebdcb009103971'
  from: 26356992
  to: 26356992
  count: 1
  has: '0x000000000000000000000000e7fefc0f713a5d7f02cc41977a5e0d69dbe7ba22'
  says: the settle emitted a Trade whose owner is the signer the replay recovered
  for:
  - evidence-3
- id: solver-list
  call: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  fn: solverList()(address)
  is: '0x61ad6d3d8b97b9afa9cf48c4520b0c35a02a4596'
  says: the Gateway reads its solver allow-list from that contract
  for:
  - notes
- id: solver-live
  call: '0x61ad6d3d8b97b9afa9cf48c4520b0c35a02a4596'
  fn: isSolver(address)(bool)
  args:
  - '0x179754677f16963c7cbbea7f18430d8e12a9cc69'
  is: true
  says: the caller of that settle is still an allow-listed solver at the block
  for:
  - notes
- id: not-presigned
  call: '0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4'
  fn: preSigned(bytes32,address)(bool)
  args:
  - '0x93b9f77e25045c27561daaa931c37e0f89981575c0e769f551528363335b39fe'
  - '0xe7fefc0f713a5d7f02cc41977a5e0d69dbe7ba22'
  is: false
  says: the order that settle filled was not pre-signed
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0001337c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence_level: the card cites replay runs of tx 0x89a3... (replay-code in evidence-3 and what-2,
    replay-delegated in what-2), so the level should be executed, not source (AUTHOR.md: executed is a replay or
    a simulation that shows it; the same objection was accepted on row 7702-own-key-only|0x8b768a89...).; replay
    record: that transaction is not in studies/eip-8151-impact/results/replays.tsv, the study''s published record,
    while the study README says a cited transaction''s runs are in it and the r (the card was edited after this
    answer)'
- who: reader-63, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: the Gateway settles orders users sign off chain with ECDSA; recoverOwner (Gateway.sol
    576) sends schemes 0 and 1 to ecdsaRecover (625), which calls ecrecover (640) and reverts InvalidSignature when
    it returns zero, so an order owner whose account takes real code loses that path; an EIP-7702 delegation keeps
    working. A direct setPreSignature (332-337) writes the caller''s pre-signature and scheme 3 accepts it with
    no signature, and scheme 2 asks the owner''s account through ERC-1271, so nothing is locked. The settle path
    is live: onlySolver, the caller 0x1797... is allow-listed at the block, and 232 calls in 90 days. The code is
    verified, so the card is confirmed on source evidence. The refuter disagreed on three points and I resolved
    all three: the card no longer cites any replay run (transaction 0x89a3... is not in the published results/replays.tsv),
    so its evidence level stays source and the ''with real code it reverts'' sentence is dropped; evidence-2 now
    says only that the settle took an ECDSA-signed order at block 26,356,992, which the transaction and Trade log
    checks back; and the reader-facing sentence now says its ECDSA orders, so it does not read as if no order could
    be filled. The EIP-8151 zero-recovery reading rests on the source''s zero check, not on a replay.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: recoverOwner sends schemes 0 and 1 to ecdsaRecover, which calls ecrecover and reverts InvalidSignature on a zero result (Gateway.sol 576, 625, 640-643); scheme 2 asks the owner's account through ERC-1271; scheme 3 accepts a pre-signature set by setPreSignature for msg.sender; the settle path is live with an allow-listed solver, and the cited transaction took an ECDSA-signed order at block 26,356,992."
  claims: "1b727e93271830035a38f0e5b04a4d729adb0ceecf912855b6828dd211120b8c"
related: []
---

## What happens

The Gateway settles orders users sign with ECDSA and pulls the owner's tokens. An owner whose account takes real code loses that path for its ECDSA orders; an EIP-7702 delegation keeps working. A direct setPreSignature call authorises the order, and ERC-1271 works for an owner contract.

## Evidence

- [recoverOwner](https://etherscan.io/address/0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4#code) recovers scheme 0 and 1 order signatures with ecrecover and reverts when it returns no address.
- [setPreSignature](https://etherscan.io/address/0x0001337c0dee3eec8acaf93959e7e1f655cd8cc4#code) sets the caller's pre-signature for an order digest; settle accepts it for scheme 3 with no signature.
- [settle](https://etherscan.io/tx/0x89a3bde391b008204f774b1e6a847309c02af52d00469e1f36b12a3210337475) took an order signed with ECDSA at block 26,356,992.

## Reviewer notes

### Mechanism

settle (Gateway.sol lines 408-418) runs _verify, which hashes each order and calls recoverOwner (line 576) on the signature. Scheme 0 (line 584) and scheme 1 (line 587) call ecdsaRecover (line 625), which calls ecrecover (line 640) and reverts InvalidSignature when it returns the zero address (lines 641-643). Scheme 2 (lines 588-599) reads the owner from the payload and asks IERC1271(owner).isValidSignature. Scheme 3 (lines 600-613) reads the owner from the payload and accepts it when preSignatures[fillKey(digest, owner)] is set; setPreSignature (lines 332-337) writes that slot for msg.sender. _pull (lines 542-548) moves the order owner's sell tokens to the Executor only inside a verified settle, and settle runs _verify before any module (line 414),. The cited transaction 0x89a3bde3 calls this Gateway's settle directly with a scheme-0 signature by 0xe7fefc0f, an account whose code is a 7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: scheme 2 asks the owner's account (lines 588-599). It is the alternative, not a loss.
- Ruled out: A signature rechecked after another party relied on it: the order's signature is checked in the same call that settles it, and the owner can cancel an order by a direct invalidateOrder call (line 320) without migrating.
- Ruled out: A failure on activation day or on a gas limit: the recovery forwards all gas and no gas constant is recorded on it.
- Ruled out: A replay that fails elsewhere: the transaction calls this Gateway's settle directly, settle runs _verify before any module, and the Trade event names the recovered signer as the order owner.
- Ruled out: An unused implementation or a proxy: this address is the Gateway itself, it is not behind a proxy, and 232 transactions called it in the 90 days to the block.
- Ruled out: Copies: no other address runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
