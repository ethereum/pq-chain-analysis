---
id: nttmanager-0b6ba3bc-rotate-signer-before-migrating
format: 2
title: NTT manager transfers stop if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' tokens lock for good; only guardians can upgrade the core."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0b6ba3bc9388f4d87e51402fb81bf04b71507d92"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b6ba3bc9388f4d87e51402fb81bf04b71507d92#code
  proxy_of: "0x15cb5cce95f3f2d8115ea09175500c6f71041e5f"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x000000000000000000000000000000000000dead"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Have Wormhole's guardians upgrade the core's signature check, or install a new set, before seven guardians' accounts take real code."
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the contract verifies its messages through the fixed Wormhole core, whose 13-of-19 guardian ECDSA quorum anyone submits; no direct setter replaces that verifier, so users cannot make migrated guardians vouch (third-party); seven migrations stop the path; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "72a9d5ab614891821986e4d62140e3c73f05904de20e697fd560000d7c40605d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH, on the reading that signers replacing their own keys count: 13 of 19 guardians install a new set with no single key needed (replace-set, replace-current); the owner is dead (owner-code). Checks re-ran."
  claims: "551a76279d07ec30448de8ad297d11f0ee5b3d0f2831eca553315416290c4fa8"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks and the header facts re-ran ok at the card's block (ref checks are written records). The contract's Wormhole verifier is fixed (no setter or upgrade, or an owner that is dead, zero or cannot replace it, as its checks show), so only the guardians' own guardian-set upgrade could prevent the loss. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "6d6e59b24e10fd45f90eb9576d1fe29ae6036b89218fc16b42aaaefe31cac2c3"
related: []
unfixed: third-party
checks:
- id: core-upgrade
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  line: 27
  has: 'function submitContractUpgrade(bytes memory _vm) public {'
  says: a governance message that the guardians sign installs new code in the core
  for:
  - justification
  - action
  - notes
- id: core-upgrade-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/19c080520c3f6cfc33b52b5ad0fc9ce9712fb84f/verifier-upgrades/README.md'
  says: on a fork, 13 of 19 stand-in guardians upgrade the core and its answers then come from the new code; 12 are refused
  for:
  - justification
  - action
  - notes
- id: impl
  storage: '0x0b6ba3bc9388f4d87e51402fb81bf04b71507d92'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000015cb5cce95f3f2d8115ea09175500c6f71041e5f'
  says: 'the manager runs this implementation'
  for:
  - what
- id: transceivers
  call: '0x0b6ba3bc9388f4d87e51402fb81bf04b71507d92'
  fn: getTransceivers()(address[])
  is:
  - '0xaead87b2a10c11ed8ef1267365034b671d7397cb'
  - '0x6de3abc4a670da7aedb80eddbe8284f0ebddcbb4'
  says: 'the manager trusts these transceivers'
  for:
  - what
  - evidence-1
- id: threshold
  call: '0x0b6ba3bc9388f4d87e51402fb81bf04b71507d92'
  fn: getThreshold()(uint8)
  is: 2
  says: 'this many transceiver attestations are required'
  for:
  - what
  - evidence-1
- id: t-core-0
  call: '0xaead87b2a10c11ed8ef1267365034b671d7397cb'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the Wormhole transceiver verifies with Wormhole core'
  for:
  - what
  - evidence-1
- id: t-verify-0
  source: '0x6763572fb405bc6adf900e08ad79d0ecc89e4ab3'
  file: src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol
  line: 148
  has: 'wormhole.parseAndVerifyVM(encodedMessage);'
  says: 'the transceiver accepts a message only after the core verifies it'
  for:
  - what
  - evidence-1
- id: mode
  call: '0x0b6ba3bc9388f4d87e51402fb81bf04b71507d92'
  fn: getMode()(uint8)
  is: 0
  says: 'the manager runs in locking mode'
  for:
  - what
  - evidence-2
- id: unlock
  source: '0x15cb5cce95f3f2d8115ea09175500c6f71041e5f'
  file: src/NttManager/NttManager.sol
  line: 662
  has: 'IERC20(token).safeTransfer(recipient, untrimmedAmount);'
  says: 'locking mode pays out tokens the manager holds'
  for:
  - what
  - evidence-2
- id: set-transceiver
  source: '0x15cb5cce95f3f2d8115ea09175500c6f71041e5f'
  file: src/NttManager/ManagerBase.sol
  line: 361
  has: 'function setTransceiver('
  says: 'the owner can replace a transceiver'
  for:
  - action
  - notes
- id: upgrade
  source: '0x15cb5cce95f3f2d8115ea09175500c6f71041e5f'
  file: src/NttManager/ManagerBase.sol
  line: 331
  has: 'function upgrade('
  says: 'the owner can upgrade the manager'
  for:
  - upgradeable
  - admin
  - notes
- id: owner
  call: '0x0b6ba3bc9388f4d87e51402fb81bf04b71507d92'
  fn: owner()(address)
  is: '0x000000000000000000000000000000000000dead'
  says: 'the manager owner is this address'
  for:
  - what
  - justification
  - evidence-3
  - admin
  - upgradeable
- id: owner-code
  code: '0x000000000000000000000000000000000000dead'
  is: 'empty'
  says: 'the owner address has no code, so it cannot call the manager'
  for:
  - what
  - justification
  - evidence-3
- id: token
  call: '0x0b6ba3bc9388f4d87e51402fb81bf04b71507d92'
  fn: token()(address)
  is: '0x5fdcd48f09fb67de3d202cd854b372aec1100ed5'
  says: 'the manager locks this token'
  for:
  - what
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: 'if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){'
  says: 'the core recovers each guardian signature with ecrecover'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: '19 guardians need 13 signatures'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes
- id: replace-set
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the guardians install a new set in the Wormhole core with a signed message
  for:
  - justification
  - action
  - notes
- id: replace-current
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  line: 198
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: the current guardian set signs that message, with the usual 13 of 19 signatures
  for:
  - justification
  - action
  - notes
---

## What happens

This token manager pays out users' tokens when a Wormhole message arrives. Whoever submits it can't make a guardian vouch, so once seven of the 19 guardians' accounts take real code, no message passes and the tokens stay locked. Its owner is dead; only the core can be upgraded.

## Evidence

- [Contract](https://etherscan.io/address/0x0b6ba3bc9388f4d87e51402fb81bf04b71507d92#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Owner](https://etherscan.io/address/0x000000000000000000000000000000000000dead#code) has no code and cannot call the manager.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The manager owner address cannot act. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum. The core itself can be upgraded by a message that 13 of its 19 guardians sign (submitContractUpgrade), and the new code then answers the check made here (core-upgrade-run).

### Checks

- Affected only through its transceiver: the manager's own code (NttManager, ManagerBase, TransceiverRegistry) has no
  ecrecover. It releases (NttManager.sol 662) once 2 of its 2 transceivers attest, one of them the Wormhole transceiver
  0xaead87b2, which verifies with Wormhole core; the Axelar one cannot stand in. The transceiver has no card of its own
  and holds nothing; the owner is 0x…dead, so no transceiver can be swapped. Lead's question on #4017, 14:31.
- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The manager owner address cannot act.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed; corrected the face to the 13-of-19 quorum (seven migrated guardians stop the path, one does not).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25) and the lead's reading of 13:05 UTC on #5325, which the owner has not confirmed: the guardians replace their set with submitNewGuardianSet, a 13-of-19 vote that needs no single key. The manager's own owner is the dead address.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
- 2026-12-27: #5701: CRITICAL to HIGH by the census session's reading on #5690 (#5330's Q1) and R4: Wormhole's guardians can upgrade the core's check.
