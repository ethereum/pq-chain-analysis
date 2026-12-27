---
id: contract-755d0e80-signer-quorum
format: 2
title: "UNI NTT manager releases locked UNI on forgeable Wormhole guardian keys"
status: confirmed
severity: HIGH
justification: "Forged guardian keys release the UNI; its owner acts only on a message that 13 of the 19 guardians sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x755d0e80b038d10a2e44f128276f3f0a8428c4ee"
  name:
  project:
  label:
  code: bytecode
  code_url: "https://etherscan.io/address/0x755d0e80b038d10a2e44f128276f3f0a8428c4ee#code"
  proxy_of: "0x56812412a3eeb92c97e2bd92855d8158544f9933"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
value:
  usd: 365947
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the guardians approve a transceiver that checks post-quantum signatures, then remove this one."
evidence_level: source
checks:
- id: "transceivers"
  call: "0x755d0e80b038d10a2e44f128276f3f0a8428c4ee"
  fn: "getTransceivers()(address[])"
  is: ["0x6a266e80dfbb605b999de0c1554eb223efd664e8"]
  says: "its only transceiver is the Wormhole transceiver"
  for:
  - what
  - evidence-1
- id: "threshold"
  call: "0x755d0e80b038d10a2e44f128276f3f0a8428c4ee"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver's attestation approves a message"
  for:
  - what
  - evidence-1
- id: "t-core"
  call: "0x6a266e80dfbb605b999de0c1554eb223efd664e8"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the transceiver verifies messages with Wormhole's core bridge"
  for:
  - what
  - evidence-1
- id: "t-verify"
  source: "0x86c9072d2e177a53debe63b2cffc2d63e106a3c2"
  file: "src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol"
  line: 148
  has: "wormhole.parseAndVerifyVM(encodedMessage);"
  says: "the transceiver accepts a message only after the core bridge verifies it"
  for:
  - what
  - evidence-1
- id: "approved"
  source: "0x56812412a3eeb92c97e2bd92855d8158544f9933"
  file: "src/NttManager/ManagerBase.sol"
  line: 170
  has: "if (!isMessageApproved(digest)) {"
  says: "a transfer runs only once the message is approved by enough transceivers"
  for:
  - what
- id: "mode"
  call: "0x755d0e80b038d10a2e44f128276f3f0a8428c4ee"
  fn: "getMode()(uint8)"
  is: 0
  says: "the manager runs in locking mode: it pays out tokens it holds"
  for:
  - what
- id: "unlock"
  source: "0x56812412a3eeb92c97e2bd92855d8158544f9933"
  file: "src/NttManager/NttManager.sol"
  line: 650
  has: "IERC20(token).safeTransfer(recipient, untrimmedAmount);"
  says: "in locking mode the manager transfers the token it holds to the recipient"
  for:
  - what
- id: "symbol"
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: "symbol()(string)"
  is: "UNI"
  says: "the token is UNI"
  for:
  - what
  - evidence-3
- id: "balance"
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: "balanceOf(address)(uint256)"
  args: ["0x755d0e80b038d10a2e44f128276f3f0a8428c4ee"]
  is: "81466308582270000000000"
  says: "the manager holds 81,466.31 UNI"
  for:
  - what
  - evidence-3
  - whose
- id: "set-transceiver"
  source: "0x56812412a3eeb92c97e2bd92855d8158544f9933"
  file: "src/NttManager/ManagerBase.sol"
  line: 361
  has: "function setTransceiver("
  says: "only the owner can add or replace a transceiver"
  for:
  - action
- id: "upgrade"
  source: "0x56812412a3eeb92c97e2bd92855d8158544f9933"
  file: "src/NttManager/ManagerBase.sol"
  line: 331
  has: "function upgrade("
  says: "only the owner can upgrade the manager"
  for:
  - upgradeable
  - action
  - justification
- id: "owner"
  call: "0x755d0e80b038d10a2e44f128276f3f0a8428c4ee"
  fn: "owner()(address)"
  is: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  says: "the manager's owner is Wormhole's governance executor"
  for:
  - what
  - justification
  - action
  - admin
- id: "verify"
  source: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  file: "src/wormhole/Governance.sol"
  line: 119
  has: "wormhole.parseAndVerifyVM(encodedVM);"
  says: "the executor acts only after the Wormhole core verifies a guardian message"
  for:
  - what
  - justification
- id: "core"
  bytecode: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  has: "98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the executor code embeds the Wormhole core contract as the verifier it calls"
  for:
  - notes
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the Wormhole core recovers each guardian signature with ecrecover"
  for:
  - what
  - evidence-2
  - justification
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "19 guardians need 13 signatures"
  for:
  - what
  - evidence-2
- id: "fix-quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "any message that changes the check needs 13 of the 19 guardians"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: one Wormhole transceiver at threshold 1, locking mode, the core's 13-of-19 ecrecover, 81,466 UNI held, and the governance executor as owner; MEDIUM by step 3, a governance vote."
  claims: "5cc7e54bdf8457f606009dd1782ac377bb4c2016bcdd47fd87d008506cb2cc07"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 17 checks re-ran ok at block 26,700,000: locking-mode manager pays out on one Wormhole transceiver's guardian quorum; owner is governance 0x23fea551, which acts only on 13 of 19 guardians."
  claims: "7534fae200a7173b0996cbee6df10b266af3a2ab309e6026e038f7314c50507f"
related:
- nttmanager-755d0e80-rotate-signer-before-migrating
---

## What happens

This Wormhole transfer manager holds UNI locked for other chains. It pays UNI out on a message that 13 of Wormhole's 19 guardians signed with ECDSA. A quantum attacker who derives 13 keys can send itself all of it, and can also act as the manager's owner.

## Evidence

- Its one [transceiver](https://etherscan.io/address/0x86c9072d2e177a53debe63b2cffc2d63e106a3c2#code) accepts a message only after the Wormhole core verifies the guardians' signatures; one approval releases the tokens.
- [The core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover and needs 13 of 19.
- The [manager](https://etherscan.io/address/0x755d0e80b038d10a2e44f128276f3f0a8428c4ee) holds 81,466 UNI.

## Reviewer notes

### Mechanism

The transceiver's receiveMessage calls wormhole.parseAndVerifyVM and hands the transfer to the manager, whose threshold is one; in locking mode it transfers UNI from its balance. setTransceiver and upgrade are the owner's; the owner is Wormhole's governance executor 0x23fea551, which runs any call 13 guardians sign. So the same keys also upgrade the manager. Rated HIGH (step 3; the owner's census session, 2026-12-26): only a message signed by 13 of the 19 independent guardians can fix it, and more than ten is many.

### Checks

- eth_getCode at block 26,700,000: 209 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x56812412a3eeb92c97e2bd92855d8158544f9933
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0x755d0e80b038d10a2e44f128276f3f0a8428c4ee: verified, name ERC1967Proxy
- Sourcify and Etherscan (a Similar Match only) for 0x56812412a3eeb92c97e2bd92855d8158544f9933: not verified; Etherscan shows only a Similar Match of 0x069fcf6eff75ef8d6604fbb3f079358c832433bc, a lead
- value at block 26,700,000: 0.00 ETH + 1 priced token = $365,947
- Ruled out: another transceiver or a threshold above one.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5268) on the archive node and Etherscan; MEDIUM holds under R1/R2 (the owner, 2026-12-25): the fix, a post-quantum transceiver, is a vote of Wormhole's governance, the manager's own administration.
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): the owner acts only on what 13 of the 19 guardians sign.
