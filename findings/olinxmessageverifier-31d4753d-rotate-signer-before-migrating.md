---
id: olinxmessageverifier-31d4753d-rotate-signer-before-migrating
format: 2
title: Takers' locked payments stay locked if validators move to real code unreplaced
status: confirmed
severity: CRITICAL
justification: Anyone delivers the validators' signatures; the set changes only with a quorum of the same keys, who
  alone vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  name: OLinxMessageVerifier
  project: olinx
  code: verified
  code_url: https://etherscan.io/address/0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0#code
  copies: 5
  family: 890610ee4ce3d3e85aa7aeab3bf629b7
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
unfixed: third-party
action: Replace a validator key with a quorum-signed proposeValidators, then activateValidators, before its account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  file: OLinxMessageVerifier.sol
  line: 182
  has: address signer = ECDSA.recover(hash, signatures[i]);
  says: each signature is recovered with ECDSA, with no other branch for a signer that has code
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  file: OLinxMessageVerifier.sol
  line: 183
  has: require(memberOf[number][signer] && signer > previous, "SIGNER");
  says: the recovered address must be a member of the stored set, each counted once
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  file: OLinxMessageVerifier.sol
  line: 179
  has: require(signatures.length >= set.quorum && signatures.length <= set.size, "QUORUM");
  says: at least the set's quorum of signatures is required
  for:
  - evidence-1
  - what
- id: caller
  source: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  file: OLinxMessageVerifier.sol
  lines:
  - 89
  - 100
  has: require(msg.sender == exchange, "ONLY_EXCHANGE");
  says: 'guard: only the exchange may have a message verified and consumed, and the quorum check follows'
  for:
  - what
- id: propose
  source: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  file: OLinxMessageVerifier.sol
  lines:
  - 112
  - 123
  has: _quorum(setNumber, changeDigest(validators, quorum, grace), abi.decode(proof, (bytes[])));
  says: proposeValidators announces a new set only with signatures of a quorum of the current set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wait
  source: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  file: OLinxMessageVerifier.sol
  line: 126
  has: pendingAt = block.timestamp + changeDelay;
  says: an announced set waits changeDelay before it can be installed
  for:
  - evidence-2
- id: activate
  source: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  file: OLinxMessageVerifier.sol
  lines:
  - 142
  - 148
  has: _install(pendingSigners, pendingQuorum);
  says: activateValidators, open to anyone, installs the announced set once the wait is over
  for:
  - action
  - evidence-2
