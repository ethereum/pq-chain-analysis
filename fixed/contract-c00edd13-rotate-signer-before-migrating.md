---
id: contract-c00edd13-rotate-signer-before-migrating
format: 2
title: Signer key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Its signer key stops working if its account takes real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc00edd135596da2b535ba64506f199bef9796bea'
  code: bytecode
  code_url: https://etherscan.io/address/0xc00edd135596da2b535ba64506f199bef9796bea#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe5a2b1ae8c5ebf3c73328dd27f9949f8a887e63d'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the admin call setSigner to install a new key before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sel1
  bytecode: '0xc00edd135596da2b535ba64506f199bef9796bea'
  has: 630c751e0b1461025d57
  says: the dispatcher has a function with selector 0x0c751e0b
  for:
  - what
- id: sel2
  bytecode: '0xc00edd135596da2b535ba64506f199bef9796bea'
  has: 6339a5a7631461038357
  says: the dispatcher has a function with selector 0x39a5a763
  for:
  - what
- id: call1
  bytecode: '0xc00edd135596da2b535ba64506f199bef9796bea'
  has: 60405283836107048383838080601f01602080910402602001604051908101604052809392919081815260200183838082843760009201919091525061089b92
  says: the first function copies its two signature inputs and then runs the signature check at code position 0x089b
  for:
  - what
- id: call2
  bytecode: '0xc00edd135596da2b535ba64506f199bef9796bea'
  has: 8383610b918383838080601f01602080910402602001604051908101604052809392919081815260200183838082843760009201919091525061089b92505050
  says: the second function copies its two signature inputs and then runs the same signature check
  for:
  - what
- id: recover
  bytecode: '0xc00edd135596da2b535ba64506f199bef9796bea'
  has: 6020604051602081039080840390855afa15
  says: the signature check calls the precompile at address 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xc00edd135596da2b535ba64506f199bef9796bea'
  has: 6003546001600160a01b038281169116146109da576040516378b727f1
  says: the recovered address is compared with storage slot 3 and the call reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xc00edd135596da2b535ba64506f199bef9796bea'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e does not appear in the code
  for:
  - what
- id: setsel
  selector: '0xc00edd135596da2b535ba64506f199bef9796bea'
  fn: setSigner(address)
  says: the contract has a setSigner(address) function
  for:
  - action
  - justification
  - what
- id: setrole
  bytecode: '0xc00edd135596da2b535ba64506f199bef9796bea'
  has: 610d5f600033610e3f565b
  says: setSigner first runs the role check with role 0 on the caller
  for:
  - action
  - justification
  - what
- id: setstore
  bytecode: '0xc00edd135596da2b535ba64506f199bef9796bea'
  has: 600380546001600160a01b0319166001600160a01b
  says: setSigner writes the new address into storage slot 3
  for:
  - action
  - what
- id: slot
  storage: '0xc00edd135596da2b535ba64506f199bef9796bea'
  slot: 3
  is: '0x42082E00A2AC71bCcFFD2b143856E15aC19487f6'
  says: storage slot 3 holds the signer key
  for:
  - evidence-1
  - what
- id: signer
  call: '0xc00edd135596da2b535ba64506f199bef9796bea'
  fn: signer()(address)
  is: '0x42082E00A2AC71bCcFFD2b143856E15aC19487f6'
  says: signer() returns that key
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x42082e00a2ac71bccffd2b143856e15ac19487f6'
  is: empty
  says: the signer key has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x42082e00a2ac71bccffd2b143856e15ac19487f6'
  is: 0
  says: the signer key has sent no transaction
  for:
  - evidence-2
- id: admin-role
  call: '0xc00edd135596da2b535ba64506f199bef9796bea'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xE5A2B1AE8c5EBf3c73328Dd27f9949F8A887E63d'
  is: true
  says: the admin holds role 0, the role setSigner requires
  for:
  - action
  - justification
  - what
- id: admin-nonce
  nonce: '0xe5a2b1ae8c5ebf3c73328dd27f9949f8a887e63d'
  min: 197
  says: the admin account has sent at least 197 transactions, so it is a live account
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c00edd13, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified signed-request contract (two functions 0x0c751e0b and 0x39a5a763, non-reentrant, mark
    a tx id used; recover with ecrecover, all gas forwarded, and require equality with the signer in slot 3, which
    has no code and has sent no transaction; admin an EIP-7702-delegated account with 197 transactions replaces
    it with setSigner; no ERC-1271 selector; holds about 0.69 USD): INFORMATIONAL PQ-17 notice, candidate (unverified,
    disassembled). Refuter agreed, no objection (it remarks the card does not say the contract is dormant: header
    shows 0 transactions in 90 days, same call as ccdea297). whose and action: whose null (no check shows whose
    funds), action to the admin who can call setSigner.'
related: []
---

## What happens

Its two signed-request functions need an ECDSA signature that recovers to the one stored signer key. If the key's account moves to real code, its signatures stop working; an EIP-7702 delegation keeps working. The admin can replace the key with setSigner.

## Evidence

- [Runtime code](https://etherscan.io/address/0xc00edd135596da2b535ba64506f199bef9796bea#code) recovers the signer with ecrecover and reverts unless it equals the stored key in slot 3.
- The signer key [0x42082e00a2ac71bccffd2b143856e15ac19487f6](https://etherscan.io/address/0x42082e00a2ac71bccffd2b143856e15ac19487f6) has no code and has sent no transaction at block 26,438,999.

## Reviewer notes

### Mechanism

Unverified code, read as disassembled bytecode (no decompiler used). Selectors 0x0c751e0b (code 0x0641) and 0x39a5a763 (0x0acd) are whenNotPaused, non-reentrant, mark a tx id as used (mapping slot 6) and call the check at 0x089b: it hashes with the 'Ethereum Signed Message' prefix, splits the signature, calls ecrecover (address 1, all gas) and reverts (0x78b727f1) unless the result equals slot 3. The address comes from the ECDSA library; no ERC-1271 call exists. setSigner (0x6c19e783, body 0x0d54) requires hasRole(0, caller) (OpenZeppelin AccessControl, roles mapping in slot 1), rejects the zero address and stores it in slot 3. DefaultAdminRules is in use (defaultAdmin, delay 86400).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no 0x1626ba7e, and its only STATICCALLs are the ecrecover call and an allowance read (disassembly).
- Ruled out: the signer already on real code: it has none at the block, so the signed functions work today.
- Ruled out: a dead admin: it is an EIP-7702-delegated account with 197 sent transactions; it calls setSigner as the sender, which EIP-8151 does not affect.
- Ruled out: a rated issue beside this one: the ecrecover call forwards all gas, so no fixed gas amount applies.

### Questions

- Is this contract in use? The study's 90-day read found no call to it; logs of earlier use were not read, so who relies on it, and whose funds the signed functions move, is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
