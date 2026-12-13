---
id: hypersnapbridge-49b5a631-sender-gas-limits
format: 2
title: Bridge claims sent with tight gas limits fail once signature checks cost more
status: candidate
severity: LOW
justification: A real claim fails under EIP-8151 at its sender's gas limit; a new gas estimate fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  name: HypersnapBridge
  code: verified
  code_url: https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code
  proxy_of: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  copies: 2
  family: 5fe4b0da0d53f256e93e305a83b3813e
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16799
impact: liveness
action: Re-estimate claim gas limits under EIP-8151 wherever your app or relayer sets them; a claim that advances
  the root costs more.
evidence_level: executed
checks:
- id: recover
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: src/HypersnapBridge.sol
  lines:
  - 188
  - 194
  has: if (digest.recover(ownerSig) != ownerAddress) revert BadOwnerSignature();
  says: a claim that advances the root recovers the signer and requires the stored owner
  for:
  - action
  - evidence-1
  - what
- id: mint
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: src/HypersnapBridge.sol
  lines:
  - 213
  - 218
  has: _mint(recipient, amount);
  says: after the Merkle proof, the claim mints the tokens to the recipient
  for:
  - what
  - whose
- id: ecrecover
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin with no fixed gas amount
  for:
  - evidence-1
  - justification
- id: tx
  tx: '0xa95b8a47a7958c17ea37074ee77f3c569c2dbbb4366d5bf35f8541ade8a5f239'
  to: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  ok: true
  says: the claim was sent directly to this address and succeeded
  for:
  - evidence-2
  - justification
  - what
- id: replay-today
  replay: '0xa95b8a47a7958c17ea37074ee77f3c569c2dbbb4366d5bf35f8541ade8a5f239'
  run: today
  ok: true
  says: the replay at today's prices reproduces the success
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0xa95b8a47a7958c17ea37074ee77f3c569c2dbbb4366d5bf35f8541ade8a5f239'
  run: eip8151
  ok: false
  says: the same claim with its own gas limit reverts under EIP-8151
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  fn: ownerAddress()(address)
  is: '0x32d1550efcf63edd8f570b8418ac7c21fc6785e8'
  says: the owner key is set at the block
  for:
  - notes
- id: unpaused
  call: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  fn: pauseExpiry()(uint64)
  is: '0'
  says: the bridge is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The bridge mints SNAP to a claimant who shows a Merkle proof; the first claim at a new root also checks the owner's ECDSA signature. A real claim sent with little gas to spare reverts under EIP-8151, where that check costs more.

## Evidence

- [claim](https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code) recovers the owner's signature when it advances the root, with no fixed gas amount.
- [A real claim](https://etherscan.io/tx/0xa95b8a47a7958c17ea37074ee77f3c569c2dbbb4366d5bf35f8541ade8a5f239) succeeded on chain and reverts when replayed under EIP-8151.

## Reviewer notes

### Mechanism

The proxy delegates to HypersnapBridge. claim (lines 173-220) is whenNotPaused; when blockNumber is above latestBlock it recovers the signer of the root-update digest with OpenZeppelin ECDSA (line 194), which calls the ecrecover builtin with no gas argument (ECDSA.sol line 142), and compares it with ownerAddress, then verifies the Merkle proof and mints to the recipient (line 218). Claims at an already-advanced root recover nothing. Transaction 0xa95b8a47 (block 26,359,610) is a direct claim to this proxy by its own recipient that advanced the root; on chain it used 95,906 of a 96,869 gas limit. Replayed under EIP-8151 it reverts after 95,992 gas: the costlier recovery leaves the precompile call short of gas and Solidity reverts on its failure. At the block ownerAddress is 0x32d1550e, the address the recoveries return, and pauseExpiry is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a constant gas amount given to the precompile: the recovery is the ecrecover builtin with no gas argument (ECDSA.sol line 142), so this is not a fixed-gas fault.
- Ruled out: a paused or dormant bridge: pauseExpiry is 0 at the block and the owner key is set.
- Ruled out: replay 0xb3310e47 (selector 0x13d79a0b, a settlement through another contract) passes under EIP-8151 alone and fails only when the signer has real code; that belongs to the owner key's migration notice, a separate row, and is not cited here.

### Questions

- The record holds no replay of 0xa95b8a47 under EIP-8151 with more gas; that a higher gas limit makes this claim pass rests on the code forwarding all gas to the recovery. A replay with run eip8151_more_gas would settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
