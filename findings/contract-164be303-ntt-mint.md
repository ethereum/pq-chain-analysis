---
id: contract-164be303-ntt-mint
format: 2
title: "Forged Wormhole messages mint WCT without backing"
status: confirmed
severity: MEDIUM
justification: "13 forged guardian keys mint WCT at will; the owner can add a second verifier once a post-quantum one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x164be303480f542336be0bbe0432a13b85e6fd1b#code
  proxy_of: "0xaf6775d329b6fb20cb6df29ffe9e21ffbd34a7fd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x398a2749487b2a91f2f543c01f7afd19aee4b6b0"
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
  source: "0x2bbacb406d043d93997344f28a74a25069f3e9e3"
  file: "src/NttManager/NttManager.sol"
  line: 637
  has: "INttToken(token).mint(recipient, untrimmedAmount);"
  says: "in burning mode a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  fn: "token()(address)"
  is: "0xef4461891dfb3ac8572ccf7c794664a8dd927945"
  says: "the token it mints, WCT"
  for: [what]
- id: "mode"
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  fn: "getMode()(uint8)"
  is: 1
  says: "burning mode: it mints on arrival"
  for: [what, evidence-1]
- id: "not-paused"
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  fn: "isPaused()(bool)"
  is: false
  says: "the manager is not paused"
  for: [notes]
- id: "transceivers"
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  fn: "getTransceivers()(address[])"
  is: ["0x3cb1d3a449a868dd8bf8f8928408836543fe2a68"]
  says: "its transceivers"
  for: [what, evidence-2]
- id: "threshold"
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver approval is enough"
  for: [what, evidence-2, justification]
- id: "core"
  call: "0x3cb1d3a449a868dd8bf8f8928408836543fe2a68"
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
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  fn: "getPeer(uint16)((bytes32,uint8))"
  args: [30]
  is: ["0x000000000000000000000000164be303480f542336be0bbe0432a13b85e6fd1b", 18]
  says: "a peer manager is set for Base"
  for: [what, notes]
- id: "peer-transceiver"
  call: "0x3cb1d3a449a868dd8bf8f8928408836543fe2a68"
  fn: "getWormholePeer(uint16)(bytes32)"
  args: [30]
  is: "0x0000000000000000000000003cb1d3a449a868dd8bf8f8928408836543fe2a68"
  says: "and the peer transceiver whose messages count"
  for: [notes]
- id: "inbound-capacity"
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  fn: "getCurrentInboundCapacity(uint16)(uint256)"
  args: [30]
  is: 184467440737095516150000000000
  says: "what can arrive from Base now without waiting"
  for: [notes]
- id: "queue-complete"
  source: "0x2bbacb406d043d93997344f28a74a25069f3e9e3"
  file: "src/NttManager/NttManager.sol"
  line: 302
  has: "function completeInboundQueuedTransfer("
  says: "a queued transfer is completed by a public call once its wait is over"
  for: [notes]
- id: "owner"
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  fn: "owner()(address)"
  is: "0x398a2749487b2a91f2f543c01f7afd19aee4b6b0"
  says: "its owner"
  for: [justification, action, notes]
- id: "owner-safe"
  call: "0x398a2749487b2a91f2f543c01f7afd19aee4b6b0"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "a Safe that needs five signatures"
  for: [notes]
- id: "switch"
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x398a2749487b2a91f2f543c01f7afd19aee4b6b0"
  is: "0x"
  says: "the owner sets how many transceivers must approve"
  for: [justification, action]
