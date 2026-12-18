---
id: contract-6c9665cc-7702-own-key-only
format: 2
title: Account's own-key-only batch logic stops working if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x6c9665ccbf12c5885c8f409756bb254573c1574e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6c9665ccbf12c5885c8f409756bb254573c1574e#code
  proxy_of:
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
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x6c9665ccbf12c5885c8f409756bb254573c1574e'
  is: delegation
  target: '0x8058318996d99adcfc0370ab2ab3ae45f92e1994'
  says: the account's code is an EIP-7702 delegation to unverified batch logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x6c9665ccbf12c5885c8f409756bb254573c1574e'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c9665ccbf12c5885c8f409756bb254573c1574e'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel-signed
  bytecode: '0x8058318996d99adcfc0370ab2ab3ae45f92e1994'
  has: 63d570ea2f14
  says: the dispatcher compares the call's selector with 0xd570ea2f, the signed batch
  for:
  - what
- id: sel-digest
  selector: '0x8058318996d99adcfc0370ab2ab3ae45f92e1994'
  fn: digestFor((address,uint256,bytes)[],uint256)
  says: the logic exposes the digest a signed batch must sign
  for:
  - what
- id: sel-exec
  selector: '0x8058318996d99adcfc0370ab2ab3ae45f92e1994'
  fn: execute(address,uint256,bytes)
  says: the logic has an unsigned execute entry
  for:
  - evidence-2
- id: own
  bytecode: '0x8058318996d99adcfc0370ab2ab3ae45f92e1994'
  has: 5b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610366576040517f8baa579f
  says: ADDRESS is compared (EQ) with a returned address; otherwise the call reverts with InvalidSignature() (0x8baa579f)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x8058318996d99adcfc0370ab2ab3ae45f92e1994'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146101a1576040517f82b42900
  says: ADDRESS is compared (EQ) with CALLER; otherwise the call reverts with Unauthorized() (0x82b42900)
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x8058318996d99adcfc0370ab2ab3ae45f92e1994'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account delegates to batch logic that runs a relayed batch only on a signature recovering the account itself, and other entries only on its own call. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds nothing.

## Evidence

- The [logic](https://etherscan.io/address/0x8058318996d99adcfc0370ab2ab3ae45f92e1994#code) (unverified) compares the recovered signer with the address the code runs at, and reverts with InvalidSignature otherwise.
- Its execute and executeBatch run only when the [account](https://etherscan.io/address/0x6c9665ccbf12c5885c8f409756bb254573c1574e) calls itself.
- The [account](https://etherscan.io/address/0x6c9665ccbf12c5885c8f409756bb254573c1574e) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x80583189 (unverified, 4,904 bytes). The signed batch 0xd570ea2f builds an EIP-712 digest (digestFor; the domain uses CHAINID and ADDRESS, pc 0x097f) with nonces[ADDRESS], recovers the signer (routine at pc 0x05eb) and requires it to equal ADDRESS (EQ at pc 0x0330), else InvalidSignature (0x8baa579f). execute(address,uint256,bytes) and executeBatch require CALLER == ADDRESS (pc 0x013d, 0x01e0), else Unauthorized (0x82b42900). No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x8058318996d99adcfc0370ab2ab3ae45f92e1994)
- the delegate 0x8058318996d99adcfc0370ab2ab3ae45f92e1994 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x6c9665ccbf12c5885c8f409756bb254573c1574e: not verified
- Sourcify/Blockscout/Routescan for 0x8058318996d99adcfc0370ab2ab3ae45f92e1994: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the disassembly of the delegate's runtime code at block 26,650,000; selectors: executeBatch, nonces(address), digestFor, execute(address,uint256,bytes), 0xd570ea2f.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
