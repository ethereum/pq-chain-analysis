---
id: implementation-01e82b67-signer-quorum
format: 2
title: "Bridge core accepts messages on three of four guardian keys"
status: confirmed
severity: MEDIUM
justification: "Three forged guardian keys fake a message that releases the bridge's tokens; the guardians can sign an upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x01e82b67367de9f805e55de730d5007a752912a8"
  name: "Implementation"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x01e82b67367de9f805e55de730d5007a752912a8#code
  proxy_of: "0x092d8e03f672300359e035ba174a922ed414123e"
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
action: "Sign an upgrade that checks post-quantum guardian signatures."
evidence_level: executed
checks:
- id: "gset"
  call: "0x01e82b67367de9f805e55de730d5007a752912a8"
  fn: "getGuardianSet(uint32)((address[],uint32))"
  args: [0]
  is: [["0x214f15d574a4d7895eed709f80f7b49e5fe5ad29", "0x78c7b8dd49cedd6311f03357bbd7299b4d747852", "0x4b2cbea0e19473d90e41581d4f39fa44b5fb88fb", "0x9efb0cd728d59ba13eabe2f17cebf9f3ab6989a1"], 0]
  says: "guardian set 0 holds four keys"
  for:
  - evidence-1
  - what
- id: "quorum"
  call: "0x01e82b67367de9f805e55de730d5007a752912a8"
  fn: "quorum(uint256)(uint256)"
  args: [4]
  is: 3
  says: "four guardians need three signatures"
  for:
  - evidence-1
  - what
- id: "rotate"
  selector: "0x092d8e03f672300359e035ba174a922ed414123e"
  fn: "submitNewGuardianSet(bytes)"
  says: "the code has a function that installs a new guardian set"
  for:
  - evidence-1
  - justification
  - action
- id: "rotate-auth"
  bytecode: "0x092d8e03f672300359e035ba174a922ed414123e"
  has: "6e6f74207369676e65642062792063757272656e7420677561726469616e20736574"
  says: "governance messages must be signed by the current guardian set"
  for:
  - evidence-1
  - justification
  - action
- id: "noquorum"
  bytecode: "0x092d8e03f672300359e035ba174a922ed414123e"
  has: "6e6f2071756f72756d"
  says: "the code reverts with 'no quorum' when too few valid signatures are given"
  for:
  - what
- id: "bridge"
  call: "0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43"
  fn: "wormhole()(address)"
  is: "0x01e82b67367de9f805e55de730d5007a752912a8"
  says: "the token bridge called in the replayed transaction uses this address as its core"
  for:
  - what
- id: "upgrade"
  selector: "0x092d8e03f672300359e035ba174a922ed414123e"
  fn: "submitContractUpgrade(bytes)"
  says: "the code is replaced by a guardian-signed governance message"
  for:
  - justification
  - action
- id: "gindex"
  call: "0x01e82b67367de9f805e55de730d5007a752912a8"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: "0"
  says: "guardian set 0 is the current set"
  for:
  - notes
  - justification
- id: "tx"
  tx: "0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca"
  to: "0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43"
  ok: true
  says: "a real transfer redeemed through the token bridge succeeded"
  for:
  - notes
  - justification
- id: "admin"
  storage: "0x01e82b67367de9f805e55de730d5007a752912a8"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0"
  says: "the proxy has no ERC-1967 admin"
  for:
  - notes
  - justification
- id: "g1"
  code: "0x214f15d574a4d7895eed709f80f7b49e5fe5ad29"
  is: "empty"
  says: "guardian 0x214f15d5 has no code"
  for:
  - notes
  - justification
- id: "g2"
  code: "0x78c7b8dd49cedd6311f03357bbd7299b4d747852"
  is: "empty"
  says: "guardian 0x78c7b8dd has no code"
  for:
  - notes
  - justification
- id: "g3"
  code: "0x4b2cbea0e19473d90e41581d4f39fa44b5fb88fb"
  is: "empty"
  says: "guardian 0x4b2cbea0 has no code"
  for:
  - notes
  - justification
- id: "g4"
  code: "0x9efb0cd728d59ba13eabe2f17cebf9f3ab6989a1"
  is: "empty"
  says: "guardian 0x9efb0cd7 has no code"
  for:
  - notes
  - justification
- id: "src-upgrade"
  source: "0x092d8e03f672300359e035ba174a922ed414123e"
  file: "contracts/Governance.sol"
  line: 20
  has: "function submitContractUpgrade(bytes memory _vm) public {"
  says: "the verified source upgrades the code only through a guardian-signed governance message"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures needs three of four codeless guardians in set 0; no ERC-1967 admin, upgrades only by guardian-signed message; the token bridge uses it"
  claims: "6f44ae18bf8d27cbc5f40ef150aef9702ed7fea67c272242df3d69cda34d6b8f"
related:
- contract-01e82b67-rotate-signer-before-migrating
---

## What happens

This contract checks messages for a token bridge, and accepts one when three of its four guardians have signed it with ECDSA. A quantum attacker who derives three keys can fake a transfer and take the tokens the bridge holds.

## Evidence

- The [contract](https://etherscan.io/address/0x01e82b67367de9f805e55de730d5007a752912a8) holds four guardian keys and needs three signatures; a new set needs a message signed by the current one.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to Wormhole-style core code, verified as Implementation. parseAndVerifyVM (0xc0fd8bde) and verifySignatures (0xa0cce1b3) recover each guardian signature with ecrecover and compare it with the key at its index in the current guardian set; the code reverts with 'no quorum' below quorum(n) = 2n/3 + 1, which is 3 for the 4 keys of guardian set 0. submitNewGuardianSet (0x6606b4e0) installs a new set from a governance message that must be signed by the current guardian set ('not signed by current guardian set', 'new guardian set is empty', 'index must increase in steps of 1'); submitContractUpgrade (0x5cb8cae2) replaces the code the same way. The ERC-1967 admin slot is zero, and the verified source has no owner function, so changes go through guardian-signed messages. Rated MEDIUM (exposure rubric, step 3): an upgrade that the guardians sign. The check is live at the block: guardian set 0 is current, its four keys have no code, and the token bridge that trusts it redeemed a real transfer.

### Checks

- eth_getCode at block 26,700,000: 680 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x092d8e03f672300359e035ba174a922ed414123e
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0x01e82b67367de9f805e55de730d5007a752912a8: verified, name Wormhole
- Sourcify for 0x092d8e03f672300359e035ba174a922ed414123e: verified, name Implementation
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the guardian set, the admin slot and the token bridge read at the block; MEDIUM kept (exposure rubric, step 3: an upgrade the guardians sign).
- 2026-12-24: second reader: the implementation is verified on Sourcify, so the notes cite its source instead of decompiled code.