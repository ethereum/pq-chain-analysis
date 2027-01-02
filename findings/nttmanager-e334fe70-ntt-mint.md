---
id: nttmanager-e334fe70-ntt-mint
format: 2
title: "Forged Wormhole messages mint CTC without backing"
status: confirmed
severity: MEDIUM
justification: "13 forged guardian keys mint CTC at will; the owner can add a second verifier once a post-quantum one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe334fe70a1049a9759d72676ce745ff7da7a04cb#code
  proxy_of: "0xc037cb22c7b053dee9bbfc404ce9b8e55730a36a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16"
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
  source: "0xc037cb22c7b053dee9bbfc404ce9b8e55730a36a"
  file: "src/NttManager/NttManager.sol"
  line: 640
  has: "INttToken(token).mint(recipient, untrimmedAmount);"
  says: "in burning mode a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  fn: "token()(address)"
  is: "0x8dbb837418719a478674c3398d6716971b604dd5"
  says: "the token it mints, CTC"
  for: [what]
- id: "mode"
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  fn: "getMode()(uint8)"
  is: 1
  says: "burning mode: it mints on arrival"
  for: [what, evidence-1]
- id: "not-paused"
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  fn: "isPaused()(bool)"
  is: false
  says: "the manager is not paused"
  for: [notes]
- id: "transceivers"
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  fn: "getTransceivers()(address[])"
  is: ["0x6a6d32d59badba090a8796d211f515bccaac027c"]
  says: "its transceivers"
  for: [what, evidence-2]
- id: "threshold"
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver approval is enough"
  for: [what, evidence-2, justification]
- id: "core"
  call: "0x6a6d32d59badba090a8796d211f515bccaac027c"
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
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  fn: "getPeer(uint16)((bytes32,uint8))"
  args: [59]
  is: ["0x0000000000000000000000006bd1fbf1e8147c444b4cb121914b02124f4dad4f", 18]
  says: "a peer manager is set for Creditcoin"
  for: [what, notes]
- id: "peer-transceiver"
  call: "0x6a6d32d59badba090a8796d211f515bccaac027c"
  fn: "getWormholePeer(uint16)(bytes32)"
  args: [59]
  is: "0x0000000000000000000000002b42ac605a98978ea5d6874a145532deeaaa16e2"
  says: "and the peer transceiver whose messages count"
  for: [notes]
- id: "inbound-capacity"
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  fn: "getCurrentInboundCapacity(uint16)(uint256)"
  args: [59]
  is: 50000000000000000000000000
  says: "what can arrive from Creditcoin now without waiting"
  for: [notes]
- id: "queue-complete"
  source: "0xc037cb22c7b053dee9bbfc404ce9b8e55730a36a"
  file: "src/NttManager/NttManager.sol"
  line: 305
  has: "function completeInboundQueuedTransfer("
  says: "a queued transfer is completed by a public call once its wait is over"
  for: [notes]
- id: "owner"
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  fn: "owner()(address)"
  is: "0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16"
  says: "its owner"
  for: [justification, action, notes]
- id: "owner-safe"
  call: "0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "a Safe that needs three signatures"
  for: [notes]
- id: "switch"
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16"
  is: "0x"
  says: "the owner sets how many transceivers must approve"
  for: [justification, action]
