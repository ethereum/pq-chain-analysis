---
id: contract-2d694d7d-signed-shortcut-lost
format: 2
title: "testup's bridge minter loses signed mints if it takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Only the signer's own move to real code stops its signatures; the same act stays open to it by a direct call."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2d694d7d13322993586d3dd400abe76a2166afd7#code
  proxy_of: "0x473a5cc2210c25a4e3998e461453332d9d0313ee"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Let a minter with real code mint with mint, or name another minter with setMinter first."
evidence_level: bytecode
checks:
- id: bridge
  selector: "0x473a5cc2210c25a4e3998e461453332d9d0313ee"
  fn: "bridgeIn((uint256,uint256,address,uint8,bytes32,bytes32))"
  says: "the code has bridgeIn, which mints on a signature"
  for: [what, evidence-1, notes]
- id: signed
  call: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  data: "0x6c7644ec00000000000000000000000000000000000000000000000000000000000bdb2900000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000000000001b911a69c90b556c421c0a9bede0b67515bbea24f8d4f3c9a09fa8a2343f61ef113d819c62d3fb4611cd0d1afb8cc077d8094cf569256ccb17085a96c0f1f4299d"
  from: "0x00000000000000000000000000000000000000cc"
  override:
    "0x2d694d7d13322993586d3dd400abe76a2166afd7":
      stateDiff:
        "0x8fd1e7e42cfd7687e58262e386f009cc8441be7c4e99ca33ce9f0544d4495b40": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "a mint signed by a test key passes once that key is a minter"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  data: "0x6c7644ec00000000000000000000000000000000000000000000000000000000000bdb2900000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000000000001b911a69c90b556c421c0a9bede0b67515bbea24f8d4f3c9a09fa8a2343f61ef113d819c62d3fb4611cd0d1afb8cc077d8094cf569256ccb17085a96c0f1f4299d"
  from: "0x00000000000000000000000000000000000000cc"
  reverts_with: "0x8baa579f"
  says: "the same mint is refused while it is not"
  for: [what, evidence-1, justification, notes]
- id: no-1271
  bytecode: "0x473a5cc2210c25a4e3998e461453332d9d0313ee"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, justification, notes]
- id: minter
  call: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  fn: "isMinter(address)(bool)"
  args: ["0xff73f6b027e74232107ca67b41b6b838aa324a8d"]
  is: true
  says: "this account is a minter"
  for: [what, evidence-2, notes]
- id: minter-key
  code: "0xff73f6b027e74232107ca67b41b6b838aa324a8d"
  is: "empty"
  says: "it has no code"
  for: [what, evidence-2, notes]
- id: direct
  call: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  data: "0x40c10f1900000000000000000000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000005"
  from: "0xff73f6b027e74232107ca67b41b6b838aa324a8d"
  is: "0x"
  says: "a minter mints by a direct call, with no signature"
  for: [what, evidence-2, justification, action, notes]
- id: set
  call: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  data: "0xcf456ae700000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4"
  is: "0x"
  says: "the owner names another minter by a direct call"
  for: [action, notes]
- id: set-other
  call: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  data: "0xcf456ae700000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: owner
  call: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  fn: "owner()(address)"
  is: "0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4"
  says: "the owner"
  for: [notes]
- id: supply
  call: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  fn: "totalSupply()(uint256)"
  is: 0
  says: "no token exists"
  for: [what, notes]
- id: name
  call: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  fn: "name()(string)"
  is: "testup"
  says: "the token's name"
  for: [what, notes]
- id: logic
  storage: "0x2d694d7d13322993586d3dd400abe76a2166afd7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000473a5cc2210c25a4e3998e461453332d9d0313ee"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeIn mints on a stored minter's ECDSA signature and the minter can mint by a direct call (mint); the proxy's slot names the cited code; no token exists (supply 0): PQ-19 INFORMATIONAL."
  claims: "68587a18c4a77e6d76413eefc485ebbae7582c931d3626294105416dc111912b"
related: []
---

## What happens

The token testup mints when a stored minter signed a bridge instruction by ECDSA. A minter whose account takes real code loses that way; an EIP-7702 delegation keeps working, and the minter can still mint by a direct call. No token exists at this block.

## Evidence

- bridgeIn in [the code](https://etherscan.io/address/0x473a5cc2210c25a4e3998e461453332d9d0313ee#code) mints on a minter's signature; the same instruction signed by another key is refused.
- [A minter](https://etherscan.io/address/0xff73f6b027e74232107ca67b41b6b838aa324a8d) without code can call mint directly at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x473a5cc2210c25a4e3998e461453332d9d0313ee, whose source isn't verified. bridgeIn (0x6c7644ec) recovers the signer of the instruction and looks it up among the minters. Under EIP-8151 a minter with real code recovers to nothing and the call reverts with InvalidSignature. mint(address,uint256) checks the caller against the same list, so the minter keeps the act. The owner, 0x830bfab6, adds and removes minters with setMinter.

### Checks

- eth_getCode at block 26,732,540: 843 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x473a5cc2210c25a4e3998e461453332d9d0313ee
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: 0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4
- Sourcify and Etherscan for 0x2d694d7d13322993586d3dd400abe76a2166afd7: not verified
- Sourcify and Etherscan for 0x473a5cc2210c25a4e3998e461453332d9d0313ee: not verified
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The instruction was signed with a key made for the test, once with that key set as a minter and once as the contract stands. The digest uses this address's own signing domain.
- Other tokens of the same owner have the same functions, such as 0xe661493a; each proxy has an implementation of its own.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
