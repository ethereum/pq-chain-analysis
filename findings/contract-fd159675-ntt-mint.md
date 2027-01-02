---
id: contract-fd159675-ntt-mint
format: 2
title: "Forged Wormhole messages mint KEKE without backing"
status: confirmed
severity: MEDIUM
justification: "13 forged guardian keys mint KEKE at will; the owner can add a second verifier once a post-quantum one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfd1596754ca56f32c7a170861bc402a22455ddbb#code
  proxy_of: "0x7534fd62f6126810a445f5ce266d7a953f45d909"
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
  source: "0x7534fd62f6126810a445f5ce266d7a953f45d909"
  file: "src/NttManager/NttManager.sol"
  line: 637
  has: "INttToken(token).mint(recipient, untrimmedAmount);"
  says: "in burning mode a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  fn: "token()(address)"
  is: "0x826c5e5e742241efad26817a851516ce2162f377"
  says: "the token it mints, KEKE"
  for: [what]
- id: "mode"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  fn: "getMode()(uint8)"
  is: 1
  says: "burning mode: it mints on arrival"
  for: [what, evidence-1]
- id: "not-paused"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  fn: "isPaused()(bool)"
  is: false
  says: "the manager is not paused"
  for: [notes]
- id: "transceivers"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  fn: "getTransceivers()(address[])"
  is: ["0x2443b160b8899e72f21c6cadbceafae12ebe324d"]
  says: "its transceivers"
  for: [what, evidence-2]
- id: "threshold"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver approval is enough"
  for: [what, evidence-2, justification]
- id: "core"
  call: "0x2443b160b8899e72f21c6cadbceafae12ebe324d"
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
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  fn: "getPeer(uint16)((bytes32,uint8))"
  args: [1]
  is: ["0x0bc15396832e237100020442704c93d5c8821f07f192243c9caa0ea5e6b084b6", 6]
  says: "a peer manager is set for Solana"
  for: [what, notes]
- id: "peer-transceiver"
  call: "0x2443b160b8899e72f21c6cadbceafae12ebe324d"
  fn: "getWormholePeer(uint16)(bytes32)"
  args: [1]
  is: "0xf8d5f1e4869e9805aa7db5135da3600d0cdd5b0b4f493f495fe5cc8349a3c628"
  says: "and the peer transceiver whose messages count"
  for: [notes]
- id: "inbound-capacity"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  fn: "getCurrentInboundCapacity(uint16)(uint256)"
  args: [1]
  is: 100000000000000000
  says: "what can arrive from Solana now without waiting"
  for: [notes]
- id: "queue-complete"
  source: "0x7534fd62f6126810a445f5ce266d7a953f45d909"
  file: "src/NttManager/NttManager.sol"
  line: 302
  has: "function completeInboundQueuedTransfer("
  says: "a queued transfer is completed by a public call once its wait is over"
  for: [notes]
- id: "owner"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  fn: "owner()(address)"
  is: "0x0e3022086c58126e1ef9e6078ba7f843b3547cde"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-key"
  code: "0x0e3022086c58126e1ef9e6078ba7f843b3547cde"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0x0e3022086c58126e1ef9e6078ba7f843b3547cde"
  min: 67
  says: "transactions it has sent"
  for: [notes]
- id: "switch"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0e3022086c58126e1ef9e6078ba7f843b3547cde"
  is: "0x"
  says: "the owner sets how many transceivers must approve"
  for: [justification, action]
- id: "switch-other"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [notes]
- id: "supply"
  call: "0x826c5e5e742241efad26817a851516ce2162f377"
  fn: "totalSupply()(uint256)"
  is: 220435783067003669
  says: "the supply here is 220,435,783,067 KEKE"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/run-1.txt"
  says: "the run on a fork: minted with test guardian keys, refused one signature short"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/NttMinters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "add-transceiver"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  data: "0x203e4a9b000000000000000000000000c0ffee0000000000000000000000000000000077"
  from: "0x0e3022086c58126e1ef9e6078ba7f843b3547cde"
  is: "0x"
  says: "the owner can add a transceiver of its own"
  for: [what, evidence-2, justification, notes]
