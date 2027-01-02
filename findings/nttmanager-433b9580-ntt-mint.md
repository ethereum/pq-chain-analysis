---
id: nttmanager-433b9580-ntt-mint
format: 2
title: "Forged Wormhole messages mint FASH without backing"
status: confirmed
severity: MEDIUM
justification: "13 forged guardian keys mint FASH up to its cap; the owner can add a second verifier once a post-quantum one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x433b9580954818d27cd4bc89d3614bb703562a69#code
  proxy_of: "0xeb27cd97cb7e9c3cf809b331a2ea532d0bbd7a3d"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add a transceiver that checks post-quantum signatures and require it, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xeb27cd97cb7e9c3cf809b331a2ea532d0bbd7a3d"
  file: "src/NttManager/NttManager.sol"
  line: 637
  has: "INttToken(token).mint(recipient, untrimmedAmount);"
  says: "in burning mode a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  fn: "token()(address)"
  is: "0x7d3ce1265d5ea5848dc1c96aadbf754e2bad33b1"
  says: "the token it mints, FASH"
  for: [what]
- id: "mode"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  fn: "getMode()(uint8)"
  is: 1
  says: "burning mode: it mints on arrival"
  for: [what, evidence-1]
- id: "not-paused"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  fn: "isPaused()(bool)"
  is: false
  says: "the manager is not paused"
  for: [notes]
- id: "transceivers"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  fn: "getTransceivers()(address[])"
  is: ["0x2a864c0616d7d79edb172df7ba0fb199736b9ede"]
  says: "its transceivers"
  for: [what, evidence-2]
- id: "threshold"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver approval is enough"
  for: [what, evidence-2, justification]
- id: "core"
  call: "0x2a864c0616d7d79edb172df7ba0fb199736b9ede"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the transceiver takes what Wormhole's core bridge verifies"
  for: [what, evidence-2]
- id: "guardian-set"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "the current guardian set"
  for: [notes]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: [19]
  is: 13
  says: "thirteen of its nineteen guardians must sign"
  for: [what, evidence-2, justification]
- id: "guardians-ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "each guardian signature is recovered with ECDSA"
  for: [what, evidence-2]
- id: "peer"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  fn: "getPeer(uint16)((bytes32,uint8))"
  args: [24]
  is: ["0x000000000000000000000000ceb971c173115baf5076691cfdc9f72b727f6736", 18]
  says: "a peer manager is set for Optimism"
  for: [what, notes]
- id: "peer-transceiver"
  call: "0x2a864c0616d7d79edb172df7ba0fb199736b9ede"
  fn: "getWormholePeer(uint16)(bytes32)"
  args: [24]
  is: "0x000000000000000000000000a0bdd7541a1754557df897c0e4ecf80b7f2ca584"
  says: "and the peer transceiver whose messages count"
  for: [notes]
- id: "inbound-capacity"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  fn: "getCurrentInboundCapacity(uint16)(uint256)"
  args: [24]
  is: 10000000000000000000000000000
  says: "what can arrive from Optimism now without waiting"
  for: [notes]
- id: "queue-complete"
  source: "0xeb27cd97cb7e9c3cf809b331a2ea532d0bbd7a3d"
  file: "src/NttManager/NttManager.sol"
  line: 302
  has: "function completeInboundQueuedTransfer("
  says: "a queued transfer is completed by a public call once its wait is over"
  for: [notes]
- id: "token-cap"
  call: "0x7d3ce1265d5ea5848dc1c96aadbf754e2bad33b1"
  fn: "cap()(uint256)"
  is: 1000000000000000000000000000
  says: "the token mints no more than 1,000,000,000 in all"
  for: [evidence-3, notes]
- id: "owner"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  fn: "owner()(address)"
  is: "0xd11827098f84fb4c0f4b3ef24c58c97ee81b6916"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-key"
  code: "0xd11827098f84fb4c0f4b3ef24c58c97ee81b6916"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0xd11827098f84fb4c0f4b3ef24c58c97ee81b6916"
  min: 3
  says: "transactions it has sent"
  for: [notes]
- id: "switch"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd11827098f84fb4c0f4b3ef24c58c97ee81b6916"
  is: "0x"
  says: "the owner sets how many transceivers must approve"
  for: [justification, action]
