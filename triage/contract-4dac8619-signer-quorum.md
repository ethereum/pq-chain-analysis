---
id: contract-4dac8619-signer-quorum
format: 2
title: "PulseChain bridge pool pays out DAI on two of three ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Two forged signer keys and a relayer's pay out the pool; its operator can move the tokens out first."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4dac8619dfc77361a0752faaba24f5df7a82e8f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd79ee932cae422adb5df10ac5590d8205de63395"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the pool to a contract that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "ecdsa"
  bytecode: "0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"
  has: "60015afa"
  says: "the code calls the ecrecover precompile (address 1) with all remaining gas; it is called once, on the signed release path"
  for:
  - evidence-1
  - what
- id: "release"
  tx: "0x5749e83f8e374cec7cb1eeb29f0cc67aaebbeee045ecfec10819b98ce25831d9"
  to: "0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"
  ok: true
  says: "a relayer's release with two signer signatures succeeded on 2026-11-14 and paid bridged DAI to the recipient"
  for:
  - evidence-2
  - what
- id: "owner"
  call: "0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"
  fn: "owner()(address)"
  is: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  says: "the owner is this address"
  for:
  - evidence-3
  - justification
  - action
- id: "addsigner"
  call: "0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"
  data: "0xf460590b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  is: "0x"
  says: "the owner can add a signer with updateSigner"
  for:
  - evidence-3
- id: "added"
  tx: "0xe6bb5d00045b4c4dc6ca841ad81a120dda247d81c2468d5642b5c8ea59ed3607"
  to: "0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"
  ok: true
  says: "signer 0xf9dd…c395 was added by an updateSigner(address,true) call at deployment"
  for:
  - evidence-3
- id: "setthr"
  call: "0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"
  data: "0xbbde53740000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  is: "0x"
  says: "the owner can change the threshold"
  for:
  - evidence-3
- id: "signers"
  call: "0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"
  fn: "getSigners()(address[])"
  is: ["0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2", "0xf9dd704b12701f93f6411c52faaef1367ce7c395", "0xd69249093b55c45c2dfb5ad52640d757e2b1d291"]
  says: "three signers are stored"
  for:
  - what
- id: "threshold"
  call: "0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"
  fn: "signatureThreshold()(uint256)"
  is: 2
  says: "two signatures are required"
  for:
  - what
- id: "held"
  call: "0x12d9fe4c9494dc363c6290bfdbb2bd9ed6358c13"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"]
  is: "1836657591323311000000000"
  says: "it holds 1,836,657.59 TokenProxy -> 0xa1077a294dde1b09bb078844df40758a5d0f9a27 PermittableToken at the block"
  for:
  - what
  - whose
- id: "operator"
  call: "0x4dac8619dfc77361a0752faaba24f5df7a82e8f2"
  fn: "getOperators()(address[])"
  is: ["0x2d27241351649ba6e491bb1e220c898528ba868e"]
  says: "one operator is listed"
  for:
  - justification
  - action
- id: "opout"
  logs: "0x12d9fe4c9494dc363c6290bfdbb2bd9ed6358c13"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004dac8619dfc77361a0752faaba24f5df7a82e8f2", "0x0000000000000000000000002d27241351649ba6e491bb1e220c898528ba868e"]
  from: 26438607
  to: 26438607
  count: 1
  says: "the operator's rebalanceWithdraw call moved bridged DAI from the pool to the operator without any signature"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-4dac8619-rotate-signer-before-migrating
---

## What happens

This pool pays out tokens bridged from PulseChain when a relayer brings ECDSA signatures from two of its three signers. A quantum attacker who derives two signer keys and a relayer's key can pay itself what the pool holds.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x4dac8619dfc77361a0752faaba24f5df7a82e8f2#code) recovers each signature with the ecrecover precompile.
- A [release](https://etherscan.io/tx/0x5749e83f8e374cec7cb1eeb29f0cc67aaebbeee045ecfec10819b98ce25831d9) sent by a relayer with two signer signatures paid out bridged DAI.
- The [owner](https://etherscan.io/address/0xd79ee932cae422adb5df10ac5590d8205de63395) can add signers and set the threshold; [signers were added](https://etherscan.io/tx/0xe6bb5d00045b4c4dc6ca841ad81a120dda247d81c2468d5642b5c8ea59ed3607) this way.

## Reviewer notes

### Mechanism

Unverified code; judged from the disassembly. updateSigner(address,bool), setSignatureThreshold and setOperator are owner-only (OZ v5 OwnableUnauthorizedAccount 0x118cdaa7 for others). Rated MEDIUM (exposure rubric, step 3): the operator can move the tokens to a new contract.

### Checks

- eth_getCode at block 26,700,000: 17,332 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xd79ee932cae422adb5df10ac5590d8205de63395
- Sourcify and Etherscan for 0x4dac8619dfc77361a0752faaba24f5df7a82e8f2: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
