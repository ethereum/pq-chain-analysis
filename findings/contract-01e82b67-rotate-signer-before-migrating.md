---
id: contract-01e82b67-rotate-signer-before-migrating
format: 2
title: Bridge core stops if its guardians move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until guardians move to real code; the guardians can install a new guardian set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01e82b67367de9f805e55de730d5007a752912a8'
  label: 'deployed by Alephium: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x01e82b67367de9f805e55de730d5007a752912a8#code
  proxy_of: '0x092d8e03f672300359e035ba174a922ed414123e'
  copies: 2
  family: 1b36dfa322c1634831ba47a91be9a212
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 644
impact: liveness
action: Install a new guardian set with submitNewGuardianSet before any guardian moves its signing account to real
  code.
evidence_level: executed
checks:
- id: gset
  call: '0x01e82b67367de9f805e55de730d5007a752912a8'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 0
  is:
  - - '0x214f15d574a4d7895eed709f80f7b49e5fe5ad29'
    - '0x78c7b8dd49cedd6311f03357bbd7299b4d747852'
    - '0x4b2cbea0e19473d90e41581d4f39fa44b5fb88fb'
    - '0x9efb0cd728d59ba13eabe2f17cebf9f3ab6989a1'
  - 0
  says: guardian set 0 holds four keys
  for:
  - evidence-2
  - what
- id: gindex
  call: '0x01e82b67367de9f805e55de730d5007a752912a8'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 0
  says: guardian set 0 is the current set
  for:
  - notes
- id: quorum
  call: '0x01e82b67367de9f805e55de730d5007a752912a8'
  fn: quorum(uint256)(uint256)
  args:
  - 4
  is: 3
  says: four guardians need three signatures
  for:
  - evidence-2
  - what
- id: noquorum
  bytecode: '0x092d8e03f672300359e035ba174a922ed414123e'
  has: 6e6f2071756f72756d
  says: the code reverts with 'no quorum' when too few valid signatures are given
  for:
  - what
- id: bridge
  call: '0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43'
  fn: wormhole()(address)
  is: '0x01e82b67367de9f805e55de730d5007a752912a8'
  says: the token bridge called in the replayed transaction uses this address as its core
  for:
  - what
  - whose
- id: tx
  tx: '0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca'
  to: '0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43'
  ok: true
  says: a real transfer redeemed through the token bridge succeeded
  for:
  - evidence-1
  - whose
- id: replay-code
  replay: '0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca'
  run: eip8151_signer_code
  ok: false
  says: with real code at guardian 0x214f15d5 the transfer reverts under EIP-8151
  for:
  - evidence-1
  - justification
  - what
- id: replay-deleg
  replay: '0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that guardian the transfer still succeeds
  for:
  - evidence-1
  - what
- id: replay-plain
  replay: '0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the transfer succeeds
  for:
  - notes
- id: rotate
  selector: '0x092d8e03f672300359e035ba174a922ed414123e'
  fn: submitNewGuardianSet(bytes)
  says: the code has a function that installs a new guardian set
  for:
  - action
  - evidence-2
  - justification
- id: rotate-auth
  bytecode: '0x092d8e03f672300359e035ba174a922ed414123e'
  has: 6e6f74207369676e65642062792063757272656e7420677561726469616e20736574
  says: governance messages must be signed by the current guardian set
  for:
  - action
  - evidence-2
  - justification
- id: rotate-empty
  bytecode: '0x092d8e03f672300359e035ba174a922ed414123e'
  has: 6e657720677561726469616e2073657420697320656d707479
  says: a guardian set upgrade refuses an empty set
  for:
  - action
- id: upgrade
  selector: '0x092d8e03f672300359e035ba174a922ed414123e'
  fn: submitContractUpgrade(bytes)
  says: the code is replaced by a guardian-signed governance message
  for:
  - notes
- id: admin
  storage: '0x01e82b67367de9f805e55de730d5007a752912a8'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the proxy has no ERC-1967 admin
  for:
  - notes
- id: no1271
  bytecode: '0x092d8e03f672300359e035ba174a922ed414123e'
  has: 1626ba7e
  absent: true
  says: the code never asks a guardian through ERC-1271
  for:
  - notes