- id: install
  source: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  file: OLinxMessageVerifier.sol
  line: 159
  has: function _install(address[] memory validators, uint16 quorum) private {
  says: the function that writes a set is private; the constructor and activateValidators call it
  for:
  - what
- id: team
  source: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  file: OLinxMessageVerifier.sol
  line: 8
  has: a numbered set of OLinx validators signing EIP-712 exchange messages
  says: 'the verified source names the system whose validators sign here: OLinx'
  for:
  - project
- id: immut
  source: '0x45bdd9177536c53ba50905f908a8072bc67131ba'
  file: OLinxCrossRules.sol
  line: 47
  has: IOLinxTransport public immutable transport;
  says: 'the exchange''s verifier is an immutable: nothing replaces it there'
  for:
  - evidence-3
  - what
- id: deliver
  source: '0x45bdd9177536c53ba50905f908a8072bc67131ba'
  file: OLinxCrossRules.sol
  lines:
  - 314
  - 323
  has: transport.verifyAndConsume(m, proof);
  says: the exchange's deliver fills and settles only a message its verifier accepts
  for:
  - evidence-3
  - what
  - whose
- id: deliver-open
  source: '0x45bdd9177536c53ba50905f908a8072bc67131ba'
  file: OLinxCrossRules.sol
  line: 314
  has: function deliver(OLinxExchangeTypes.Message calldata m, bytes calldata proof) external nonReentrant {
  says: deliver has no caller check, so anyone, not the validators, submits their signatures
  for:
  - action
  - justification
  - what
- id: lock-open
  source: '0x45bdd9177536c53ba50905f908a8072bc67131ba'
  file: OLinxCrossRules.sol
  line: 302
  has: IOLinxVault(vault).open(id, LOCK, t.payToken, t.payAmount + fee, 0, address(0), 0);
  says: a taker's payment is locked in the vault with release time 0
  for:
  - what
  - whose
- id: settle-close
  source: '0x45bdd9177536c53ba50905f908a8072bc67131ba'
  file: OLinxCrossRules.sol
  lines:
  - 371
  - 393
  has: IOLinxVault(vault).close(m.takeId);
  says: the exchange ends a taker's lock in _settle, which only deliver reaches
  for:
  - what
- id: release
  source: '0x17613847cbbcc8eae96b3245a27a8f87d677b1dd'
  file: OLinxVault.sol
  line: 195
  has: e.releaseAt != 0 && block.timestamp >= e.releaseAt
  says: the vault lets a taker take a lock back only when it has a release time
  for:
  - what
- id: own
  source: '0x17613847cbbcc8eae96b3245a27a8f87d677b1dd'
  file: OLinxVault.sol
  line: 358
  has: require(e.version == msg.sender && e.open, "ENTRY");
  says: only the version that opened an entry (here the exchange) can pay it out or close it
  for:
  - what
- id: cancel
  source: '0x17613847cbbcc8eae96b3245a27a8f87d677b1dd'
  file: OLinxVault.sol
  line: 168
  has: require(e.open && e.kind == ORDER && orders.ownerOf(uint256(id)) == msg.sender, "NOT_CANCELLABLE");
  says: a maker's order is cancelled at the vault by its holder, without a message
  for:
  - notes
- id: gas-row
  replay: '0xcfa98c79ac682ae7f64351e6426216bbd846a9ac80e3217a1135cd108f2b33d9'
  run: eip8151
  ok: false
  says: 'the delivery fails under EIP-8151 with no account changed: the other row''s issue, not cited here'
  for:
  - notes
- id: exchange
  call: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  fn: exchange()(address)
  is: '0x45bdd9177536c53ba50905f908a8072bc67131ba'
  says: 'guard: the one exchange that may have messages verified here'
  for:
  - what
- id: transport
  call: '0x45bdd9177536c53ba50905f908a8072bc67131ba'
  fn: transport()(address)
  is: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  says: that exchange's verifier is this address
  for:
  - evidence-3
  - what
  - whose
- id: vault
  call: '0x45bdd9177536c53ba50905f908a8072bc67131ba'
  fn: vault()(address)
  is: '0x17613847cbbcc8eae96b3245a27a8f87d677b1dd'
  says: the vault that holds the payments locked through that exchange
  for:
  - what
- id: threshold
  call: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  fn: threshold()(uint256)
  is: 3
  says: 'guard: the current set''s quorum, three signatures'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signers
  call: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  fn: signers()(address[])
  is:
  - '0x009c3506d56ad307778f533b22f3fed5f4efab97'
  - '0x4d8ab3387aa2b6aabefe1730c79319c721d0a227'
  - '0x6e7c5ad6f662d711e94905a1dd406ed19592d04a'
  - '0xccce617ec300b8db25621db97a59f72e75a72cf5'
  says: 'guard: the current validator set, four keys'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delay
  call: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  fn: changeDelay()(uint256)
  is: 172800
  says: an announced set waits 172,800 seconds, two days
  for:
  - evidence-2
- id: pending
  call: '0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0'
  fn: pendingAt()(uint256)
  is: 0
  says: 'guard: no change of the validator set is waiting at the block'
  for:
  - notes
- id: used
  tx: '0xcfa98c79ac682ae7f64351e6426216bbd846a9ac80e3217a1135cd108f2b33d9'
  to: '0x45bdd9177536c53ba50905f908a8072bc67131ba'
  ok: true
  says: a delivery sent to the exchange, which this verifier checked, succeeded at block 26,432,555
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31d4753d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The OLinx message verifier for an exchange: deliveries need ECDSA signatures from 3 of its 4
    validators, whose set only a quorum can replace (two-day delay). Re-rated from LOW to INFORMATIONAL (PQ-17),
    a migration notice: if two validators move to real code unreplaced, deliveries stop and takers'' locked payments
    stay locked. All four validators have no code at the block. The refuter agreed after one read; no correction
    by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-4 ECDSA quorum (ecdsa, threshold, signers), quorum-only replacement (propose, install) and locked payments released only by delivery hold"
  claims: "795fd781dd244c4ed19e3b4f8cd310ed6a6ec6a1e8de1e8d8f80bd964f2e344f"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, member, propose, install and lock-open/release/settle-close settle it: takers' locks end only via deliver, and only a quorum of the same validator keys can replace the set"
  claims: "ca9bcafadca85a79450a66e2cc1b44c59946a48875d34e80c90255fd668ef9b9"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (proposeValidators), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "af667ceac3b5aa00b59a9244667143cae0d203f6b04cd58322f3fb17bf43213d"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and header facts re-ran ok: ecrecover-only three-of-four validator quorum, proposeValidators and activateValidators rotate the set, no admin; no other card covers it."
  claims: "af667ceac3b5aa00b59a9244667143cae0d203f6b04cd58322f3fb17bf43213d"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (proposeValidators, and the exchange holds this verifier as an immutable); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "fc627a25a075779367f137a18f6b7e6420b89034e286a539f8b13ddf3cb54414"
related: []
---

## What happens

This verifier passes messages that anyone delivers to one OLinx exchange when 3 of its 4 validators sign. A validator with real code stops counting; with two unreplaced, no quorum signs or replaces the set, and takers' locked payments stay locked. Warming does not help; only validators can vouch.

## Evidence

- [_quorum](https://etherscan.io/address/0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0#code) recovers each signature with ECDSA and requires a member of the stored validator set; three of the four must sign.
- [proposeValidators](https://etherscan.io/address/0x31d4753dec2a62d2c18ff4ae1d20ad039e3fc4c0#code) announces a new set only with the current quorum's signatures; activateValidators installs it after a two-day wait.
- The [exchange](https://etherscan.io/address/0x45bdd9177536c53ba50905f908a8072bc67131ba#code) has this verifier fixed in its code, and a [delivery](https://etherscan.io/tx/0xcfa98c79ac682ae7f64351e6426216bbd846a9ac80e3217a1135cd108f2b33d9) through it succeeded.

## Reviewer notes

### Mechanism

verifyAndConsume (OLinxMessageVerifier.sol, lines 89-102) is open to the immutable exchange alone. It checks the domain, the validator set (the current one, or the one before it until previousValidUntil), target, origin (the exchange's peer for that chain), action and payload, refuses a consumed id, then calls _quorum (lines 177-186): at least sets[number].quorum signatures, each recovered with ECDSA.recover, each a memberOf that set, in ascending order. checkApproval and setMinConfirmations use the same _quorum. The set changes in two steps: proposeValidators (lines 112-128) takes a quorum's signatures over the next set and starts changeDelay; activateValidators (lines 142-148), open to anyone, installs it within 14 days after the wait. _check keeps every set at four keys or more with a quorum above two thirds, so a key in a set of four is swapped, not dropped. The exchange (OLinxCrossRules) holds this verifier as an immutable (line 47) and deliver needs verifyAndConsume (line 319). A taker's lock is opened with release time 0 (line 302), which the vault's release refuses (OLinxVault.sol, line 195), so it ends in _settle (line 393), behind deliver. A maker's order is cancelled at the vault directly (line 168). At the block the set holds four keys with quorum 3, no change waits (pendingAt 0), and no admin exists: only those validators can replace keys.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a validator with real code: _quorum has none (lines 177-186), and ECDSA.recover ends in ecrecover (ECDSA.sol, line 157).
- Ruled out: another way to replace the set: only proposeValidators writes pendingSigners, only the constructor and activateValidators call _install; the source has no owner, admin or upgrade, and the tool read none.
- Ruled out: a rated issue for a signature others already relied on: the signatures are checked in the call that uses them, and a validator that migrates does no more than one that stops signing.
- Ruled out: the gas issue: the delivery 0xcfa98c79 fails when replayed under EIP-8151 with no account changed (check gas-row); it is this address's sender-gas-limits row. So its run with code at a signer is not cited. The source gives the recovery no fixed gas.
- Ruled out: a change of the set waiting at the block: pendingAt is 0 (check pending).
- Ruled out: other callers of checkApproval: none in the verified source of the exchange or of its vault's control contract; the scan counts 2 codes holding this address, the second not identified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: rewritten from re-run checks.
- 2026-12-18: #3445: kept with unfixed: third-party: takers lose; set changes need the same keys.
- 2026-12-25: INFORMATIONAL to HIGH (R4, the lead's reading).
- 2026-12-26: HIGH to CRITICAL by the owner's answer on R4.
