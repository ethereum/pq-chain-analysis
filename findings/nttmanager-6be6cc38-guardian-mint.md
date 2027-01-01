---
id: nttmanager-6be6cc38-guardian-mint
format: 2
title: "LOOPIN could be minted on forged Wormhole guardian signatures once unpaused"
status: confirmed
severity: MEDIUM
justification: "13 forged keys mint LOOPIN once the owner unpauses; a second verifier fixes it once a post-quantum one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6be6cc3825f29ebbd014487b30512984b2c0cdf3#code
  proxy_of: "0x11ab712b2ff5ed780c6c8ea52dfc74145fc2df4b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4f4793788bd76bbbdcfa6abdd7cad2be273f6da7"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add a post-quantum transceiver and raise the threshold to 2 before unpausing, once one exists."
evidence_level: executed
checks:
- id: token
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  fn: "token()(address)"
  is: "0x975da7b2325f815f1de23c8b68f721fb483b8071"
  says: "the manager's token is LOOPIN"
  for: [what, evidence-1]
- id: mode
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  fn: "getMode()(uint8)"
  is: 1
  says: "the manager mints and burns its token"
  for: [what, evidence-1]
- id: minter
  call: "0x975da7b2325f815f1de23c8b68f721fb483b8071"
  fn: "minter()(address)"
  is: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  says: "LOOPIN lets the manager mint"
  for: [what, notes]
- id: mint
  source: "0x11ab712b2ff5ed780c6c8ea52dfc74145fc2df4b"
  file: "src/NttManager/NttManager.sol"
  line: 530
  has: 'INttToken(token).mint(recipient, untrimmedAmount);'
  says: "a delivered transfer mints the amount it states"
  for: [what, notes]
- id: supply
  call: "0x975da7b2325f815f1de23c8b68f721fb483b8071"
  fn: "totalSupply()(uint256)"
  is: 3649151130455120000000000
  says: "3,649,151 LOOPIN exist on Ethereum"
  for: [evidence-1, notes]
- id: transceivers
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  fn: "getTransceivers()(address[])"
  is: ["0x42e3ec587de57b2b28c054df785a863e3a1b55cf"]
  says: "it has one transceiver"
  for: [what, evidence-2]
- id: threshold
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one approval passes a message"
  for: [what, evidence-2]
- id: core
  call: "0x42e3ec587de57b2b28c054df785a863e3a1b55cf"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the transceiver checks messages with Wormhole's core bridge"
  for: [what, evidence-2]
- id: quorum
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: [19]
  is: 13
  says: "a message needs 13 of 19 guardians"
  for: [what, evidence-2]
- id: core-impl
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the code the core bridge runs"
  for: [notes]
- id: recover
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "it recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification, notes]
- id: guardians
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getGuardianSet(uint32)((address[],uint32))"
  args: [8]
  is: [["0x5893b5a76c3f739645648885bdccc06cd70a3cd3", "0xff6cb952589bde862c25ef4392132fb9d4a42157", "0x114de8460193bdf3a2fcf81f86a09765f4762fd1", "0x107a0086b32d7a0977926a205131d8731d39cbeb", "0x8c82b2fd82faed2711d59af0f2499d16e726f6b2", "0xd6f87b891281c60ca7bfa29f6e0841ccc44bea47", "0x938f104aeb5581293216ce97d771e0cb721221b1", "0xf3ea0ad4ffb5a178ae4ebc21861651b25bdcbb91", "0x9d16870160e703324d057c3361c34c5befba2c34", "0x000ac0076727b35fbea2dac28fee5ccb0fea768e", "0xfcdfb20f61b97344b2f96cf5c27054641349dbbf", "0x9f7b6d72f80eb007ed4d2171cd3845beb8c095d1", "0xd2cc37a4dc036a8d232b48f62cdd4731412f4890", "0xda798f6896a3331f64b48c12d1d57fd9cbe70811", "0x19f2632345169199706289289ca794b14b30fd26", "0x3f851ad586a47cef8d04748f33ab0d71395f06b4", "0x178e21ad2e77ae06711549cfbb1f9c7a9d8096e8", "0x7899ceab1dc961dae9defdb7a4f521269a5448fc", "0x61d9800f9fcb4160fb0c6cf3a0902592bac2b434"], 0]
  says: "guardian set 8 has 19 keys and does not expire"
  for: [what, evidence-2]