- id: "switch-other"
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  data: "0xe5a986030000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [notes]
- id: "supply"
  call: "0xef4461891dfb3ac8572ccf7c794664a8dd927945"
  fn: "totalSupply()(uint256)"
  is: 4467377774163880000000000
  says: "the supply here is 4,467,377 WCT"
  for: [evidence-3, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/run-1.txt"
  says: "the run on a fork: minted with test guardian keys, refused one signature short"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/NttMinters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: code-compared
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/05a609d482d4cddd69e1b0a92a2290fe8f55e49e/minter-homes-7458/README.md"
  says: "its whole code against the verified contract: only the token, its own address and its deployer differ"
  for: [evidence-1, notes]
- id: upgrade
  source: "0x2bbacb406d043d93997344f28a74a25069f3e9e3"
  file: "src/NttManager/ManagerBase.sol"
  lines: [323, 325]
  has: "function upgrade( address newImplementation ) external onlyOwner {"
  says: "the owner can upgrade the manager"
  for: [upgradeable, admin, action, notes]
- id: peer-solana
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  fn: "getPeer(uint16)((bytes32,uint8))"
  args: [1]
  is: ["0x0bc1cd9e45699dfd87c00a56298dc722f90132715ea5ba7a505e45bc5bc1297b", 9]
  says: "a peer manager is set for Solana"
  for: [notes]
- id: peer-optimism
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  fn: "getPeer(uint16)((bytes32,uint8))"
  args: [24]
  is: ["0x000000000000000000000000164be303480f542336be0bbe0432a13b85e6fd1b", 18]
  says: "a peer manager is set for OP Mainnet"
  for: [notes]
- id: home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/05a609d482d4cddd69e1b0a92a2290fe8f55e49e/minter-homes-7458/README.md"
  says: "the other ends, on OP Mainnet, Base and Solana, mint WCT too; none locks it"
  for: [notes]
- id: own-verifier
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  data: "0x203e4a9b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x398a2749487b2a91f2f543c01f7afd19aee4b6b0"
  is: "0x"
  says: "the owner can add another transceiver, and one approval is enough"
  for: [what, justification, notes]
- id: own-verifier-other
  call: "0x164be303480f542336be0bbe0432a13b85e6fd1b"
  data: "0x203e4a9b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: owner-list
  call: "0x398a2749487b2a91f2f543c01f7afd19aee4b6b0"
  fn: "getOwners()(address[])"
  is: ["0x4fb41681ecc4594da6f6172e6c913b1831797d3d", "0x18b8767ef78caf3c72664ce72d8fb5273fe88a8e", "0xa9a6c7986f8e785f8c8067f24c536917a89e04f9", "0xd6b4e054c9a2fc21f8b94764df3a7f4cedaa6f3c", "0xd6612b736c277a2fee3dc114a8b602ae5d5de4d0", "0xe70a44002f53e5093e6b87eb934032d0e8aa83f5", "0x348b67ab64205e5b520291ba6e402e6543a209bf"]
  says: "the owners of that Safe"
  for: [what, notes]
- id: owner-list-1
  code: "0x4fb41681ecc4594da6f6172e6c913b1831797d3d"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: owner-list-2
  code: "0x18b8767ef78caf3c72664ce72d8fb5273fe88a8e"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: owner-list-3
  code: "0xa9a6c7986f8e785f8c8067f24c536917a89e04f9"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: owner-list-5
  code: "0xd6612b736c277a2fee3dc114a8b602ae5d5de4d0"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: owner-list-6
  code: "0xe70a44002f53e5093e6b87eb934032d0e8aa83f5"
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
  note: "tools/verify_card.py, another model, from --prepare: WCT: 13 of 19 guardians on all three routes, run mints the supply again; a 5-of-7 Safe can add a verifier or upgrade; code compared with the verified manager; 5 of those Safe keys suffice"
  claims: "28681042c9a1648d4eae4393ff69176169b04af86c2f3d4967ff06d3a977f99f"
related: []
---

## What happens

This Wormhole NTT manager mints WCT on transfers from Base and two other chains. Wormhole accepts the message once 13 of its 19 guardians sign it with ECDSA keys. A quantum attacker needs 13 of those keys to mint at will, or five keys of the owner Safe, which can first add a verifier of its own.

## Evidence

- [The manager](https://etherscan.io/address/0x164be303480f542336be0bbe0432a13b85e6fd1b#code), which runs [verified code](https://etherscan.io/address/0x2bbacb406d043d93997344f28a74a25069f3e9e3#code), is in burning mode: it mints what a delivered transfer states.
- Its only [transceiver](https://etherscan.io/address/0x3cb1d3a449a868dd8bf8f8928408836543fe2a68#readContract) takes what the [Wormhole core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) verifies: 13 of 19 guardian signatures.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0ab04ecf7f6394caea8867c180a180ed6105dad4/ntt-minters/run-1.txt), test guardian keys mint 4,467,377 WCT, the whole supply here again; with 12 signatures, nothing.

## Reviewer notes

### Mechanism

receiveMessage on the transceiver 0x3cb1d3a4 calls parseAndVerifyVM on Wormhole's core bridge, which recovers each guardian signature with ecrecover (Messages.sol line 93) and needs 13 of the 19 guardians of set 8. The transceiver checks that the message comes from its peer transceiver for the chain and hands it to the manager; one approval meets the threshold, so the manager mints WCT in the same call (NttManager.sol line 637). The inbound limit from Base allows 184,467,440,737 WCT now; a transfer over it is queued, not refused, and anyone can complete it once the rate-limit window has passed.

Who can change it: the owner, a Safe that needs five of seven signatures, can add transceivers and raise the threshold, so that a forged Wormhole message alone no longer counts. It can also upgrade the manager. So a shorter way in is five keys of that Safe (own-verifier).

Rating: the fix is a second verifier that checks post-quantum signatures, once one exists ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 209 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xaf6775d329b6fb20cb6df29ffe9e21ffbd34a7fd
- EIP-1967 admin slot empty; the manager's own upgrade(address) lets its owner upgrade it (upgrade)
- Sourcify and Etherscan (a Similar Match only) for 0x164be303480f542336be0bbe0432a13b85e6fd1b: not verified; Etherscan shows only a Similar Match of 0x2bac47bcb99eec5099ec7e51402dc193139d5318, a lead
- Sourcify and Etherscan (a Similar Match only) for 0xaf6775d329b6fb20cb6df29ffe9e21ffbd34a7fd: not verified; Etherscan shows only a Similar Match of 0x2bbacb406d043d93997344f28a74a25069f3e9e3, a lead
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the manager itself holds. What the minted tokens would sell for was not measured.
- The run writes test-key addresses into the current guardian set's storage, standing in for an attacker who derived the guardians' keys. With one signature fewer than the quorum the delivery is refused ("no quorum").
- Not run: the other peer chains, Solana and OP Mainnet. The same guardians sign for them (peer-solana, peer-optimism).
- Its code has no verified source of its own. Its 24,066 bytes differ from the verified NttManager 0x2bbacb40 only in the token, its own address and the account that deployed it (code-compared). So that source is cited.
- Where forged WCT can go: nowhere that pays out something else. OP Mainnet, Base and Solana burn and mint too (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who read every route, the shorter way in and where forged tokens can go (#7458).