- id: "switch-other"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [notes]
- id: "supply"
  call: "0x7d3ce1265d5ea5848dc1c96aadbf754e2bad33b1"
  fn: "totalSupply()(uint256)"
  is: 976617521366824560000000000
  says: "the supply here is 976,617,521 FASH"
  for: [evidence-3, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/run-1.txt"
  says: "the run on a fork: minted with test guardian keys, refused one signature short"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/NttMinters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "add-transceiver"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  data: "0x203e4a9b000000000000000000000000c0ffee0000000000000000000000000000000077"
  from: "0xd11827098f84fb4c0f4b3ef24c58c97ee81b6916"
  is: "0x"
  says: "the owner can add a transceiver of its own"
  for: [what, evidence-2, justification, notes]
- id: "add-transceiver-other"
  call: "0x433b9580954818d27cd4bc89d3614bb703562a69"
  data: "0x203e4a9b000000000000000000000000c0ffee0000000000000000000000000000000077"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [what, evidence-2, notes]
- id: "peers"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c264fa4bb38269feab18af09849a1d948adf6119/minter-routes-7467/README.md"
  says: "the peers of each manager, read for every Wormhole chain id in use"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only peer is Optimism, one transceiver, threshold 1, 13 of 19 guardians; plain-key owner's setTransceiver passes, others refused; cap minus supply = 23,382,478 FASH minted in the run"
  claims: "ecb4ccc7c929240c1563c627b719bcc49d19c89ee205cc06a5fd8b454274ccf2"
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only peer is Optimism, one transceiver, threshold 1, 13 of 19 guardians; plain-key owner's setTransceiver passes, others refused; cap minus supply = 23,382,478 FASH minted in the run"
  claims: "4e0b9799cf418cfdbe50c8d6a8dbd3ed0054107789bd8e1c9f74cfc661bc18c6"
related: []
---

## What happens

This Wormhole NTT manager mints FASH when a transfer from Optimism arrives. Thirteen forged guardian keys are enough on every route, or one forged key of the owner, which can add a verifier of its own first. Either way a quantum attacker mints FASH up to the token's cap.

## Evidence

- [The manager](https://etherscan.io/address/0xeb27cd97cb7e9c3cf809b331a2ea532d0bbd7a3d#code) is in burning mode: it mints what a delivered transfer states.
- [One plain key](https://etherscan.io/address/0xd11827098f84fb4c0f4b3ef24c58c97ee81b6916) may add transceivers. As they stand, its only [transceiver](https://etherscan.io/address/0x2a864c0616d7d79edb172df7ba0fb199736b9ede#readContract) takes what the [Wormhole core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) verifies: 13 of 19 guardian signatures.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/run-1.txt), test guardian keys mint 23,382,478 FASH, all that the token's cap leaves; with 12 signatures, nothing.

## Reviewer notes

### Mechanism

receiveMessage on the transceiver 0x2a864c06 calls parseAndVerifyVM on Wormhole's core bridge, which recovers each guardian signature with ecrecover (Messages.sol line 93) and needs 13 of the 19 guardians of set 8. The transceiver checks that the message comes from its peer transceiver for the chain and hands it to the manager; one approval meets the threshold, so the manager mints FASH in the same call (NttManager.sol line 637). The inbound limit from Optimism allows 10,000,000,000 FASH now; a transfer over it is queued, not refused, and anyone can complete it once the rate-limit window has passed. The token itself mints no more than 1,000,000,000 in all, so 23,382,478 can still be minted.

Who can change it: the owner, a plain key that has sent 3 transactions, can add transceivers and raise the threshold, so that a forged Wormhole message alone no longer counts. It can also add a transceiver of its own (add-transceiver, refused from another account); with the threshold at one, that transceiver alone lets a transfer through, so one key can mint, fewer than the guardians' 13.

Rating: the fix is a second verifier that checks post-quantum signatures, once one exists ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 209 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xeb27cd97cb7e9c3cf809b331a2ea532d0bbd7a3d
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify and Etherscan (a Similar Match only) for 0x433b9580954818d27cd4bc89d3614bb703562a69: not verified; Etherscan shows only a Similar Match of 0x2bac47bcb99eec5099ec7e51402dc193139d5318, a lead
- Etherscan for 0xeb27cd97cb7e9c3cf809b331a2ea532d0bbd7a3d: verified, name NttManager
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the manager itself holds. What the minted tokens would sell for was not measured.
- The run writes test-key addresses into the current guardian set's storage, standing in for an attacker who derived the guardians' keys. With one signature fewer than the quorum the delivery is refused ("no quorum").
- Peers read on the manager and its transceiver for Wormhole chain ids 1 to 79, 10001 to 10009 and 40001 to 40003: 24 only (peers). Every peer comes through the one transceiver and the same guardian set, so no route needs fewer than 13 keys. Not run: the other peer chains.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293 (#7467): every peer read; the front names the owner's one key, which can add a verifier of its own first (#7194).
