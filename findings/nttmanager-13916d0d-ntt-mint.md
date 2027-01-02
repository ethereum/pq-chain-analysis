---
id: nttmanager-13916d0d-ntt-mint
format: 2
title: "Forged Wormhole messages mint MEZO without backing"
status: confirmed
severity: MEDIUM
justification: "13 forged guardian keys mint MEZO at will; the owner can add a second verifier once a post-quantum one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x13916d0dab357dcbaa1600b594d62c641840686a#code
  proxy_of: "0xce09df3d866af4ab6dc6503b2732221cde85ce32"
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
  source: "0xce09df3d866af4ab6dc6503b2732221cde85ce32"
  file: "src/NttManager/NttManager.sol"
  line: 639
  has: "INttToken(token).mint(recipient, untrimmedAmount);"
  says: "in burning mode a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  fn: "token()(address)"
  is: "0x8e4cbbcc33db6c0a18561fde1f6ba35906d4848b"
  says: "the token it mints, MEZO"
  for: [what]
- id: "mode"
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  fn: "getMode()(uint8)"
  is: 1
  says: "burning mode: it mints on arrival"
  for: [what, evidence-1]
- id: "not-paused"
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  fn: "isPaused()(bool)"
  is: false
  says: "the manager is not paused"
  for: [notes]
- id: "transceivers"
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  fn: "getTransceivers()(address[])"
  is: ["0x920871af2d4106e76d204fea7122fa129c9283b1"]
  says: "its transceivers"
  for: [what, evidence-2]
- id: "threshold"
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver approval is enough"
  for: [what, evidence-2, justification]
- id: "core"
  call: "0x920871af2d4106e76d204fea7122fa129c9283b1"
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
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  fn: "getPeer(uint16)((bytes32,uint8))"
  args: [30]
  is: ["0x0000000000000000000000000c46f496c410465975a427e34a976fc15a2ede4f", 18]
  says: "a peer manager is set for Base"
  for: [what, notes]
- id: "peer-transceiver"
  call: "0x920871af2d4106e76d204fea7122fa129c9283b1"
  fn: "getWormholePeer(uint16)(bytes32)"
  args: [30]
  is: "0x00000000000000000000000027321f84704a599ab740281e285cc4463d89a3d5"
  says: "and the peer transceiver whose messages count"
  for: [notes]
- id: "inbound-capacity"
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  fn: "getCurrentInboundCapacity(uint16)(uint256)"
  args: [30]
  is: 50000000000000000000000000
  says: "what can arrive from Base now without waiting"
  for: [notes]
- id: "queue-complete"
  source: "0xce09df3d866af4ab6dc6503b2732221cde85ce32"
  file: "src/NttManager/NttManager.sol"
  line: 305
  has: "function completeInboundQueuedTransfer("
  says: "a queued transfer is completed by a public call once its wait is over"
  for: [notes]
- id: "owner"
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  fn: "owner()(address)"
  is: "0x98d8899c3030741925be630c710a98b57f397c7a"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-safe"
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "a Safe that needs four signatures"
  for: [what, evidence-2, notes]
- id: "switch"
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x98d8899c3030741925be630c710a98b57f397c7a"
  is: "0x"
  says: "the owner sets how many transceivers must approve"
  for: [justification, action]
- id: "switch-other"
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [notes]
- id: "supply"
  call: "0x8e4cbbcc33db6c0a18561fde1f6ba35906d4848b"
  fn: "totalSupply()(uint256)"
  is: 7506108642630590000000000
  says: "the supply here is 7,506,108 MEZO"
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
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  data: "0x203e4a9b000000000000000000000000c0ffee0000000000000000000000000000000077"
  from: "0x98d8899c3030741925be630c710a98b57f397c7a"
  is: "0x"
  says: "the owner can add a transceiver of its own"
  for: [what, evidence-2, justification, notes]
- id: "add-transceiver-other"
  call: "0x13916d0dab357dcbaa1600b594d62c641840686a"
  data: "0x203e4a9b000000000000000000000000c0ffee0000000000000000000000000000000077"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [what, evidence-2, notes]
- id: "peers"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c264fa4bb38269feab18af09849a1d948adf6119/minter-routes-7467/README.md"
  says: "the peers of each manager, read for every Wormhole chain id in use"
  for: [notes]