- id: no1271old
  bytecode: '0x092d8e03f672300359e035ba174a922ed414123e'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
- id: g1
  code: '0x214f15d574a4d7895eed709f80f7b49e5fe5ad29'
  is: empty
  says: guardian 0x214f15d5 has no code
  for:
  - notes
- id: g2
  code: '0x78c7b8dd49cedd6311f03357bbd7299b4d747852'
  is: empty
  says: guardian 0x78c7b8dd has no code
  for:
  - notes
- id: g3
  code: '0x4b2cbea0e19473d90e41581d4f39fa44b5fb88fb'
  is: empty
  says: guardian 0x4b2cbea0 has no code
  for:
  - notes
- id: g4
  code: '0x9efb0cd728d59ba13eabe2f17cebf9f3ab6989a1'
  is: empty
  says: guardian 0x9efb0cd7 has no code
  for:
  - notes
- id: implempty
  call: '0x092d8e03f672300359e035ba174a922ed414123e'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 0
  is:
  - []
  - 0
  says: the implementation alone has no guardians, so it is not used on its own
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01e82b67, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: the bridge core needs 3 of 4 guardian ECDSA signatures; the guardians can install
    a new set with submitNewGuardianSet before any moves. LOW to INFORMATIONAL; replay 0x847fc84e reverts with real
    code at a guardian and passes with a delegation. Refuter agrees.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3 of 4 guardian keys by ECDSA, rotate needs the current set; step 6: live, no pause, current set 0 of code-less keys, the dossier's plain replay passes"
  claims: "53a8b5a3d3bdb35d3609c9c0cae930e3759935ae445f52c3f07928ebd334ceb5"
related: []
---

## What happens

This bridge core accepts a message only if three of its four guardians sign it with ECDSA; a token bridge uses it. A guardian whose account takes real code stops counting and its signature fails the message; an EIP-7702 delegation still works. With two on real code, no message reaches quorum.

## Evidence

- [Replaying a real transfer](https://etherscan.io/tx/0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca) with real code at one guardian reverts; with an EIP-7702 delegation it succeeds.
- The [contract](https://etherscan.io/address/0x01e82b67367de9f805e55de730d5007a752912a8) holds four guardian keys and needs three signatures; a new set needs a message signed by the current one.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to unverified Wormhole-style core code. parseAndVerifyVM (0xc0fd8bde) and verifySignatures (0xa0cce1b3) recover each guardian signature with ecrecover and compare it with the key at its index in the current guardian set; the code reverts with 'no quorum' below quorum(n) = 2n/3 + 1, which is 3 for the 4 keys of guardian set 0. The token bridge at 0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43 names this address as its wormhole() and calls it from completeTransfer (0xc6878519), as in tx 0x847fc84e, which carries 3 signatures; the guardian 0x214f15d5 is one of them, and the replay with real code at that guardian reverts. submitNewGuardianSet (0x6606b4e0) installs a new set from a governance message that must be signed by the current guardian set ('not signed by current guardian set', 'new guardian set is empty', 'index must increase in steps of 1'); submitContractUpgrade (0x5cb8cae2) replaces the code the same way. The ERC-1967 admin slot is zero, and the decompiled code shows no owner function, so changes go through guardian-signed messages.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for guardians with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's code.
- Ruled out: a guardian already on real code: 0x214f15d5, 0x78c7b8dd, 0x4b2cbea0 and 0x9efb0cd7 hold no code at the block.
- Ruled out: an admin that could replace the guardians without their signatures: the ERC-1967 admin slot is zero, and no owner function appears in the decompiled code.
- Ruled out: the implementation 0x092d8e03 alone: its guardian set 0 is empty, so it is not used on its own; this proxy is the address in use (644 calls in 90 days).
- Ruled out: a separate issue, not folded in here: replay 0x80173fc72a007c68437d5adb2a205fbee3f5b5e3374b501e80f2bed6fc41ada8 fails under EIP-8151 alone, a sender gas limit question for its own row.
- Ruled out: a dormant or closed path: the message check has no pause or phase; its guards are the guardian signatures, the quorum of the current set 0 (four keys without code) and the message's own replay guard, and transfer 0x847fc84e went through and its replay passes under EIP-8151, so the path is live at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
