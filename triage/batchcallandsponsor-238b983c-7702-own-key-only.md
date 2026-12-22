---
id: batchcallandsponsor-238b983c-7702-own-key-only
format: 2
title: Account's own-key-only batch logic stops working if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x238b983ce1d871d0a27fafd2f77efcfca065a6cd'
  name: BatchCallAndSponsor
  project: null
  label: null
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xe870793621d4e2694dce54b8d51d23bd107d9fbe
  proxy_of: null
  copies: 1
  family: '0xa94c7bdef254a6e265dba1520a621f79254d159b82082953cba12d656006a3fc'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-6972738d-7702-own-key-only
checks:
- id: sel-signed
  selector: '0xe870793621d4e2694dce54b8d51d23bd107d9fbe'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic has the signed batch entry execute(calls, signature)
  for:
  - what
- id: sel-self
  selector: '0xe870793621d4e2694dce54b8d51d23bd107d9fbe'
  fn: execute((address,uint256,bytes)[])
  says: the logic has the unsigned batch entry execute(calls)
  for:
  - evidence-2
- id: own
  bytecode: '0xe870793621d4e2694dce54b8d51d23bd107d9fbe'
  has: 5b306001600160a01b039091160361018c57
  says: ADDRESS is subtracted from a value masked to 20 bytes and the code jumps to 0x018c when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-revert
  bytecode: '0xe870793621d4e2694dce54b8d51d23bd107d9fbe'
  has: 5b60405162461bcd60e51b
  says: the code at 0x018c (and at 0x029e) starts a revert with an error string
  for:
  - evidence-1
- id: msg
  bytecode: '0xe870793621d4e2694dce54b8d51d23bd107d9fbe'
  has: 70496e76616c6964207369676e6174757265
  says: the code pushes the text 'Invalid signature'
  for:
  - evidence-1
- id: self
  bytecode: '0xe870793621d4e2694dce54b8d51d23bd107d9fbe'
  has: 5b9030330361029e57
  says: CALLER is subtracted from ADDRESS and the code jumps to 0x029e when they differ
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0xe870793621d4e2694dce54b8d51d23bd107d9fbe'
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
- id: name
  source: '0xe870793621d4e2694dce54b8d51d23bd107d9fbe'
  file: src/BatchCallAndSponsor.sol
  line: 23
  has: contract BatchCallAndSponsor {
  says: the delegate's verified source names the contract BatchCallAndSponsor
  for:
  - name
- id: deleg
  code: '0x238b983ce1d871d0a27fafd2f77efcfca065a6cd'
  is: delegation
  target: '0xe870793621d4e2694dce54b8d51d23bd107d9fbe'
  says: the account's code is an EIP-7702 delegation to the verified BatchCallAndSponsor logic
  for:
  - what
  - justification
  - action
  - evidence-3
- id: nonce
  nonce: '0x238b983ce1d871d0a27fafd2f77efcfca065a6cd'
  is: 1
  says: the account's transaction nonce is 1
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x238b983ce1d871d0a27fafd2f77efcfca065a6cd'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
---

## What happens

This account delegates to batch logic that runs a sponsored batch only when the signature recovers the account itself, or when the account calls itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; what it holds locks.

## Evidence

- The [verified logic](https://sourcify.dev/#/lookup/0xe870793621d4e2694dce54b8d51d23bd107d9fbe) compares the recovered signer with the address the code runs at, and reverts with 'Invalid signature' otherwise.
- Its [unsigned batch](https://sourcify.dev/#/lookup/0xe870793621d4e2694dce54b8d51d23bd107d9fbe) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0x238b983ce1d871d0a27fafd2f77efcfca065a6cd) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to BatchCallAndSponsor. execute(calls, signature) recovers the signer with ECDSA and requires it to equal address(this), reverting 'Invalid signature' otherwise; execute(calls) requires msg.sender == address(this). The logic has no ERC-1271 path and keeps no stored key or owner. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither path can run.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0xe870793621d4e2694dce54b8d51d23bd107d9fbe; the delegate's runtime code is 1,954 bytes and its hash equals the carded twin delegate 0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1's code. The account holds no ETH and has nonce 1.
- Accounts on this delegate: 1. This is the only account on the delegate.
- The code reading is the carded twin's (contract-6972738d-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-6972738d-7702-own-key-only).
