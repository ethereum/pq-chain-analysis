---
id: contract-16bd096d-7702-own-key-only
format: 2
title: Account's own-key-only batch logic locks its funds if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x16bd096d6d73e3c846d607c89b34a7df0d8e765a"
  name:
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd0f210c83b4b3ebf75efd8e2654c75c29451763f#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x16bd096d6d73e3c846d607c89b34a7df0d8e765a'
  is: delegation
  target: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  says: the account's code is an EIP-7702 delegation to unverified batch logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x16bd096d6d73e3c846d607c89b34a7df0d8e765a'
  is: 101
  says: 'the account''s transaction nonce is 101: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16bd096d6d73e3c846d607c89b34a7df0d8e765a'
  is: '3333160150449015'
  says: the account holds 0.00333 ETH
  for:
  - evidence-3
- id: sel-signed
  selector: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic has the signed batch entry execute(calls, signature)
  for:
  - what
- id: sel-self
  selector: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  fn: execute((address,uint256,bytes)[])
  says: the logic has the unsigned batch entry execute(calls)
  for:
  - evidence-2
- id: own
  bytecode: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146102e8576040517f08c379a0
  says: ADDRESS is compared (EQ) with a value on the stack; otherwise the call reverts with an error string
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461010a57
  says: ADDRESS is compared (EQ) with CALLER, and the code jumps on only when they match
  for:
  - evidence-2
  - what
- id: msg
  bytecode: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
  has: 496e76616c6964207369676e6174757265
  says: the code holds the revert text 'Invalid signature'
  for:
  - notes
- id: no-1271
  selector: '0xd0f210c83b4b3ebf75efd8e2654c75c29451763f'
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

This account delegates to batch logic that runs a sponsored batch only when the signature recovers the account itself, or when the account calls itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [logic](https://etherscan.io/address/0xd0f210c83b4b3ebf75efd8e2654c75c29451763f#code) (unverified) compares the recovered signer with the address the code runs at, and reverts otherwise.
- Its unsigned batch runs only when the [account](https://etherscan.io/address/0x16bd096d6d73e3c846d607c89b34a7df0d8e765a) calls itself.
- The [account](https://etherscan.io/address/0x16bd096d6d73e3c846d607c89b34a7df0d8e765a) delegates to this logic, has nonce 101 and holds 0.00333 ETH and one priced token.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xd0f210c8 (unverified, 4,624 bytes), a build of the BatchCallAndSponsor design with three entries: execute(calls, signature) 0x6171d1c9, execute(calls) 0x3f707e6b and nonce(). The signed entry hashes the batch with the nonce, recovers the signer (eth-signed digest) and compares it with ADDRESS (EQ at pc 0x02a9), else reverts with a string ('Invalid signature' is in the code). execute(calls) requires CALLER == ADDRESS (EQ at pc 0x00cb). No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xd0f210c83b4b3ebf75efd8e2654c75c29451763f)
- the delegate 0xd0f210c83b4b3ebf75efd8e2654c75c29451763f is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x16bd096d6d73e3c846d607c89b34a7df0d8e765a: not verified
- Sourcify/Blockscout/Routescan for 0xd0f210c83b4b3ebf75efd8e2654c75c29451763f: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 1 priced token = $5
- Read: the disassembly of the delegate's runtime code at block 26,650,000; the dispatcher has three selectors (0x3f707e6b, 0x6171d1c9, 0xaffed0e0 nonce()).
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The priced token behind part of the value was read by the scaffold; no check here names it or its amount.