- id: "switch-other"
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [notes]
- id: "supply"
  call: "0x8dbb837418719a478674c3398d6716971b604dd5"
  fn: "totalSupply()(uint256)"
  is: 1024678583798420000000000
  says: "the supply here is 1,024,678 CTC"
  for: [evidence-3, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/run-1.txt"
  says: "the run on a fork: minted with test guardian keys, refused one signature short"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/NttMinters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: upgrade
  source: "0xc037cb22c7b053dee9bbfc404ce9b8e55730a36a"
  file: "src/NttManager/ManagerBase.sol"
  lines: [331, 333]
  has: "function upgrade( address newImplementation ) external onlyOwner {"
  says: "the owner can upgrade the manager"
  for: [upgradeable, admin, action, notes]
- id: home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/05a609d482d4cddd69e1b0a92a2290fe8f55e49e/minter-homes-7458/README.md"
  says: "the manager on Creditcoin locks 1,001,325 WCTC and pays all of it out on a genuine message from here"
  for: [what, notes]
- id: own-verifier
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  data: "0x203e4a9b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16"
  is: "0x"
  says: "the owner can add another transceiver, and one approval is enough"
  for: [what, justification, notes]
- id: own-verifier-other
  call: "0xe334fe70a1049a9759d72676ce745ff7da7a04cb"
  data: "0x203e4a9b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: owner-list
  call: "0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16"
  fn: "getOwners()(address[])"
  is: ["0x9015dc600a83cc8c9c7dd4f57bc047afd20aed2c", "0x14752e5a568ec5e8c109180c1aef4cc3b0367283", "0x7b17116c5c56264a70b956fec54e3a3736e08af0", "0xefa1c8c9409efc3c46b3625e998860439998557d", "0x330e7b7f5af6a0d3778a8354e80b8c23976da935"]
  says: "the owners of that Safe"
  for: [what, notes]
- id: owner-list-1
  code: "0x9015dc600a83cc8c9c7dd4f57bc047afd20aed2c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: owner-list-2
  code: "0x14752e5a568ec5e8c109180c1aef4cc3b0367283"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: owner-list-3
  code: "0x7b17116c5c56264a70b956fec54e3a3736e08af0"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CTC: 13 of 19 guardians on its one route, run mints the supply again; a 3-of-5 Safe can add a verifier or upgrade; Creditcoin pays out the 1.0M it locks"
  claims: "91c1dc91dc57645dd31d71689e9a802ac85b0a127cb3073fc38a2f021f074e92"
related: []
---

## What happens

This Wormhole NTT manager mints CTC on transfers from Creditcoin. One counts once 13 of Wormhole's 19 guardians sign it with ECDSA keys. With 13 of those keys, or three of the owner Safe, which can first add its own verifier, a quantum attacker mints at will and takes the 1 million CTC locked there.

## Evidence

- [The manager](https://etherscan.io/address/0xc037cb22c7b053dee9bbfc404ce9b8e55730a36a#code) is in burning mode: it mints what a delivered transfer states.
- Its only [transceiver](https://etherscan.io/address/0x6a6d32d59badba090a8796d211f515bccaac027c#readContract) takes what the [Wormhole core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) verifies: 13 of 19 guardian signatures.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/run-1.txt), test guardian keys mint 1,024,678 CTC, the whole supply here again; with 12 signatures, nothing.

## Reviewer notes

### Mechanism

receiveMessage on the transceiver 0x6a6d32d5 calls parseAndVerifyVM on Wormhole's core bridge, which recovers each guardian signature with ecrecover (Messages.sol line 93) and needs 13 of the 19 guardians of set 8. The transceiver checks that the message comes from its peer transceiver for the chain and hands it to the manager; one approval meets the threshold, so the manager mints CTC in the same call (NttManager.sol line 640). The inbound limit from Creditcoin allows 50,000,000 CTC now; a transfer over it is queued, not refused, and anyone can complete it once the rate-limit window has passed.

Who can change it: the owner, a Safe that needs three of five signatures, can add transceivers and raise the threshold, so that a forged Wormhole message alone no longer counts. It can also upgrade the manager. So a shorter way in is three keys of that Safe (own-verifier).

Rating: the fix is a second verifier that checks post-quantum signatures, once one exists ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 209 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xc037cb22c7b053dee9bbfc404ce9b8e55730a36a
- EIP-1967 admin slot empty; the manager's own upgrade(address) lets its owner upgrade it (upgrade)
- Sourcify for 0xe334fe70a1049a9759d72676ce745ff7da7a04cb: verified, name ProxyForUpgradeable
- Sourcify for 0xc037cb22c7b053dee9bbfc404ce9b8e55730a36a: verified, name NttManager
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the manager itself holds. What the minted tokens would sell for was not measured.
- The run writes test-key addresses into the current guardian set's storage, standing in for an attacker who derived the guardians' keys. With one signature fewer than the quorum the delivery is refused ("no quorum").
- Creditcoin is the only peer chain among Wormhole's ids 1 to 89.
- Where forged CTC can go: its home contract on Creditcoin locks 1,001,325 WCTC and pays them out to whoever sends CTC home, with no further key (home, run on 2 January 2027). At market price that is about $73,000, which no feed here checks.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who read every route, the shorter way in and where forged tokens can go (#7458).