- id: peer
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  fn: "getPeer(uint16)((bytes32,uint8))"
  args: [1]
  is: ["0x0ba58c3e10c09af9f6b27134e4dc1ec3e7c11ba08c1478094cb709a330e172b4", 9]
  says: "it has a peer on Solana"
  for: [what, notes]
- id: paused
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  fn: "isPaused()(bool)"
  is: true
  says: "the manager is paused today"
  for: [what, notes]
- id: receive-paused
  source: "0x11ab712b2ff5ed780c6c8ea52dfc74145fc2df4b"
  file: "src/NttManager/NttManager.sol"
  line: 185
  has: ') external onlyTransceiver whenNotPaused {'
  says: "a paused manager refuses a delivered message"
  for: [what, notes]
- id: owner
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  fn: "owner()(address)"
  is: "0x4f4793788bd76bbbdcfa6abdd7cad2be273f6da7"
  says: "the owner of the manager"
  for: [what, justification, action, evidence-3, admin, notes]
- id: unpause-line
  source: "0x11ab712b2ff5ed780c6c8ea52dfc74145fc2df4b"
  file: "src/NttManager/ManagerBase.sol"
  line: 315
  has: 'function unpause() public onlyOwner {'
  says: "only the owner unpauses it"
  for: [what, evidence-3, notes]
- id: unpause
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  data: "0x3f4ba83a"
  from: "0x4f4793788bd76bbbdcfa6abdd7cad2be273f6da7"
  is: "0x"
  says: "called by the owner, unpause succeeds"
  for: [what, evidence-3, notes]
- id: unpause-other
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  data: "0x3f4ba83a"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: owner-key
  code: "0x4f4793788bd76bbbdcfa6abdd7cad2be273f6da7"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-3, notes]
- id: owner-sent
  nonce: "0x4f4793788bd76bbbdcfa6abdd7cad2be273f6da7"
  min: 41
  says: "transactions it has sent"
  for: [notes]
- id: add-transceiver
  source: "0x11ab712b2ff5ed780c6c8ea52dfc74145fc2df4b"
  file: "src/NttManager/ManagerBase.sol"
  line: 332
  has: 'function setTransceiver(address transceiver) external onlyOwner {'
  says: "the owner can add a transceiver"
  for: [justification, action, evidence-3]
- id: set-threshold
  source: "0x11ab712b2ff5ed780c6c8ea52dfc74145fc2df4b"
  file: "src/NttManager/ManagerBase.sol"
  line: 375
  has: 'function setThreshold(uint8 threshold) external onlyOwner {'
  says: "and raise the number of approvals a message needs"
  for: [justification, action, evidence-3]
- id: upgrade
  source: "0x11ab712b2ff5ed780c6c8ea52dfc74145fc2df4b"
  file: "src/NttManager/ManagerBase.sol"
  line: 306
  has: 'function upgrade(address newImplementation) external onlyOwner {'
  says: "the owner can upgrade the manager"
  for: [upgradeable, admin, notes]
- id: limit
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  fn: "getCurrentInboundCapacity(uint16)(uint256)"
  args: [1]
  is: 1000000000000000000
  says: "one message can bring 1 LOOPIN at once"
  for: [what, notes]
- id: duration
  call: "0x6be6cc3825f29ebbd014487b30512984b2c0cdf3"
  fn: "rateLimitDuration()(uint64)"
  is: 86400
  says: "a larger message waits 24 hours"
  for: [what, notes]
