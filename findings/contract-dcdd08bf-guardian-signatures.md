---
id: contract-dcdd08bf-guardian-signatures
format: 2
title: "Moonbeam bridge pays users out on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures empty the landing contract; its owner can withdraw first or upgrade this bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f#code
  proxy_of: "0xd1dc3517732c98502b5c1ba2389aca9e9016d89a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade to a post-quantum check, and withdraw the landing contract's funds before such a computer exists."
evidence_level: source
checks:
- id: "core"
  call: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0xd1dc3517732c98502b5c1ba2389aca9e9016d89a"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "landing"
  call: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  fn: "landing()(address)"
  is: "0xa84b362290b0cfdb55e877dfc633284091e0b3f7"
  says: "the bridge pays through the landing contract"
  for: [what, evidence-1]
- id: "landing-auth"
  call: "0xa84b362290b0cfdb55e877dfc633284091e0b3f7"
  fn: "authorizedBridges(address)(bool)"
  args: ["0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"]
  is: true
  says: "the landing contract pays on this bridge's word"
  for: [what, evidence-1, whose]
- id: "real-tx"
  tx: "0x95ff1bc1b3a1aeb185dd7d96b80b66d4f1d00b44910349ba78c74e00da39905d"
  to: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  ok: true
  says: "a real guardian-signed message was paid out through this bridge"
  for: [evidence-1, notes]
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
  call: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  data: "0x4f1ef286000000000000000000000000d1dc3517732c98502b5c1ba2389aca9e9016d89a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2"
  is: "0x"
  says: "an upgrade passes when 0x6d11…bbb2 calls it"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  data: "0x4f1ef286000000000000000000000000d1dc3517732c98502b5c1ba2389aca9e9016d89a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "upgrade"
  bytecode: "0xd1dc3517732c98502b5c1ba2389aca9e9016d89a"
  has: "4f1ef286"
  says: "the implementation exposes the upgrade-and-call selector"
  for: [upgradeable, admin]
- id: "admin-owner"
  call: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  fn: "owner()(address)"
  is: "0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2"
  says: "the proxy owner can authorize an upgrade"
  for: [upgradeable, admin]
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
  note: "tools/verify_card.py, another model, from --prepare: the release or pricing path is source or decompile checked, the consumer has no switch away from the core verifier, and the rating case under the ruling on live signers is stated with the card's checks"
  claims: "63078f5641075d9f2b2c2952d45665642e9a4a6980526d3145923d8113c1162d"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-dcdd08bf-rotate-signer-before-migrating
---

## What happens

This bridge has its landing contract pay a recipient when a Wormhole message from its other side arrives. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can have the landing contract pay out all it holds.

## Evidence

- [receiveMessage](code/aadf469f4a9c51347888f217c2d042a71a90c4d01d8f2983e638a7572c41e2ba.sol) has Wormhole's core bridge verify a message, then has the [landing contract](https://etherscan.io/address/0xa84b362290b0cfdb55e877dfc633284091e0b3f7) pay.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

Decompiled code. receiveMessage calls the core bridge's parseAndVerifyVM, checks the authorized emitter and calls the landing contract 0xa84b3622, which unwraps WETH and pays the ETH out. In block 25,293,754 a real message did this. The same owner upgrades this bridge and withdraws from the landing contract. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The core bridge's address has no setter, so no call switches the consumer to another verifier. Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 212 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xd1dc3517732c98502b5c1ba2389aca9e9016d89a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2
- Sourcify for 0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0xd1dc3517732c98502b5c1ba2389aca9e9016d89a: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: this contract holding the money: the landing contract does.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; MEDIUM kept (exposure rubric, step 3).