- id: "owner-owners"
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  fn: "getOwners()(address[])"
  is: ["0x930b76784c1fb86335ab174dfe321b44ea0adfda", "0xabb0c40dbc7ff3455087888c87217064ad10a944", "0x9be76d5ab050aa8c77f6ad25f25f633b2cb8ed85", "0x696ba87e3ef864335a9e30ae4653b516fb93a1ab", "0x91149ef9449bd1068346b6098ebb9624c2d3e849", "0xf63bc5326c4d5ab123a20ec5d5805b365a3355e4", "0x6f016c33e55e40f24239fb9ab96a6e3d75059686"]
  says: "the Safe's seven owners"
  for: [justification, notes]
- id: "owner-key-930b7678"
  code: "0x930b76784c1fb86335ab174dfe321b44ea0adfda"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-abb0c40d"
  code: "0xabb0c40dbc7ff3455087888c87217064ad10a944"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-9be76d5a"
  code: "0x9be76d5ab050aa8c77f6ad25f25f633b2cb8ed85"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-696ba87e"
  code: "0x696ba87e3ef864335a9e30ae4653b516fb93a1ab"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-91149ef9"
  code: "0x91149ef9449bd1068346b6098ebb9624c2d3e849"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-f63bc532"
  code: "0xf63bc5326c4d5ab123a20ec5d5805b365a3355e4"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-6f016c33"
  code: "0x6f016c33e55e40f24239fb9ab96a6e3d75059686"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: One transceiver, threshold 1, guardians 13 of 19 (checks, run log); owner Safe 4 of 7 plain keys can setTransceiver, others refused; attestationReceived executes at threshold 1"
  claims: "2449fd17d1b788dbaaaab6fcc6318ee1fe78a659dc51d02493e473fb11583653"
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One transceiver, threshold 1, guardians 13 of 19 (checks, run log); owner Safe 4 of 7 plain keys can setTransceiver, others refused; attestationReceived executes at threshold 1"
  claims: "83cf26d1ecc9ede86778424ae3ef3c7983b09074c5522ca658460d0ec9df5a29"
related: []
---

## What happens

This Wormhole NTT manager mints MEZO when a transfer from Base or another peer chain arrives. Thirteen forged guardian keys are enough on every route, or four forged keys of the owner's Safe, which can add a verifier of its own first. Either way a quantum attacker mints MEZO at will.

## Evidence

- [The manager](https://etherscan.io/address/0xce09df3d866af4ab6dc6503b2732221cde85ce32#code) is in burning mode: it mints what a delivered transfer states.
- [A Safe that needs four of 7 signatures](https://etherscan.io/address/0x98d8899c3030741925be630c710a98b57f397c7a) may add transceivers. As they stand, its only [transceiver](https://etherscan.io/address/0x920871af2d4106e76d204fea7122fa129c9283b1#readContract) takes what the [Wormhole core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) verifies: 13 of 19 guardian signatures.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/run-1.txt), test guardian keys mint 7,506,108 MEZO, the whole supply here again; with 12 signatures, nothing.

## Reviewer notes

### Mechanism

receiveMessage on the transceiver 0x920871af calls parseAndVerifyVM on Wormhole's core bridge, which recovers each guardian signature with ecrecover (Messages.sol line 93) and needs 13 of the 19 guardians of set 8. The transceiver checks that the message comes from its peer transceiver for the chain and hands it to the manager; one approval meets the threshold, so the manager mints MEZO in the same call (NttManager.sol line 639). The inbound limit from Base allows 50,000,000 MEZO now; a transfer over it is queued, not refused, and anyone can complete it once the rate-limit window has passed.

Who can change it: the owner, a Safe that needs four of seven signatures, can add transceivers and raise the threshold, so that a forged Wormhole message alone no longer counts. It can also add a transceiver of its own (add-transceiver, refused from another account); with the threshold at one, that transceiver alone lets a transfer through, so four keys can mint, fewer than the guardians' 13.

Rating: the fix is a second verifier that checks post-quantum signatures, once one exists ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 209 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xce09df3d866af4ab6dc6503b2732221cde85ce32
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0x13916d0dab357dcbaa1600b594d62c641840686a: verified, name Zora1155Factory
- Sourcify for 0xce09df3d866af4ab6dc6503b2732221cde85ce32: verified, name NttManager
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the manager itself holds. What the minted tokens would sell for was not measured.
- The run writes test-key addresses into the current guardian set's storage, standing in for an attacker who derived the guardians' keys. With one signature fewer than the quorum the delivery is refused ("no quorum").
- Peers read on the manager and its transceiver for Wormhole chain ids 1 to 79, 10001 to 10009 and 40001 to 40003: 1, 4, 30, 50 and 72 (peers). Every peer comes through the one transceiver and the same guardian set, so no route needs fewer than 13 keys. Not run: the other peer chains.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293 (#7467): every peer read; the front names the owner's four keys, which can add a verifier of its own first (#7194).
