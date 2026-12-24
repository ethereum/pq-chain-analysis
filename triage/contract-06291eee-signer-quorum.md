---
id: contract-06291eee-signer-quorum
format: 2
title: "PulseChain bridge pool would pay out on two of three ECDSA keys"
status: candidate
severity: MEDIUM
justification: "The pool is empty and paused; once refilled, two forged keys and a relayer's empty it, and there is no upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/0x534aa140680d4fc72905b32d9b8a85b8dcb43c7a1fc32f44986623cea0aee048.sol"
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xd79ee932cae422adb5df10ac5590d8205de63395"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Leave this pool closed and use one that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "tx-release"
  tx: "0x46430c6382611830377f3e0d22c3356ad46d8bc8fd93bc3138cce646eb9e830c"
  to: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  ok: true
  says: "a real signed release sent to this pool by a relayer succeeded"
  for:
  - evidence-1
- id: "relayer"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  fn: "isRelayer(address)(bool)"
  args: ["0xd8d979ccfebe7af14e0f5f0ff9e2e2183b3bef95"]
  is: "true"
  says: "that sender 0xd8d979cc...ef95 is a relayer"
  for:
  - evidence-1
- id: "paused"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  fn: "paused()(bool)"
  is: "true"
  says: "the pool is paused at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x06291eee038e94e8dec2b3bfb6e030c0b5615506"]
  is: "0"
  says: "it holds 0 FiatTokenProxy -> 0x43506849d7c04f9138d1a2050bbf3a0c054402dd FiatTokenV2_2 at the block"
  for:
  - evidence-2
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x06291eee038e94e8dec2b3bfb6e030c0b5615506"]
  is: "0"
  says: "the pool holds no ETH"
  for:
  - evidence-2
- id: "unpause-owner"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  data: "0x3f4ba83a"
  from: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  is: "0x"
  says: "the owner can unpause the pool"
  for:
  - evidence-2
- id: "relayer-gate"
  bytecode: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  has: "336000908152600a60205260409020549094915060ff16156118f757"
  says: "0x7ae07c7f first requires the caller to hold the relayer flag (mapping slot 10)"
  for:
  - what
- id: "thresh-gate"
  bytecode: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  has: "6116b393898988612b4f565b6006541161188257"
  says: "it counts valid signatures and reverts when slot 6, the threshold, exceeds the count"
  for:
  - what
- id: "rec"
  bytecode: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  has: "60015afa15610e17576000516001600160a01b0316801561331857"
  says: "each signature is recovered by a call to address 1 given all remaining gas; a zero result jumps to a revert"
  for:
  - what
- id: "signers"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  data: "0x94cf795e"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000ef9ca24badc9f1d47a97485c2e77637fd2dd6a2000000000000000000000000f9dd704b12701f93f6411c52faaef1367ce7c395000000000000000000000000d69249093b55c45c2dfb5ad52640d757e2b1d291"
  says: "getSigners lists three signers at the block"
  for:
  - what
- id: "threshold"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  fn: "signatureThreshold()(uint256)"
  is: "2"
  says: "the signature threshold is 2"
  for:
  - what
- id: "pause-gate"
  bytecode: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  has: "60ff6010541661090f57"
  says: "it then reverts with EnforcedPause while the pause flag in slot 16 is set"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x06291eee038e94e8dec2b3bfb6e030c0b5615506"
  fn: "owner()(address)"
  is: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-06291eee-rotate-signer-before-migrating
---

## What happens

This bridge pool pays out when a relayer brings ECDSA signatures from two of its three signers. The owner emptied and paused it in August 2026. If it is used again, a quantum attacker who derives those keys can take what it holds.

## Evidence

- [A payout](https://etherscan.io/tx/0x46430c6382611830377f3e0d22c3356ad46d8bc8fd93bc3138cce646eb9e830c) sent by a relayer succeeded; none of the three signers has code.
- [The owner paused the pool](https://etherscan.io/tx/0xee89e886cb8d7bb37a545060f84d5ec873bd1e3ef681086cc3bb9babd9dec5b1) on 2026-08-20; it holds nothing at the block, and the owner can unpause it.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. 0x7ae07c7f (pc 0x1597) requires the caller's relayer flag (mapping slot 10, pc 0x1605), reverts with EnforcedPause while slot 16's flag is set (pc 0x1621), then builds a digest and calls the signature routine (pc 0x2b4f -> 0x0c68 -> 0x31d1). The routine walks the 65-byte signatures, recovers each by STATICCALL to address 1 with all remaining gas (pc 0x3275), reverts with InvalidSignature (0x8baa579f) when the result is zero (pc 0x3318), skips addresses without the signer flag (mapping slot 8, pc 0x328d) and counts distinct signers. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 13,559 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xd79ee932cae422adb5df10ac5590d8205de63395
- Sourcify and Etherscan for 0x06291eee038e94e8dec2b3bfb6e030c0b5615506: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
