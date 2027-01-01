---
id: contract-18f03421-signer-quorum
format: 2
title: "PulseChain bridge pool pays out tokens on two of three ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged signer keys release what it holds; the team's operator can move the tokens to new code."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26733000
contract:
  address: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x18f0342196c6da6c064cdf0b7f211e889071ac8a#code
  proxy_of:
  copies: 5
  family: '0x50b2392dc3e34d036ff8627d12368e51450ccdba57599208b1c4494dc59c5e6a'
  upgradeable: "no"
  admin: "0xd79ee932cae422adb5df10ac5590d8205de63395"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the pool's tokens to a bridge contract that checks post-quantum signatures once one exists."
evidence_level: bytecode
checks:
- id: "ecdsa"
  bytecode: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  has: "60015afa"
  says: "the code calls the ecrecover precompile (address 1) with all remaining gas"
  for:
  - evidence-1
  - what
- id: "release"
  tx: "0xcda76b92f3c094cdf247ab81c0a0fcedf376780c9d5241943046c9c7e7084f16"
  to: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  ok: true
  says: "a relayer's release succeeded at block 26,669,753 and paid bridged tokens to the recipient"
  for:
  - evidence-2
  - what
- id: "relayer-flag"
  call: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  data: "0x541d5548000000000000000000000000d81aad0c4e1e7a38257339f1abf62b7162bba8de"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the sender of the cited release is flagged as a relayer"
  for:
  - what
  - notes
- id: "signers"
  call: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  fn: "getSigners()(address[])"
  is: ["0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2", "0xf9dd704b12701f93f6411c52faaef1367ce7c395", "0xd69249093b55c45c2dfb5ad52640d757e2b1d291"]
  says: "three signers are stored"
  for:
  - what
- id: "threshold"
  call: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  fn: "signatureThreshold()(uint256)"
  is: 2
  says: "two signatures are required"
  for:
  - what
- id: "not-paused"
  call: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  fn: "paused()(bool)"
  is: false
  says: "the pool is not paused"
  for:
  - what
  - notes
- id: "held"
  call: "0x088a72024995d9858f2fbf6529d24ca9e7954bbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x18f0342196c6da6c064cdf0b7f211e889071ac8a"]
  is: "10130723201620828000000000"
  says: "the pool holds 10,130,723.2 PulseChain-bridged PCOCK at the block"
  for:
  - what
  - notes
- id: "owner"
  call: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  fn: "owner()(address)"
  is: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  says: "the owner is this address"
  for:
  - evidence-3
  - notes
- id: "operator"
  call: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  fn: "getOperators()(address[])"
  is: ["0x2d27241351649ba6e491bb1e220c898528ba868e"]
  says: "one operator is listed"
  for:
  - evidence-3
  - justification
  - action
- id: "op-withdraw"
  call: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  data: "0x771f7c19000000000000000000000000088a72024995d9858f2fbf6529d24ca9e7954bbd0000000000000000000000002d27241351649ba6e491bb1e220c898528ba868e0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0x2d27241351649ba6e491bb1e220c898528ba868e"
  is: "0x"
  says: "the operator can withdraw the pool's tokens to an address it names, with no signature"
  for:
  - evidence-3
  - justification
  - action
- id: "op-withdraw-other"
  call: "0x18f0342196c6da6c064cdf0b7f211e889071ac8a"
  data: "0x771f7c19000000000000000000000000088a72024995d9858f2fbf6529d24ca9e7954bbd0000000000000000000000002d27241351649ba6e491bb1e220c898528ba868e0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x3d9adf1c"
  says: "the same withdrawal from an address that is not an operator reverts"
  for:
  - evidence-3
  - justification
- id: "signer-key"
  nonce: "0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2"
  is: 0
  says: "the first signer is a key that has sent no transaction"
  for:
  - notes
- id: "operator-live"
  nonce: "0x2d27241351649ba6e491bb1e220c898528ba868e"
  min: 1538
  says: "the operator key has sent at least 1,538 transactions"
  for:
  - justification
  - action
  - notes
sources:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by an ok check; MEDIUM is a fix by a new deployment the operator can start (op-withdraw from operator, other caller reverts), as on the confirmed sibling 4dac8619."
  claims: "06e04ac8502bb01f6f0a684e74f0ac648383a1e8e4ad657ed75a444c9f2d3a10"
related:
- contract-4dac8619-signer-quorum
---

## What happens

This pool pays out tokens bridged from PulseChain when a relayer brings ECDSA signatures from two of its three signers. A quantum attacker who derives two signer keys and a relayer's key can pay itself what the pool holds.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x18f0342196c6da6c064cdf0b7f211e889071ac8a#code) recovers each signature with the ecrecover precompile.
- A [release](https://etherscan.io/tx/0xcda76b92f3c094cdf247ab81c0a0fcedf376780c9d5241943046c9c7e7084f16) sent by a relayer paid out bridged tokens.
- The [owner](https://etherscan.io/address/0xd79ee932cae422adb5df10ac5590d8205de63395) and its [operator](https://etherscan.io/address/0x2d27241351649ba6e491bb1e220c898528ba868e) run the pool; the operator can withdraw its tokens without a signature.

## Reviewer notes

### Mechanism

Unverified code; judged from the disassembly, its transactions and calls at the block. It is another deployment by the deployer as the pool of contract-4dac8619-signer-quorum (nonce 5 of 0x58ac18aa; 4dac8619 is another nonce), with the same signers, threshold, owner and operator. Releases (selector 0x8e208caf) come from a relayer: the release cited was sent by 0xd81a...a8de, flagged as a relayer (0x541d5548). The code calls the ecrecover precompile once and needs 2 of the 3 stored signers, keys that have sent no transaction. The pool is not paused. The operator 0x2d27...868e can withdraw any amount of a token to an address it names (0x771f7c19, the call the sibling's operator used at block 26,438,607); another sender reverts NotAuthorizedOperator (0x3d9adf1c). The pool holds 10.13 million PulseChain-bridged PCOCK, unpriced, so value.usd stays 0. Rated MEDIUM (exposure rubric, step 3): the operator can move the tokens to a new contract.

### Checks

- eth_getCode at block 26,733,000: 18,133 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,733,000: 0xd79ee932cae422adb5df10ac5590d8205de63395
- Sourcify and Routescan for 0x18f0342196c6da6c064cdf0b7f211e889071ac8a: not verified
- value at block 26,733,000: 0.00 ETH + 0 priced tokens = $0
- deployer 0x58ac18aa33d50143e14962788d8da7f4de72e286 (an account), nonce 5; its creation at nonce 8 is a second pool of this kind (contract-f6cf0fdf)
- last log at block 26,688,821 (a deposit); last release log at block 26,669,753
- operator withdrawal run as a read-only call from the operator and from 0x...beef at the block
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26733000; found by listing the creations of the deployer of contract-4dac8619 (#6288).