- id: "add-transceiver-other"
  call: "0xfd1596754ca56f32c7a170861bc402a22455ddbb"
  data: "0x203e4a9b000000000000000000000000c0ffee0000000000000000000000000000000077"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "anyone else is refused"
  for: [what, evidence-2, notes]
- id: "run-switch"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/004b1509885b0ac2f554e4b592664112aee0fe7e/minter-routes-7467-beea/run.txt"
  says: "the run on a fork: that key adds a transceiver, which mints; a stranger may not add one"
  for: [what, evidence-3, justification, notes]
- id: "run-switch-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/004b1509885b0ac2f554e4b592664112aee0fe7e/minter-routes-7467-beea/Five7467.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "peers"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/444c8390a291bb968f56ec389aaefb07a6f174ec/minter-routes-7467/README.md"
  says: "the peers of each manager, read for every Wormhole chain id in use"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solana is the only peer, one transceiver, threshold one, 13 of 19 guardians. The owner's plain key adds a transceiver of its own, which mints on a fork; unlisted it is refused. Code is a Similar Match only."
  claims: "cccfd869eb2d78483ac273d55e7f610e13f7005714b2e9ac5af9eded36a9a0ac"
related: []
---

## What happens

This Wormhole NTT manager mints KEKE when a transfer from Solana arrives. Thirteen forged guardian keys are enough on every route, or one forged key of the owner, which can add a verifier of its own first. Either way a quantum attacker mints KEKE at will.

## Evidence

- [The manager](https://etherscan.io/address/0x7534fd62f6126810a445f5ce266d7a953f45d909#code) is in burning mode: it mints what a delivered transfer states.
- [One plain key](https://etherscan.io/address/0x0e3022086c58126e1ef9e6078ba7f843b3547cde) may add transceivers. As they stand, its only [transceiver](https://etherscan.io/address/0x2443b160b8899e72f21c6cadbceafae12ebe324d#readContract) takes what the [Wormhole core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) verifies: 13 of 19 guardian signatures.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/004b1509885b0ac2f554e4b592664112aee0fe7e/minter-routes-7467-beea/run.txt), that key adds a transceiver of its own, which mints 10,000 KEKE. Test guardian keys [mint too](https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/run-1.txt); with 12 signatures, nothing.

## Reviewer notes

### Mechanism

receiveMessage on the transceiver 0x2443b160 calls parseAndVerifyVM on Wormhole's core bridge, which recovers each guardian signature with ecrecover (Messages.sol line 93) and needs 13 of the 19 guardians of set 8. The transceiver checks that the message comes from its peer transceiver for the chain and hands it to the manager; one approval meets the threshold, so the manager mints KEKE in the same call (NttManager.sol line 637). The inbound limit from Solana allows 100,000,000,000 KEKE now; a transfer over it is queued, not refused, and anyone can complete it once the rate-limit window has passed.

Who can change it: the owner, a plain key that has sent 67 transactions, can add transceivers and raise the threshold, so that a forged Wormhole message alone no longer counts. It can also add a transceiver of its own; with the threshold at one, that alone lets a transfer through (run-switch), so one key mints.

Rating: the fix is a second verifier that checks post-quantum signatures, once one exists ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 209 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x7534fd62f6126810a445f5ce266d7a953f45d909
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify and Etherscan (a Similar Match only) for 0xfd1596754ca56f32c7a170861bc402a22455ddbb: not verified; Etherscan shows only a Similar Match of 0x2bac47bcb99eec5099ec7e51402dc193139d5318, a lead
- Sourcify and Etherscan (a Similar Match only) for 0x7534fd62f6126810a445f5ce266d7a953f45d909: not verified; Etherscan shows only a Similar Match of 0x2bbacb406d043d93997344f28a74a25069f3e9e3, a lead
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the manager itself holds. What the minted tokens would sell for was not measured.
- The run writes test-key addresses into the current guardian set's storage, standing in for an attacker who derived the guardians' keys. With one signature fewer than the quorum the delivery is refused ("no quorum").
- Peers are set for Solana only (peers). Every one comes through the one transceiver and the same guardian set.
- What the other chains' sides hold, and so what forged tokens could release there, was not read.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader: every peer read by skylenet, and the front names the owner's one key, which can add a verifier of its own first (#7467).
