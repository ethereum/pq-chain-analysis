---
id: contract-22bc8656-7702-own-key-only
format: 2
title: Account's own-key logic stops working if the account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8'
  code: bytecode
  code_url: https://etherscan.io/address/0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8'
  is: delegation
  target: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  says: the account's code is an EIP-7702 delegation to the logic at 0xbcdb...a149
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8'
  is: 8
  says: the account has a nonce of 8
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: selfcmp
  bytecode: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  has: 306001600160a01b039091160361035857
  says: the logic reverts with InvalidSignature unless the recovered address equals ADDRESS (once per signed function)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  has: 60015afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: sel1
  bytecode: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  has: 63c763d866
  says: the dispatcher has signed function 0xc763d866
  for:
  - what
- id: sel2
  bytecode: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  has: 6388c61386
  says: the dispatcher has signed function 0x88c61386
  for:
  - what
- id: sel3
  bytecode: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  has: 63a6a01233
  says: the dispatcher has signed function 0xa6a01233
  for:
  - what
- id: no1271
  selector: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - action
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-22bc8656, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-165, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Candidate migration notice: EIP-7702 delegation to logic that accepts only the account''s own
    signature, from bytecode. Refuter agrees.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation to 0xbcdb...a149 read on node; its bytecode recovers via precompile 1 and reverts 0x8baa579f unless signer == ADDRESS in all 3 signed functions; no 1271 or direct path"
  claims: "710512d22eb923c526309e5699b5db574d9ccd78b2fc413d2e486a8b8698ed14"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "01eca0b432db6841f5737d3d8f16f204713cd53724f81a5645e725e962686d7d"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. Its three signed functions run only when the signature recovers to the account itself, with no ERC-1271 path. As real code its own key would recover nothing, and it could not send transactions.

## Evidence

- [The logic's code](https://etherscan.io/address/0xbcdb2f1b56ecad1a366866941df2092a7c74a149#code) recovers each signature and reverts unless the signer is the account itself.
- [The account](https://etherscan.io/address/0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8) delegates to that logic, has a nonce of 8 and holds no ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to 0xbcdb...a149, unverified logic of 4,145 bytes that answers NAME() 'WalletDefender' and VERSION() '2', read from its disassembly. Its dispatcher has three signed functions (selectors 0xc763d866, 0x88c61386, 0xa6a01233). Each builds an EIP-712 digest whose domain holds the chain id and ADDRESS and whose struct holds the caller, a deadline and a nonce kept per (account, caller) in the logic contract, checks a 65-byte signature, recovers it through the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL), and reverts with InvalidSignature() (0x8baa579f) unless the result equals ADDRESS; it then bumps the nonce and makes the account's calls. The comparison with ADDRESS appears once per function. There is no stored key, no owner and no ERC-1271 selector. Under EIP-8151 ecrecover returns nothing for an account with real code, and EIP-3607 stops such an account sending, so with this logic as real code nothing can act for it. An EIP-7702 delegation still recovers, so nothing breaks while the account stays delegated.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 or second-key path: isValidSignature (0x1626ba7e) is absent and the only comparison after each recovery is with ADDRESS.
- Ruled out: a fixed gas amount for the recovery: the code's precompile call forwards GAS, all remaining gas.
- Ruled out: breaking with nobody migrating: the account is a delegated EOA, which EIP-8151 still recovers; the dossier lists no replays.
- Ruled out: a direct path: no function runs a call for a caller equal to the account without a signature; incrementNonce only bumps the caller's own nonce.
- Ruled out: a self-call through an EIP-8141 frame transaction: it needs the account's code to approve it, and this logic has no such function.

### Questions

- Does the account hold any token that the priced list does not count, at block 26,438,999? If it does, impact becomes funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