- id: queued
  source: "0x11ab712b2ff5ed780c6c8ea52dfc74145fc2df4b"
  file: "src/NttManager/NttManager.sol"
  line: 260
  has: '_mintOrUnlockToRecipient(digest, queuedTransfer.recipient, queuedTransfer.amount, false);'
  says: "a queued message is paid in full after the wait"
  for: [what, notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/f713c80e1674acbf263599957059a67f706009d9/message-minters-below/run-8.txt"
  says: "the run on a fork: refused while paused; once unpaused, minted with 13 test keys and refused with 12"
  for: [what, evidence-1, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/f713c80e1674acbf263599957059a67f706009d9/message-minters-below/MintersBelow8.t.sol"
  says: "the test that made it"
  for: [evidence-1, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read: paused today, the owner key can unpause, one transceiver on Wormhole's 13 of 19, ecrecover line (added), queue pays after a day; the run mints once unpaused and refuses 12 signatures"
  claims: "87d2fb65351da4ba76420bbf6b4a39af0e091c6d37f455d329c66389a0d7c727"
related: []
---

## What happens

This Wormhole NTT manager mints LOOPIN on messages from Solana. It is paused today, and its owner, a plain key, can unpause it in one call. Then Wormhole accepts a message once 13 of its 19 guardians sign it with ECDSA keys, and a quantum attacker with 13 keys mints LOOPIN, paid after a day.

## Evidence

- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/f713c80e1674acbf263599957059a67f706009d9/message-minters-below/run-8.txt), once the owner unpauses, 13 test keys make [the manager](https://etherscan.io/address/0x6be6cc3825f29ebbd014487b30512984b2c0cdf3) mint 3,649,151 LOOPIN, as many as existed, a day later; with 12, nothing.
- Its only [transceiver](https://etherscan.io/address/0x42e3ec587de57b2b28c054df785a863e3a1b55cf#code) accepts what the [Wormhole core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b#code) verifies: 13 of 19 guardian signatures.
- Its [owner](https://etherscan.io/address/0x4f4793788bd76bbbdcfa6abdd7cad2be273f6da7), a plain key, can unpause it, and can add a second transceiver and require both.

## Reviewer notes

### Mechanism

receiveMessage on the transceiver calls parseAndVerifyVM on Wormhole's core bridge, which recovers each guardian signature with ecrecover. The transceiver then hands the message to the manager. One approval meets the threshold. The manager is paused, so it refuses the message today; its owner 0x4f479378 can unpause it, and then the manager mints the token. A message above the inbound limit of 1 LOOPIN is queued and paid in full after 24 hours. The simulated message comes from Wormhole chain 1 (Solana).

Who can change it: 0x4f479378, a plain account, owns the manager. It has sent 41 transactions.

Rating: the route is shut today, but its owner can reopen it with one call, so it is rated as open. The owner adds a transceiver and raises the threshold, but no transceiver checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM. The guardians are an outside party.

### Checks

- eth_getCode at block 26,738,500: 209 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x11ab712b2ff5ed780c6c8ea52dfc74145fc2df4b
- EIP-1967 admin slot empty; the implementation's upgrade() is onlyOwner, so the owner upgrades it (check upgrade)
- Sourcify for 0x6be6cc3825f29ebbd014487b30512984b2c0cdf3: verified, name ERC1967Proxy
- Sourcify for 0x11ab712b2ff5ed780c6c8ea52dfc74145fc2df4b: verified, name NttManager
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- The simulation replaces the first 13 of the 19 guardian keys with test keys and nothing else; every contract runs its real code.
- `value.usd` is what the contract itself holds. The run minted 3,649,151 LOOPIN; what they would sell for was not measured.
- Refused in the run: the message while paused, and with 12 signatures once unpaused.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611), fifth batch; judgment, checks and run written.
