---
id: contract-3cd540c2-rotate-signer-before-migrating
format: 2
title: Multisig wallet stops counting owners whose accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an owner moves to real code; two owners can first replace that key through the wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  code: bytecode
  code_url: https://etherscan.io/address/0x3cd540c2d08cfda0ce465c33073d2fd103c7615e#code
  copies: 2
  family: dbb576434edccedf0ef4a6e37a3499f4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Replace an owner's key with a signed setOwners call to the wallet before moving that owner's account to
  real code.
evidence_level: bytecode
checks:
- id: threshold
  call: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  fn: threshold()(uint256)
  is: 2
  says: two signatures are required
  for:
  - what
- id: owners
  call: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  fn: owners()(address[])
  is:
  - '0x0afc581a2e2d8a42be28a33717131355b95730b7'
  - '0x101e9536342138b4067e982939f7e94c9af38d77'
  - '0x11fa9ff454fdad7d2cd21cb4ccc1aefae1f43a37'
  says: the wallet has three owners
  for:
  - what
- id: nonce
  call: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  fn: nonce()(uint256)
  is: 0
  says: execute has never succeeded
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: recover
  bytecode: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  has: 6020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL that forwards all gas (solc's ecrecover call)
  for:
  - evidence-1
  - justification
  - what
- id: threshold-guard
  call: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)()
  args:
  - - 27
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  - 0
  - 0x
  - '0x0000000000000000000000000000000000000000'
  - 100000
  reverts_with: Signature threshold is not met
  says: fewer signatures than the threshold are refused
  for:
  - what
- id: owner-guard
  call: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)()
  args:
  - - 27
    - 27
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  - 0
  - 0x
  - '0x0000000000000000000000000000000000000000'
  - 100000
  reverts_with: recovered must not be duplicate and must be part of contract owners
  says: a signature that does not recover to an owner is refused
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-final
  bytecode: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: setowners-guard
  call: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  fn: setOwners(uint256,address[])()
  args:
  - 2
  - - '0x0afc581a2e2d8a42be28a33717131355b95730b7'
    - '0x101e9536342138b4067e982939f7e94c9af38d77'
    - '0x11fa9ff454fdad7d2cd21cb4ccc1aefae1f43a37'
  from: '0x0afc581a2e2d8a42be28a33717131355b95730b7'
  reverts_with: Sender must be this contract
  says: an owner cannot call setOwners directly
  for:
  - action
  - evidence-2
  - justification
- id: setowners-self
  call: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  fn: setOwners(uint256,address[])()
  args:
  - 1
  - - '0x0000000000000000000000000000000000000001'
  from: '0x3cd540c2d08cfda0ce465c33073d2fd103c7615e'
  is: []
  says: called by the wallet itself, setOwners accepts a new owner set
  for:
  - action
  - evidence-2
  - justification
- id: owner1-code
  code: '0x0afc581a2e2d8a42be28a33717131355b95730b7'
  is: empty
  says: the first owner has no code
  for:
  - justification
- id: owner2-code
  code: '0x101e9536342138b4067e982939f7e94c9af38d77'
  is: empty
  says: the second owner has no code
  for:
  - justification
- id: owner3-code
  code: '0x11fa9ff454fdad7d2cd21cb4ccc1aefae1f43a37'
  is: empty
  says: the third owner has no code
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-3cd540c2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified 2-of-3 ECDSA multisig whose owners are not fixed: setOwners refuses a direct call from
    an owner but succeeds when called as the wallet itself at 26438999. So two owners can sign a transaction that
    swaps the key of an owner about to migrate: rotate-signer-before-migrating, a PQ-17 migration notice, INFORMATIONAL
    (was HIGH). Its nonce is 0 and it holds no ETH. whose stays empty. The refuter agreed. The card is a candidate
    on bytecode evidence.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, owner-guard and the absent 1271 selectors show ECDSA-only owners; setowners-guard and setowners-self show owners can swap a key only through a signed call to the wallet"
  claims: "7458437464077025040bc248f4957b4c6920670cefa35e52d7d0ce3bbbbe1e0a"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; an owner sends execute (the signed executor argument names the sender, or zero for anyone) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet runs a transaction only when two of its three owners sign it with ECDSA. An owner whose account moves to real code stops counting; an EIP-7702 delegation keeps working. It has never run a transaction and holds no ETH.

## Evidence

- The [bytecode](https://etherscan.io/address/0x3cd540c2d08cfda0ce465c33073d2fd103c7615e#code) recovers each signature with ecrecover and accepts only stored owners; it never asks an owner through ERC-1271.
- [setOwners](https://etherscan.io/address/0x3cd540c2d08cfda0ce465c33073d2fd103c7615e#code) answers only the wallet itself, so the owners replace a key through a signed transaction to it.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly (solc 0.6.11, a SimpleMultiSig variant). execute(v[],r[],s[],destination,value,data,executor,gasLimit) requires executor to be zero or the caller, at least threshold (slot 1, now 2) signatures and equal v/r/s lengths. It hashes an EIP-712 message with the nonce (slot 0), recovers each signature with the ecrecover precompile, forwarding all gas, and requires each recovered address to be above the previous one and marked in the owner mapping (slot 2). It then increments the nonce and calls destination; a failed call reverts. setOwners(threshold, owners[]) requires the caller to be the wallet itself, clears the old owner marks, sets the new ascending owners (slot 3) and threshold. So the owners rotate a key by signing an execute whose destination is the wallet and whose data calls setOwners.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL that forwards GAS, not a constant.
- Ruled out: an ERC-1271 path for owners with real code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode, and the only other external call is the call to destination.
- Ruled out: a direct path: the caller does not count as a signer; executor only restricts who may submit.
- Ruled out: a fixed signer set, as the row claimed: setOwners replaces the owners when called by the wallet, and an eth_call from the wallet's own address at the block succeeds.
- Ruled out: a proxy or an implementation: no EIP-1967 slot and no DELEGATECALL; the wallet holds its own owners and threshold, so it is a wallet of its own, not code behind proxies.
- Ruled out: keys already with code: the three owners have no code at the block; two have never sent a transaction and are presumed live.
- Ruled out: activity: the wallet's nonce is 0, so execute has never succeeded; the reader's trace lead saw no call to it since block 15,000,000 (a lead, not a check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
