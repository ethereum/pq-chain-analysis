---
id: nttmanager-d56541b7-ntt-mint
format: 2
title: "Forged Wormhole messages mint QBIO without backing"
status: confirmed
severity: MEDIUM
justification: "13 forged guardian keys mint QBIO at will; the owner can add a second verifier once a post-quantum one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd56541b73402519ffc6ca32596ed2a1179752184#code
  proxy_of: "0xc595ae05b8f78b1af74e38c65189e6f7554f7dff"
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
  source: "0xc595ae05b8f78b1af74e38c65189e6f7554f7dff"
  file: "src/NttManager/NttManager.sol"
  line: 637
  has: "INttToken(token).mint(recipient, untrimmedAmount);"
  says: "in burning mode a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  fn: "token()(address)"
  is: "0x3e6a1b21bd267677fa49be6425aebe2fc0f89bde"
  says: "the token it mints, QBIO"
  for: [what]
- id: "mode"
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  fn: "getMode()(uint8)"
  is: 1
  says: "burning mode: it mints on arrival"
  for: [what, evidence-1]
- id: "not-paused"
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  fn: "isPaused()(bool)"
  is: false
  says: "the manager is not paused"
  for: [notes]
- id: "transceivers"
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  fn: "getTransceivers()(address[])"
  is: ["0x7c0c6e331fe8b7368f1497d42f4f26c575f949e2"]
  says: "its transceivers"
  for: [what, evidence-2]
- id: "threshold"
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver approval is enough"
  for: [what, evidence-2, justification]
- id: "core"
  call: "0x7c0c6e331fe8b7368f1497d42f4f26c575f949e2"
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
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  fn: "getPeer(uint16)((bytes32,uint8))"
  args: [1]
  is: ["0x0bc1cfb71d543cc8c8f426e4d321e4e758ab735e3a7eef5227b9fdb739ac13ca", 9]
  says: "a peer manager is set for Solana"
  for: [what, notes]
- id: "peer-transceiver"
  call: "0x7c0c6e331fe8b7368f1497d42f4f26c575f949e2"
  fn: "getWormholePeer(uint16)(bytes32)"
  args: [1]
  is: "0xcc96a04bd36f8250c3c55ca4df4d7123df3016744ca3cbb7ca4e1e75c378a181"
  says: "and the peer transceiver whose messages count"
  for: [notes]
- id: "inbound-capacity"
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  fn: "getCurrentInboundCapacity(uint16)(uint256)"
  args: [1]
  is: 430000000000000000000000000
  says: "what can arrive from Solana now without waiting"
  for: [notes]
- id: "queue-complete"
  source: "0xc595ae05b8f78b1af74e38c65189e6f7554f7dff"
  file: "src/NttManager/NttManager.sol"
  line: 302
  has: "function completeInboundQueuedTransfer("
  says: "a queued transfer is completed by a public call once its wait is over"
  for: [notes]
- id: "owner"
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  fn: "owner()(address)"
  is: "0x3ff51200c00fd178d57269f9c06b0cbacf400a36"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-key"
  code: "0x3ff51200c00fd178d57269f9c06b0cbacf400a36"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0x3ff51200c00fd178d57269f9c06b0cbacf400a36"
  min: 46
  says: "transactions it has sent"
  for: [notes]
- id: "switch"
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x3ff51200c00fd178d57269f9c06b0cbacf400a36"
  is: "0x"
  says: "the owner sets how many transceivers must approve"
  for: [justification, action]
- id: "switch-other"
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [notes]
- id: "supply"
  call: "0x3e6a1b21bd267677fa49be6425aebe2fc0f89bde"
  fn: "totalSupply()(uint256)"
  is: 398397763408713200000000000
  says: "the supply here is 398,397,763 QBIO"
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
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
  data: "0x203e4a9b000000000000000000000000c0ffee0000000000000000000000000000000077"
  from: "0x3ff51200c00fd178d57269f9c06b0cbacf400a36"
  is: "0x"
  says: "the owner can add a transceiver of its own"
  for: [what, evidence-2, justification, notes]
- id: "add-transceiver-other"
  call: "0xd56541b73402519ffc6ca32596ed2a1179752184"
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
  note: "tools/verify_card.py, another model, from --prepare: Only peer is Solana, one transceiver, threshold 1, 13 of 19 guardians; plain-key owner's setTransceiver passes, others refused; fork run minted 398,397,763 QBIO"
  claims: "bd3bc609d78414376cc60f2435d7e026e7bdd609bb30997210562dfb871b8860"
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only peer is Solana, one transceiver, threshold 1, 13 of 19 guardians; plain-key owner's setTransceiver passes, others refused; fork run minted 398,397,763 QBIO"
  claims: "915f4589a7c7c5b7e6d5bd233c299e844086ed277fb6e3ac0ff195e055fd4223"
related: []
---

## What happens

This Wormhole NTT manager mints QBIO when a transfer from Solana arrives. Thirteen forged guardian keys are enough on every route, or one forged key of the owner, which can add a verifier of its own first. Either way a quantum attacker mints QBIO at will.

## Evidence

- [The manager](https://etherscan.io/address/0xc595ae05b8f78b1af74e38c65189e6f7554f7dff#code) is in burning mode: it mints what a delivered transfer states.
- [One plain key](https://etherscan.io/address/0x3ff51200c00fd178d57269f9c06b0cbacf400a36) may add transceivers. As they stand, its only [transceiver](https://etherscan.io/address/0x7c0c6e331fe8b7368f1497d42f4f26c575f949e2#readContract) takes what the [Wormhole core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) verifies: 13 of 19 guardian signatures.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/run-1.txt), test guardian keys mint 398,397,763 QBIO, the whole supply here again; with 12 signatures, nothing.

## Reviewer notes

### Mechanism

receiveMessage on the transceiver 0x7c0c6e33 calls parseAndVerifyVM on Wormhole's core bridge, which recovers each guardian signature with ecrecover (Messages.sol line 93) and needs 13 of the 19 guardians of set 8. The transceiver checks that the message comes from its peer transceiver for the chain and hands it to the manager; one approval meets the threshold, so the manager mints QBIO in the same call (NttManager.sol line 637). The inbound limit from Solana allows 430,000,000 QBIO now; a transfer over it is queued, not refused, and anyone can complete it once the rate-limit window has passed.

Who can change it: the owner, a plain key that has sent 46 transactions, can add transceivers and raise the threshold, so that a forged Wormhole message alone no longer counts. It can also add a transceiver of its own (add-transceiver, refused from another account); with the threshold at one, that transceiver alone lets a transfer through, so one key can mint, fewer than the guardians' 13.

Rating: the fix is a second verifier that checks post-quantum signatures, once one exists ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 209 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xc595ae05b8f78b1af74e38c65189e6f7554f7dff
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0xd56541b73402519ffc6ca32596ed2a1179752184: verified, name ERC1967Proxy
- Sourcify for 0xc595ae05b8f78b1af74e38c65189e6f7554f7dff: verified, name NttManager
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the manager itself holds. What the minted tokens would sell for was not measured.
- The run writes test-key addresses into the current guardian set's storage, standing in for an attacker who derived the guardians' keys. With one signature fewer than the quorum the delivery is refused ("no quorum").
- Peers read on the manager and its transceiver for Wormhole chain ids 1 to 79, 10001 to 10009 and 40001 to 40003: 1 only (peers). Every peer comes through the one transceiver and the same guardian set, so no route needs fewer than 13 keys. Not run: the other peer chains.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293 (#7467): every peer read; the front names the owner's one key, which can add a verifier of its own first (#7194).
