---
id: ubets-7ce60454-fixed-gas-recovery
format: 2
title: UBets games can never draw a winner once EIP-8151 is live
status: confirmed
severity: CRITICAL
justification: Every random draw fails under the new price and the code cannot change; only the owner's refund returns
  the bets.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  name: UBets
  code: verified
  code_url: https://etherscan.io/address/0x7ce60454cbc942a9003a7774f79949c05bb6d364#code
  copies: 1
  upgradeable: 'no'
  admin: '0x50ecd6ca55fd7b0770f2661d8bdbfea3c31a038a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this game before EIP-8151 activates and refund any open game with refundGame; its code cannot be
  changed.
evidence_level: source
checks:
- id: fixed-gas
  bytecode: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  has: 6001610bb8f1
  says: the deployed code calls the precompile at 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: src-gas
  source: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  file: UBets.sol
  line: 1181
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the precompile 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: src-verify
  source: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  file: UBets.sol
  line: 1126
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) return false;
  says: the random proof is valid only if the session key's signature recovers
  for:
  - what
- id: src-callback
  source: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  file: UBets.sol
  lines:
  - 1303
  - 1320
  has: require(oraclize_randomDS_proofVerify__returnCode(id, res, proof) == 0, "No proof random number");
  says: __callback requires a verified proof before it finishes the game
  for:
  - evidence-2
  - what
- id: cb-sender
  call: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - x
  - '0x00'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Permission denied
  says: a sender other than the oracle's callback address is refused
  for:
  - evidence-2
- id: oar
  bytecode: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code uses Oraclize's mainnet address resolver
  for:
  - evidence-2
- id: no-proxy
  storage: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: refund
  source: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  file: UBets.sol
  lines:
  - 1452
  - 1463
  has: game.players[i].send(game.bet);
  says: the owner's refundGame returns each player's bet after 1,000 blocks
  for:
  - action
  - justification
  - whose
- id: owner-eoa
  call: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  fn: owner()(address)
  is: '0x50ecd6ca55fd7b0770f2661d8bdbfea3c31a038a'
  says: the owner who can refund is this account
  for:
  - action
- id: nonce-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: Oraclize's first callback sender has sent nothing more by the block
  for:
  - what
- id: nonce-a-12
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: nonce-b-13
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count in August 2021
  for:
  - what
- id: nonce-b-14
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: nonce-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'unchanged at the block: nothing sent since January 2022'
  for:
  - what
- id: adminslot
  storage: '0x7ce60454cbc942a9003a7774f79949c05bb6d364'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-7ce60454, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: UBets (verified): the Oraclize random-number proof''s recovery gets a fixed 3,000 gas, with no
    update path; under EIP-8151 no game can draw a winner (the owner''s refundGame only returns bets, a different
    act). Re-rated MEDIUM -> CRITICAL PQ-14. Holds 0 ETH, no transactions in 90 days; the oracle''s known senders
    are silent since January 2022, but the connector''s admin can add a sender back. Candidate: the #662 family
    question (reader added it; the author had filed it confirmed). Refuter agreed.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover's call(3000,1,...) (UBets.sol:1181, in bytecode) gates __callback's proof; no proxy, upgrade or gas setter; refundGame owner-only, as stated"
  claims: "293a5b858efa0c772b75f34403c5fcc20a5ea66dfa6d2d6b03e61e3550265799"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: src-gas (UBets.sol:1181) and fixed-gas re-run: call(3000, 1, ...) gates __callback's proof and is the only path that finishes a game; no proxy slot, upgradeTo or gas setter exists"
  claims: "b69300ab8db85553194b9fade039f994c5a572b5510e65320402aee17a7808e5"
related: []
---

## What happens

UBets draws winners from an Oraclize random number whose proof it checks with a fixed 3,000 gas recovery. Under EIP-8151 the check always fails, so no game can finish. Oraclize's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x7ce60454cbc942a9003a7774f79949c05bb6d364#code) calls the precompile with 3,000 gas; the deployed code holds the same call.
- [__callback](https://etherscan.io/address/0x7ce60454cbc942a9003a7774f79949c05bb6d364#code) finishes a game only when the proof verifies, and only the oracle's sender may call it.

## Reviewer notes

### Mechanism

newGame/joinGame fill a game, then _playGame asks Oraclize for a random number (line 1365). __callback (lines 1303-1320) requires the oracle's callback sender and a valid Ledger proof, then calls _finishGame. The proof check verifies the session-key signature with verifySig (line 1126), which recovers through safer_ecrecover: call(3000, 1, ...) at line 1181 (bytecode 6001610bb8f1). Under EIP-8151 a recovery costs more than 3,000 gas, the call fails, verifySig compares the stale input buffer against the key and returns false, so __callback reverts and the game never finishes. refundGame (owner only, lines 1452-1463) returns each bet once 1,000 blocks have passed. No proxy slot, no upgrade function, no setter for the 3,000 gas: the amount is fixed. At the block the contract holds 0 ETH, games 0 and 1 are finished and game 2 does not exist; the owner is an externally owned account (nonce 2).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the 3,000 is a literal in safer_ecrecover; no proxy slot, no upgradeTo; setOraclizeGasLimit changes only the oracle's callback gas.
- Ruled out: an inverted require: __callback requires returnCode == 0, which is what a valid proof returns (lines 1072-1079), so a valid proof passes today.
- Ruled out: a second path that finishes a game: _finishGame is called only from __callback; refundGame returns bets but draws no winner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: confirmed at block 26,438,999 for #884: call(3000, 1, ...) (UBets.sol:1181, bytes 6001610bb8f1 in the deployed code) gates __callback's proof and is the only path that finishes a game; the EIP-1967 implementation and admin slots are zero, no upgradeTo, and refundGame returns bets without drawing a winner, so the card's reading holds.
