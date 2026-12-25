---
id: nttmanager-8cc2bc32-guardian-signatures
format: 2
title: "WUD bridge releases locked tokens on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged messages release locked WUD; the owner can swap the transceiver, and the guardians their keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8cc2bc323d5d113ca3d199a416e59da32679c7b7"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8cc2bc323d5d113ca3d199a416e59da32679c7b7#code
  proxy_of: "0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7d2da39a0cfbf08667c9bd3cb1edc72d39ebb85f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add a transceiver with post-quantum checks and raise the threshold, or ask Wormhole's guardians to change keys."
evidence_level: source
checks:
- id: "transceivers"
  call: "0x8cc2bc323d5d113ca3d199a416e59da32679c7b7"
  fn: "getTransceivers()(address[])"
  is: ["0x7982cb2778971c9c9c22185984cdc963a5f54624"]
  says: "the manager trusts only this transceiver"
  for: [what, evidence-1]
- id: "threshold"
  call: "0x8cc2bc323d5d113ca3d199a416e59da32679c7b7"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver's approval is enough"
  for: [what, evidence-1, justification]
- id: "t-core"
  call: "0x7982cb2778971c9c9c22185984cdc963a5f54624"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the Wormhole transceiver's verifier is the core bridge"
  for: [what, evidence-1]
- id: "mode"
  call: "0x8cc2bc323d5d113ca3d199a416e59da32679c7b7"
  fn: "getMode()(uint8)"
  is: 0
  says: "the manager pays out tokens it has locked"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x5fdcd48f09fb67de3d202cd854b372aec1100ed5"
  fn: "symbol()(string)"
  is: "WUD"
  says: "the token is WUD"
  for: [what, evidence-1]
- id: "approved"
  source: "0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f"
  file: "src/NttManager/ManagerBase.sol"
  line: 170
  has: "if (!isMessageApproved(digest)) {"
  says: "a transfer runs only once enough transceivers approved it"
  for: [evidence-1, notes]
- id: "pay"
  source: "0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f"
  file: "src/NttManager/NttManager.sol"
  line: 662
  has: "IERC20(token).safeTransfer(recipient, untrimmedAmount);"
  says: "the token goes to the recipient named in the message"
  for: [what, evidence-1, justification]
- id: "t-verify"
  source: "0x9030bf1d3dca1da603ae2e226449dd00c73d38b0"
  file: "src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol"
  line: 148
  has: "wormhole.parseAndVerifyVM(encodedMessage);"
  says: "the transceiver has the core bridge verify each message"
  for: [what, evidence-1]
- id: "set-transceiver"
  source: "0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f"
  file: "src/NttManager/ManagerBase.sol"
  line: 361
  has: "function setTransceiver("
  says: "the owner can add or replace a transceiver"
  for: [action, justification, notes]
- id: "custody"
  call: "0x5fdcd48f09fb67de3d202cd854b372aec1100ed5"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8cc2bc323d5d113ca3d199a416e59da32679c7b7"]
  is: 167517377885354136300
  says: "the WUD in the manager's custody at the block"
  for: [what, notes]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [evidence-3, notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [evidence-3, justification]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [evidence-3, justification, action]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [evidence-3, notes]
- id: "do-upgrade"
  call: "0x8cc2bc323d5d113ca3d199a416e59da32679c7b7"
  data: "0x0900f0100000000000000000000000009c4665075d5f1f6e72dfe9599e007c1f0ec1412f"
  from: "0x7d2da39a0cfbf08667c9bd3cb1edc72d39ebb85f"
  is: "0x"
  says: "an upgrade passes when the owner calls it"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0x8cc2bc323d5d113ca3d199a416e59da32679c7b7"
  data: "0x0900f0100000000000000000000000009c4665075d5f1f6e72dfe9599e007c1f0ec1412f"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "unlock"
  source: "0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f"
  file: "src/NttManager/NttManager.sol"
  line: 662
  has: "IERC20(token).safeTransfer(recipient, untrimmedAmount);"
  says: "in locking mode the manager transfers the token it holds to the recipient"
  for: [whose]
- id: "upgrade"
  source: "0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f"
  file: "src/NttManager/ManagerBase.sol"
  line: 331
  has: "function upgrade("
  says: "only the owner can upgrade the manager"
  for: [upgradeable]
- id: "owner"
  call: "0x8cc2bc323d5d113ca3d199a416e59da32679c7b7"
  fn: "owner()(address)"
  is: "0x7d2da39a0cfbf08667c9bd3cb1edc72d39ebb85f"
  says: "the manager's owner is Wormhole's governance executor"
  for: [admin]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verified source shows the manager paying out on the transceivers' approvals, the custody balance is read at the block, and the dead owner means no call reconfigures or upgrades the manager"
  claims: "56dde61f65364e35d461080f0851d9f259bf613a5279a03c768f7bbb52d57c27"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payout or release path is checked at the block, and the rating now follows R1/R2 (the owner, 2026-12-25): the forgeable signers paying the pool out is not a fix, and the fix the card names is the contract's own administration"
  claims: "7093bdd7890d6c822601858d79ed1a03bb554bf7076a4e694a88366d57cb1ecf"
related:
- wormhole-98f3c9e6-guardian-signatures
- nttmanager-8cc2bc32-rotate-signer-before-migrating
---

## What happens

This manager locks WUD for other chains and pays it out when a transfer message arrives. Its only transceiver asks Wormhole's core bridge, which accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 keys can take the WUD this manager has locked.

## Evidence

- [The manager](https://etherscan.io/address/0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f#code) pays out WUD to the recipient in a message once its Wormhole transceiver has approved it.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

The transceiver's receiveMessage calls the core bridge's parseAndVerifyVM and hands the payload to the manager, which counts the approval. executeMsg then pays the token to the recipient in the payload. Transfers above the inbound rate limit are queued and can be completed later, so the limit delays a theft. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The core bridge's address is fixed in the transceiver, and the manager's owner is the dead address, so no call reconfigures it or upgrades it; the manager has no pause. Rated MEDIUM (exposure rubric, step 3): the fix is the owner's setTransceiver, threshold and upgrade — the manager's own administration, which ends the forgery (R1/R2, the owner, 2026-12-25); the guardians changing their own keys is not a fix, they are not this contract's administration.

### Checks

- eth_getCode at block 26,700,000: 209 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0x8cc2bc323d5d113ca3d199a416e59da32679c7b7: verified, name ERC1967Proxy
- Sourcify for 0x9c4665075d5f1f6e72dfe9599e007c1f0ec1412f: verified, name NttManager
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the rate limit stopping a theft: queued transfers complete after a delay.
- Ruled out: a balance-move simulation of the release: the transceiver's entry needs Wormhole's relayer contract as sender, which a wrapped call cannot be, so the payout proof is the verified source beside the custody balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the custody balance and the dead owner read at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
- 2026-12-25: rated by R1/R2, the owner, 2026-12-25: the guardians' key rotation is not a fix; the fix is the owner's transceiver, threshold and upgrade, the manager's own administration.
