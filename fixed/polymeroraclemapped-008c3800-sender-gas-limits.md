---
id: polymeroraclemapped-008c3800-sender-gas-limits
format: 2
title: Polymer oracle relays may run out of gas once signature checks cost more
status: candidate
severity: LOW
justification: Each proof costs a dearer signature check; the sender's gas limit sets the gas, so re-estimating
  fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x008c3800f3ad9b3b662d002e90cc00000000ee17'
  name: PolymerOracleMapped
  code: verified
  code_url: https://etherscan.io/address/0x008c3800f3ad9b3b662d002e90cc00000000ee17#code
  copies: 1
  upgradeable: 'no'
  admin: '0x712e90032d8f44be276a903e1769d64dd1c7f45a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of receiveMessage transactions under EIP-8151 instead of reusing today's tight
  estimates.
evidence_level: source
checks:
- id: call-prover
  source: '0x008c3800f3ad9b3b662d002e90cc00000000ee17'
  file: src/integrations/oracles/polymer/PolymerOracle.sol
  lines:
  - 62
  - 63
  has: CROSS_L2_PROVER.validateEvent(proof);
  says: each EVM proof goes to the prover's validateEvent, with no gas argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prover-const
  bytecode: '0x008c3800f3ad9b3b662d002e90cc00000000ee17'
  has: 95cceae71605c5d97a0ac0ea13013b058729d075
  says: the prover this oracle calls is 0x95cceae7...d075, fixed in its code
  for:
  - evidence-1
  - justification
  - what
- id: verify-sig
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: CrossL2ProverV2.sol
  line: 1470
  has: _verifySequencerSignature(
  says: validateEvent checks the sequencer signature
  for:
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: CrossL2ProverV2.sol
  line: 1238
  has: ECDSA.recover(
  says: _verifySequencerSignature recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: builtin
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: CrossL2ProverV2.sol
  line: 1114
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the builtin ecrecover, which passes all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx1
  tx: '0x213fddbb5c28f447e65848856067c29c98d6378cd3d3dcc5b0f48049313d8df6'
  to: '0x008c3800f3ad9b3b662d002e90cc00000000ee17'
  ok: true
  says: a relay to this oracle that succeeded today
  for:
  - action
  - evidence-3
  - what
- id: tx2
  tx: '0xf94ebf72622b278fa17d02cf4a518f20eb9664ca5bc28bcdfbfc09568af1c2ea'
  to: '0x008c3800f3ad9b3b662d002e90cc00000000ee17'
  ok: true
  says: a second relay to this oracle that succeeded today
  for:
  - action
  - what
- id: sender-eoa
  code: '0x74200a1b7654a79e4106e8b41385804ef3ef42e6'
  is: empty
  says: the relays' sender is an account without code, which sets each gas limit
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-008c3800-g, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: PolymerOracleMapped: receiveMessage sends each proof to the fixed Polymer prover with no gas cap,
    and the prover''s ecrecover uses all remaining gas, so the sender''s gas limit sets the budget. Two real relays
    left 852 and 955 gas spare, below the 3,100 a cold recovery adds under EIP-8151. LOW under PQ-18, a candidate:
    neither transaction is in the published replay record, so the card waits for those runs. The refuter agreed;
    no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveMessage calls validateEvent with no gas cap (PolymerOracle.sol:62-63), whose ecrecover (CrossL2ProverV2.sol:1114) runs on sender gas; relays had 876/955 gas spare by receipts"
  claims: "1ac23a1579bc9d791668837091756a54cf234839cc65c69caf19f5d2f5d9deb5"
related: []
---

## What happens

This oracle records a cross-chain fill when its fixed Polymer prover accepts the proof, and the prover checks a sequencer signature with ECDSA on each proof. Under EIP-8151 that check costs more gas, so a relay sent with a tight gas limit runs out of gas.

## Evidence

- [receiveMessage](https://etherscan.io/address/0x008c3800f3ad9b3b662d002e90cc00000000ee17#code) passes each proof to the prover's validateEvent with no gas cap.
- The prover's [validateEvent](https://etherscan.io/address/0x95cceae71605c5d97a0ac0ea13013b058729d075#code) checks the sequencer's ECDSA signature on every proof.
- A [recent relay](https://etherscan.io/tx/0x213fddbb5c28f447e65848856067c29c98d6378cd3d3dcc5b0f48049313d8df6) to receiveMessage succeeded today with a gas limit set by its sender.

## Reviewer notes

### Mechanism

receiveMessage(bytes) (PolymerOracle.sol, lines 136-140) calls _processEvmMessage, which calls CROSS_L2_PROVER.validateEvent(proof) on line 63 as an ordinary external call with no gas argument; CROSS_L2_PROVER is the immutable 0x95cceae7...d075 (in the runtime code). validateEvent (CrossL2ProverV2.sol, line 1463) calls _verifySequencerSignature (line 1470), which recovers with ECDSA.recover (line 1238), whose ecrecover on line 1114 is the builtin with all remaining gas. So no gas amount is fixed in code: the sender's gas limit decides. The two relays the reader named, 0x213fddbb... (block 26,365,918) and 0xf94ebf72... (block 26,361,392), both from the account 0x74200a1b...42e6 (no code), had gas limits 74,852 and 94,807 and used 73,976 and 93,852 by their receipts: 876 and 955 gas to spare, less than the up to 3,100 more one recovery costs under EIP-8151. The receipts' gas fields are not a check kind, and the study's published replay record holds neither transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code (which would be a rated fixed-gas finding): the call to the prover on line 63 and the prover's ecrecover on line 1114 pass no gas argument.
- Ruled out: the recovery itself is in the prover, not here; the prover's own row was removed as not affected for this issue because other contracts call it and their senders set the gas, and its fixed sequencer key has its own migration-notice card (crossl2proverv2-95cceae7-fixed-signer).
- Ruled out: an ERC-1271 or second path that avoids the signature check: _processEvmMessage has none (lines 59-95); every attestation goes through validateEvent.
- Ruled out: an address not in use: two relays to receiveMessage succeeded in blocks 26,361,392 and 26,365,918, shortly before the pinned block.

### Questions

- The study's replay record (replays.tsv) holds neither 0x213fddbb5c28f447e65848856067c29c98d6378cd3d3dcc5b0f48049313d8df6 nor 0xf94ebf72622b278fa17d02cf4a518f20eb9664ca5bc28bcdfbfc09568af1c2ea: please add their today, eip8151 and eip8151_more_gas runs, so that 'fails under EIP-8151 alone' and 'more gas fixes it' rest on a replay rather than on the receipts' gas headroom (876 and 955) and the code forwarding all gas.
- Who runs the sender 0x74200a1b7654a79e4106e8b41385804ef3ef42e6, and is it the oracle's team (so that the action reaches whoever sets the gas limit)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
